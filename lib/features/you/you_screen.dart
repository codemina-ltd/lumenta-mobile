import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/i18n/arb/app_localizations.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/user.dart';
import '../auth/auth_controller.dart';
import '../notifications/notifications_controller.dart';
import '../push/push_service.dart';
import '../shared/lm.dart';
import '../shared/widgets.dart';
import '../teams/teams_providers.dart';

/// Initials for the signed-in user (name, else email), shared by the You tab
/// and the nav-bar avatar.
String userInitials(User? user) {
  final source = (user?.name?.trim().isNotEmpty ?? false)
      ? user!.name!.trim()
      : (user?.email ?? '?');
  final parts = source
      .split(RegExp(r'\s+'))
      .where((p) => p.isNotEmpty)
      .toList();
  if (parts.isEmpty) return '?';
  final first = parts.first[0];
  final second = parts.length > 1 ? parts[1][0] : '';
  return (first + second).toUpperCase();
}

/// The user's picture, falling back to initials. [radius] in logical px.
class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, required this.user, this.radius = 24});

  final User? user;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final url = user?.avatarUrl;
    final fallback = InitialsAvatar(
      initials: userInitials(user),
      radius: radius,
    );
    if (url == null || url.isEmpty) return fallback;
    return ClipOval(
      // Short-lived signed S3 link that changes on every /me fetch, so the
      // cache naturally stays fresh.
      child: CachedNetworkImage(
        imageUrl: url,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        errorWidget: (_, _, _) => fallback,
      ),
    );
  }
}

/// WhatsApp-style "You" tab: identity card, then account / workspace
/// actions. Always usable after a degraded bootstrap (no tenant loaded) so
/// Switch workspace / Log out stay reachable.
/// The More tab: the signed-in member, then everything that has no tab of
/// its own (notifications, teams, profile), then the workspace and sign-out.
class YouScreen extends ConsumerWidget {
  const YouScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final lm = context.lm;
    final auth = ref.watch(authControllerProvider);
    final user = auth.user;
    final tenant = auth.activeTenant;
    final canSwitch = auth.tenants.length > 1;
    final unread = ref.watch(
      notificationsControllerProvider.select((s) => s.unreadCount),
    );
    final showTeams = ref.watch(teamAccessProvider).any;
    final name = (user?.name?.trim().isNotEmpty ?? false)
        ? user!.name!.trim()
        : (user?.profileName ?? user?.email ?? '');
    final chevron = Icon(
      Directionality.of(context) == TextDirection.rtl
          ? LucideIcons.chevronLeft
          : LucideIcons.chevronRight,
      size: 16,
      color: lm.textMuted,
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(Insets.lg, 0, Insets.lg, Insets.xxl),
      children: [
        LmCard(
          children: [
            InkWell(
              onTap: () => context.push('/profile'),
              child: Padding(
                padding: const EdgeInsets.all(Insets.lg),
                child: Row(
                  children: [
                    UserAvatar(user: user, radius: 28),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.titleMedium,
                          ),
                          if (user?.email != null)
                            Text(
                              user!.email!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.text.bodyMedium?.copyWith(
                                color: lm.textSecondary,
                              ),
                            ),
                        ],
                      ),
                    ),
                    chevron,
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: Insets.lg),
        LmCard(
          children: [
            LmItem(
              first: true,
              onTap: () => context.push('/notifications'),
              leading: const LmBadge(LucideIcons.bell),
              title: Text(l10n.navNotifications),
              subtitle: Text(l10n.moreNotificationsSubtitle),
              trailing: unread > 0
                  ? LmTag(l10n.moreUnread(unread), tone: LmTone.success)
                  : chevron,
            ),
            if (showTeams)
              LmItem(
                onTap: () => context.push('/more/teams'),
                leading: const LmBadge(LucideIcons.users),
                title: Text(l10n.teamsTitle),
                subtitle: Text(l10n.moreTeamsSubtitle),
                trailing: chevron,
              ),
            LmItem(
              onTap: () => context.push('/profile'),
              leading: const LmBadge(LucideIcons.user),
              title: Text(l10n.profileTitle),
              subtitle: Text(l10n.youProfileSubtitle),
              trailing: chevron,
            ),
          ],
        ),
        const SizedBox(height: Insets.lg),
        LmCard(
          title: l10n.youWorkspace,
          children: [
            LmItem(
              first: true,
              // Drive the picker through the auth state machine; the router
              // redirect bounces a direct `go('/select-tenant')` back to the
              // shell while the status is still `authenticated`.
              onTap: canSwitch
                  ? () =>
                        ref.read(authControllerProvider.notifier).switchTenant()
                  : null,
              leading: const LmBadge(LucideIcons.building2),
              title: Text(tenant?.name ?? l10n.youWorkspace),
              subtitle: canSwitch ? Text(l10n.switchTenant) : null,
              trailing: canSwitch ? chevron : null,
            ),
            LmItem(
              onTap: () async {
                // Unregister the device while the token is still valid, then
                // clear the session.
                await ref.read(pushServiceProvider).deregister();
                await ref.read(authControllerProvider.notifier).logout();
              },
              leading: const LmBadge(LucideIcons.logOut, tone: LmTone.danger),
              title: Text(l10n.logout, style: TextStyle(color: lm.dangerText)),
            ),
          ],
        ),
      ],
    );
  }
}
