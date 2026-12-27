# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Branching (MANDATORY)

**Never create a new branch for any feature or work unless the user literally asks you to.** Do the work on the current branch and commit there; if a task would normally warrant a branch, ask first rather than creating one.

Lumenta Mobile is a Flutter companion app for tenant (business) users: log in, browse clients, view WhatsApp-style chat threads with media, send replies inside the 24h service window, and read in-app notifications. Backend is a NestJS API (`/v1` prefix); contract details live in `README.md`.

## Commands

```bash
flutter pub get

# Code generation — REQUIRED after editing any @freezed model, riverpod_annotation
# provider, or json_serializable class. Generated *.g.dart / *.freezed.dart are
# committed and excluded from analysis; never hand-edit them.
dart run build_runner build --delete-conflicting-outputs
dart run build_runner watch  --delete-conflicting-outputs   # during model work

# Localizations — regenerate AppLocalizations from the ARB files (config in l10n.yaml)
flutter gen-l10n

# Run / build (dart-defines are how all env config is injected — see Env below)
flutter run \
  --dart-define=API_BASE_URL=https://<host>/v1 \
  --dart-define=RECAPTCHA_SITE_KEY=<mobile reCAPTCHA Enterprise key> \
  --dart-define=FLAVOR=dev
flutter build ios --simulator --debug      # build for the iOS simulator

flutter analyze                            # lint/static analysis (must be clean)
flutter test                               # all tests
flutter test test/widget_test.dart         # a single test file
flutter test --plain-name "substring"      # a single test by name
```

`RECAPTCHA_SITE_KEY` must be a **mobile** (Android/iOS) reCAPTCHA Enterprise key, passed per platform. Without it, real login is disabled (surfaces a "not configured" message); the rest of the app still runs.

## Architecture

State management is **Riverpod** throughout; UI is `flutter_riverpod` `ConsumerWidget`s reading `StateNotifierProvider`s. Most providers are hand-written (not generated), though `riverpod_annotation` + `riverpod_generator` are available.

**Provider/dependency graph** (`lib/core/providers.dart`) — single source of truth for the data layer wiring:
`tokenStorageProvider` → `authSessionProvider` → `dioProvider` → all `*RepoProvider`s. There is **one** `Dio` instance; every repo shares it.

**Auth + session is the spine of the app.** Three pieces work together:
- `AuthSession` (`data/session/auth_session.dart`) — a `ChangeNotifier` holding an in-memory mirror of tokens + active tenant, so the Dio interceptor can read them *synchronously*. Persistence is `flutter_secure_storage` (Keychain/Keystore). Calling `clear()` notifies listeners.
- `buildDio` interceptor (`data/http/dio_client.dart`) — injects `Authorization: Bearer` and `X-Tenant-Id` on every request, and does **single-flight token refresh** on 401 (concurrent 401s share one `/auth/refresh` call, then the original request is replayed once). Refresh failure clears the session.
- `AuthController` (`features/auth/auth_controller.dart`) — a `StateNotifier` driving a 4-state machine: `bootstrapping → unauthenticated → needsTenant → authenticated`. It listens to `AuthSession`; when the interceptor clears the session, the controller drops to `unauthenticated`.

**Routing** (`lib/core/router/app_router.dart`) — `go_router` with a `redirect` that reads `AuthStatus` and forces the matching screen (`/splash`, `/login`, `/select-tenant`, or the tab shell). `_AuthRefresh` bridges Riverpod auth-state changes into go_router's `refreshListenable`. The five tabs (Today / Inbox / Clients / Reminders / More — order fixed by `HomeTab`, paths `/today`, `/chats`, `/clients`, `/reminders`, `/more`) live in a `StatefulShellRoute.indexedStack` under `HomeShell`, which draws the page bar (`LmPageBar`) of each tab root and the flat tab bar (`shell/app_nav_bar.dart`). Teams (`/more/teams`, `/more/teams/:teamId`) are sub-routes of the More branch: they keep the tab bar and draw their own page bar, so the shell hides its bar when the location is not a tab root. **Chat detail (`/chats/:clientId`), client detail (`/clients/:clientId`), notifications (`/notifications`), profile and search are root-level routes**, not inside the shell, so they stack over any tab and are reachable from notification deep-links. The inbox feature code still exists but is not routed on mobile for now.

**Multi-tenancy** — every request carries `X-Tenant-Id`; the server enforces cross-tenant access by returning 404. The active tenant is persisted; switching tenants (`selectTenant`) re-routes via the auth state machine. A user with one tenant auto-selects it; multiple tenants → `needsTenant` → picker.

**Data layer** — `data/models` are `@freezed` + `json_serializable` (look for `*.freezed.dart` / `*.g.dart`). `data/repos` wrap Dio endpoints. Feature controllers (e.g. `clients_controller.dart`, `chats_controller.dart`, `notifications_controller.dart`, `thread_controller.dart`) are `StateNotifier`s that own list state, cursor pagination, loading/error flags, and refresh.

