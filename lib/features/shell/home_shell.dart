import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/i18n/arb/app_localizations.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_theme.dart';
import '../../data/storage/last_read_store.dart';
import '../auth/auth_controller.dart';
import '../chats/chat_list_logic.dart';
import '../chats/chats_controller.dart';
import '../chats/widgets/new_chat_sheet.dart';
import '../notifications/notifications_controller.dart';
import '../shared/lm.dart';
import '../shared/member_permissions.dart';
import '../shared/tenant_features.dart';
import 'app_nav_bar.dart';

/// Tab indexes of the shell branches (must match the router's branch order).
abstract final class HomeTab {
  static const today = 0;
  static const chats = 1;
  static const clients = 2;
  static const reminders = 3;
  static const more = 4;
}

/// App chrome for the five primary tabs, as the design canvas draws the
/// phone: a page bar (title and icon actions) on the canvas colour, the
/// branch's body, and the flat tab bar.
class HomeShell extends ConsumerWidget {
  const HomeShell({super.key, required this.navigationShell});

  static const _roots = {'/today', '/chats', '/clients', '/reminders', '/more'};

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final auth = ref.watch(authControllerProvider);
    // Kick off (and keep warm) the tenant feature flags as soon as the shell
    // mounts; chat screens read them synchronously via .value.
    ref.watch(tenantFeaturesProvider);
    // Same for the member's permissions; message and thread actions are
    // filtered by them.
    ref.watch(memberPermissionsProvider);
    final unread = ref.watch(
      notificationsControllerProvider.select((s) => s.unreadCount),
    );
    final index = navigationShell.currentIndex;
    // Pages pushed inside a branch (Teams) draw their own bar with a back
    // button; the shell's bar belongs to the five tab roots only.
    final path = GoRouterState.of(context).uri.path;
    final atRoot = _roots.contains(path);

    return Scaffold(
      body: Column(
        children: [
          if (atRoot)
            _bar(context, ref, l10n, index, unread, auth.tenants.length > 1),
          Expanded(child: navigationShell),
        ],
      ),
      bottomNavigationBar: AppNavBar(
        selectedIndex: index,
        onSelect: (i) =>
            navigationShell.goBranch(i, initialLocation: i == index),
        destinations: [
          AppNavDestination(
            icon: LucideIcons.layoutDashboard,
            label: l10n.navToday,
          ),
          AppNavDestination(icon: LucideIcons.inbox, label: l10n.navInbox),
          AppNavDestination(icon: LucideIcons.users, label: l10n.navClients),
          AppNavDestination(icon: LucideIcons.clock, label: l10n.navReminders),
          AppNavDestination(icon: LucideIcons.ellipsis, label: l10n.navMore),
        ],
      ),
    );
  }

  Widget _bar(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    int index,
    int unreadNotifications,
    bool canSwitch,
  ) {
    final search = LmButton(
      icon: LucideIcons.search,
      kind: LmButtonKind.ghost,
      tooltip: l10n.searchGlobalTitle,
      onPressed: () => context.push('/search'),
    );
    switch (index) {
      case HomeTab.today:
        return LmPageBar(
          title: l10n.navToday,
          actions: [
            search,
            _Dotted(
              show: unreadNotifications > 0,
              child: LmButton(
                icon: LucideIcons.bell,
                kind: LmButtonKind.ghost,
                tooltip: l10n.navNotifications,
                onPressed: () => context.push('/notifications'),
              ),
            ),
          ],
        );
      case HomeTab.chats:
        return LmPageBar(
          title: l10n.navInbox,
          actions: [
            search,
            LmButton(
              icon: LucideIcons.plus,
              kind: LmButtonKind.ghost,
              tooltip: l10n.chatsNewChat,
              onPressed: () => showNewChatSheet(context),
            ),
            _BarMenu<_ChatsMenu>(
              tooltip: l10n.chatsMoreActions,
              items: [
                (
                  _ChatsMenu.markAllRead,
                  LucideIcons.checkCheck,
                  l10n.markAllRead,
                ),
                if (canSwitch)
                  (
                    _ChatsMenu.switchWorkspace,
                    LucideIcons.arrowRightLeft,
                    l10n.switchTenant,
                  ),
              ],
              onSelected: (value) => _onChatsMenu(ref, value),
            ),
          ],
        );
      case HomeTab.clients:
        return LmPageBar(title: l10n.navClients);
      case HomeTab.reminders:
        return LmPageBar(title: l10n.navReminders);
      case HomeTab.more:
      default:
        return LmPageBar(title: l10n.navMore);
    }
  }

  void _onChatsMenu(WidgetRef ref, _ChatsMenu value) {
    switch (value) {
      case _ChatsMenu.markAllRead:
        // Every loaded unread chat, here and on the server (all devices).
        ref
            .read(chatsControllerProvider(ChatFilter.all).notifier)
            .markAllRead(ref.read(lastReadStoreProvider));
      case _ChatsMenu.switchWorkspace:
        ref.read(authControllerProvider.notifier).switchTenant();
    }
  }
}

enum _ChatsMenu { markAllRead, switchWorkspace }

/// Draws the brand dot on a bar button that has something new behind it.
class _Dotted extends StatelessWidget {
  const _Dotted({required this.show, required this.child});

  final bool show;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!show) return child;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        PositionedDirectional(
          top: 10,
          end: 10,
          child: IgnorePointer(
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: context.lm.brandText,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// A ghost bar button that opens a menu of (value, icon, label) rows.
class _BarMenu<T> extends StatelessWidget {
  const _BarMenu({
    required this.tooltip,
    required this.items,
    required this.onSelected,
  });

  final String tooltip;
  final List<(T, IconData, String)> items;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return PopupMenuButton<T>(
      tooltip: tooltip,
      position: PopupMenuPosition.under,
      offset: const Offset(0, Insets.sm),
      onSelected: onSelected,
      itemBuilder: (_) => [
        for (final (value, icon, label) in items)
          PopupMenuItem<T>(
            value: value,
            child: Row(
              children: [
                Icon(icon, size: 16, color: lm.textMuted),
                const SizedBox(width: 10),
                Text(label),
              ],
            ),
          ),
      ],
      child: SizedBox(
        width: Controls.lg,
        height: Controls.lg,
        child: Icon(
          LucideIcons.ellipsisVertical,
          size: 18,
          color: lm.textSecondary,
        ),
      ),
    );
  }
}
