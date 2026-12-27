# KAN-712 — Mobile app redesigned to the "Lumenta Portal screens" canvas

**Ticket:** [KAN-712](https://codemina-ltd.atlassian.net/browse/KAN-712)
**Canvas:** "Lumenta Portal screens" (phone frames: Today, Inbox, Chat, Chat closed,
Client, Details, Locked, Reminders, Teams, Team) and its design system
(`ds/lumenta-portal`: tokens and components).

## What shipped

1. **Design-system layer.** `LmColors` (light + dark canvas tokens, read with
   `context.lm`), radii 6/10/14, control heights, IBM Plex Sans / Arabic / Mono,
   flat surfaces with borders, and component themes for every Material control.
   Every screen inherits it, including the ones that were not rebuilt.
2. **Component kit** `features/shared/lm.dart`: button, tag, avatar, badge,
   card, item row, chip, segmented control, checkbox, alert, meter, page bar,
   empty state. Lucide icons (`lucide_icons_flutter`, new dependency).
3. **Shell.** Five tabs as the canvas draws them: Today, Inbox, Clients,
   Reminders, More. Flat tab bar, page bar per tab root.
4. **Screens rebuilt to their frame**
   - **Today** (new): "N things need you.", one card of rows — chats with unread
     messages ("X is waiting" → Reply), then overdue and due-today reminders
     (Open chat / Done).
   - **Inbox**: chips, white rows with the avatar + channel glyph, time, preview,
     unread count, pin.
   - **Chat**: page bar with the person, flat bubbles, day captions, composer
     with attach button, bordered field and square send/mic button.
   - **Chat closed**: "Only a template can be sent now" footer with the primary
     block button.
   - **Client**: page bar, 56pt avatar, name, copyable number, stage/source
     tags, primary "Open chat" block button; the existing cards below.
   - **Reminders**: a card per section (Overdue, Due today, Upcoming) with a
     count, a tick to finish, and a danger/warning tag for when.
   - **Teams** and **Team** (new, under More): team list with members and open
     chats, "people in no team", a team's members with status and open chats,
     and sheets for new team, add members, rename, delete, make/remove lead,
     move, remove. Offered only by permission (`team:create|edit|delete`).
   - **More** (was You): profile, Notifications, Teams, Profile, workspace
     switch, log out.
   - **Clients** is now a tab; **Notifications** is a page opened from the
     Today bell and from More.

## Canvas parts not built (no data or action behind them)

- Inbox chips **Mine / No owner / With Lume**: `GET /messages/conversations`
  filters only by unread. The chips are All / Unread.
- Inbox row tags (SLA, "Locked by"), **Lume suggestion** in the chat composer,
  **Resolve** and **Call** in the chat bar.
- Chat closed: the inline template choice. The button opens the existing
  template picker.
- Client: **Call**, **Remind**, "Next step" card, timeline, and the **Details**
  frame (health, stage and owner editing, add phone number). The screen stays
  view-only apart from the name, as before.
- **Locked** (PIN) frame: the app has no app lock.
- Reminders: **Mine / Team queue** switch and the **+** button. Reminders are
  created from a chat message; the list API is the member's own.
- Today: Snooze, Reconnect, Review, Call, Take it rows. Today lists only what
  the app can read: unread chats and the member's reminders.
- Team: **Share out chats**. Teams scope permissions; nothing moves chats.

## Other differences from the canvas

- Tab bar has no count badges; the active tab has the dot.
- Inbox bar keeps "new chat" and the menu (mark all read, switch workspace)
  where the frame has a Filter button.
- Reminder rows show the note, or "Open conversation" / "No client", where the
  frame shows the client's name (the reminder carries only a client id).
- Login, splash and workspace picker keep their dark brand layout (the canvas
  has no phone frame for them); gradients were flattened.
- Screens with no frame (profile, search, template picker, sheets, bubbles for
  media/orders/flows) take the new theme but keep their structure and Material
  icons.

## Files

- Theme: `lib/core/theme/app_colors.dart`, `app_dimens.dart`, `app_theme.dart`
- Kit: `lib/features/shared/lm.dart`, `shared/widgets.dart`
- Shell and routing: `lib/features/shell/home_shell.dart`, `app_nav_bar.dart`
  (`tab_header.dart` removed), `lib/core/router/app_router.dart`
- Screens: `features/today/today_screen.dart`, `features/chats/chats_screen.dart`,
  `chat_detail_screen.dart`, `widgets/chat_composer.dart`, `widgets/chat_wallpaper.dart`,
  `features/reminders/reminders_screen.dart`, `features/you/you_screen.dart`,
  `features/clients/clients_screen.dart`, `clients/client_detail/client_detail_screen.dart`,
  `client_detail_card.dart`, `features/notifications/notifications_screen.dart`,
  `features/auth/login_screen.dart`, `splash_screen.dart`
- Teams: `lib/data/repos/teams_repo.dart`, `features/teams/*`, `core/providers.dart`
- Strings: `lib/core/i18n/arb/app_{en,ar,fr}.arb` (+ generated files)
- Tests: `test/teams_test.dart`
- `CLAUDE.md` (routing and design-system sections), `pubspec.yaml`

## Verification

- `flutter analyze`: no errors or warnings. 93 infos, all the pre-existing kind
  (88 before; the 5 new ones are the `material.dart` deprecation info on new
  files).
- `flutter test`: 129 pass (118 existing + 11 new for team rules and screens).
- iOS simulator (iPhone 17), with a temporary entry point that answered API
  calls with invented sample data (login is reCAPTCHA-gated; the entry point
  was deleted after use): Today, Inbox, Reminders, More, Clients, Teams, Team,
  Chat, Chat closed and Client in light mode; Today, Team and Chat closed in
  Arabic (RTL); Today, Chat and Reminders in dark mode.

**Not exercised:** the real API and login; every write (send, complete a
reminder, create/rename/delete a team, add/move/remove a member, pin, mark
read); the team sheets and menus on a device (they are covered only by
analysis); Notifications with items; French; Android; push deep links.

## Follow-ups

- The parts listed under "not built" need API work first (ownership filters,
  resolve, standalone reminders, chat sharing).
- Move the remaining Material icons on unrebuilt screens to Lucide.