**Two independent i18n systems:**
1. UI strings → Flutter `gen-l10n` from `lib/core/i18n/arb/app_{en,ar,fr}.arb` into `AppLocalizations`. Arabic drives RTL. `localeProvider` hydrates the locale from the logged-in user's profile (null = follow system).
2. Notification strings → `core/i18n/notification_i18n.dart` loads JSON bundles from `assets/i18n/notifications/` at startup (`NotificationI18n.load()` in `main()`). Server sends **i18n keys** (`titleKey`/`bodyKey` + params), rendered client-side — mirrors the web portal's `notifications` namespace.

**Authenticated media** — `GET /messages/:id/media` requires the Bearer header, which streamed URLs can't carry. So images use `CachedNetworkImage` with `httpHeaders` (`mediaHeadersProvider`), and audio (`widgets/audio_bubble.dart`) downloads bytes via Dio and plays them from memory.

**Unread tracking & pins** — chat pins and the member's read cursor are **server-side** (`conversation_member_states`, per member, follows them across devices): `GET /messages/conversations` returns `unreadCount` / `pinnedAt` / `lastMessageStatus`, sorts pinned first and takes `?unread=true`; `ChatsController` is a family keyed by `ChatFilter` (All / Unread lists page independently) with optimistic `togglePin` / `markRead`. The **on-device last-read cursor** (`data/storage/last_read_store.dart`, hydrated in `main()`) remains as the fallback for servers predating `unreadCount` and for instant badges; `features/chats/chat_list_logic.dart` holds the pure arrangement/unread rules. Opening a thread advances both cursors. Notifications *do* have server read-state (`PATCH /:id/read`, `mark-all-read`).

**Push (FCM)** — `features/push/push_service.dart` owns the full lifecycle (permission, register on login via `DeviceRepo`, re-register on token refresh, deregister + `deleteToken()` on logout, foreground local notifications, tap → deep-link to `/chats/:clientId` switching tenant if needed). It **degrades gracefully**: with no native Firebase config the app runs normally and only push is disabled. Enabling push needs `google-services.json` (Android) / `GoogleService-Info.plist` (iOS) + APNs key — see README.

**Startup order** (`lib/main.dart`) — load notification bundles → hydrate last-read store → kick off (non-awaited) auth `bootstrap()` (splash shows until it resolves) → `runApp` → init push. App is hosted in an `UncontrolledProviderScope` around a manually-created `ProviderContainer`.

## Design system

The app follows the "Lumenta Portal screens" design canvas (KAN-712): IBM Plex Sans, flat surfaces with borders (no shadows except overlays), radii 6/10/14, 48pt phone controls. Reuse the token and kit layers rather than hardcoding values:
- `core/theme/app_colors.dart` — `LmColors` (a `ThemeExtension`, light + dark) holds the canvas tokens; read them with `context.lm` (`lm.surface`, `lm.textSecondary`, `lm.brand`, `lm.dangerText`, …). `AppColors` constants remain for legacy call sites and hold canvas values; do not inline hex.
- `core/theme/app_dimens.dart` — `Insets`, `Radii`, `Controls` (control heights), `Motion`, `Shadows`.
- `core/theme/app_theme.dart` — light + dark themes with full component themes and the `ThemeExtension`s (`LmColors`, `ChatColors`, `BrandColors`). Access via `ThemeX` on `BuildContext`: `context.scheme`, `context.text`, `context.lm`, `context.chat`.
- `features/shared/lm.dart` — the canvas components: `LmButton`, `LmTag`, `LmAvatar`, `LmBadge`, `LmCard`, `LmItem`, `LmChip`, `LmSeg`, `LmCheck`, `LmAlert`, `LmMeter`, `LmPageBar`, `LmEmpty`. Build new screens from these. Icons are Lucide (`lucide_icons_flutter`).
- The tab bar is opaque and the shell does not extend the body under it, so tab lists need no extra bottom padding.
- `features/shared/` also has `brand_mark.dart`, `skeletons.dart` (first-load shimmer) and `widgets.dart` (`InitialsAvatar`, `EmptyState`, `ErrorRetry`, `StatusPill`).

## Conventions & gotchas

- The chat header's "who controls this conversation" chip (`widgets/controller_chip.dart`) polls `GET /clients/:id/conversation-controller` every 30s via `conversationControllerProvider`; invalidate that provider after anything that can change the controller (sends already do).
- Voice notes use the `record` package (`features/chats/widgets/voice_recorder.dart`); it requests mic permission itself. Keep `VoiceRecorderController` as the single state machine — the composer only forwards pointer events to it.
- **`permission_handler` is intentionally absent** — `FirebaseMessaging` and `image_picker` request their own permissions. Adding it compiles all permission pods (incl. CoreLocation), triggering App Store rejection ITMS-90683. Don't add it. (See the note in `pubspec.yaml`.)
- App bundle id is `com.codemina.apps.lumenta` (Android + iOS).
- `Env` (`core/config/env.dart`) is the only config surface — all values come from `--dart-define` (`API_BASE_URL`, `RECAPTCHA_SITE_KEY`, `FLAVOR`). No `.env` file.
- Keep changes to controllers/providers/routing separate from pure presentation work; the widget layer should not embed business logic.
