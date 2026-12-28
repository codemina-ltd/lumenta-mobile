import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/i18n/arb/app_localizations.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_theme.dart';
import '../../data/repos/teams_repo.dart';
import '../shared/lm.dart';
import '../shared/skeletons.dart';
import '../shared/widgets.dart';
import 'team_sheets.dart';
import 'teams_providers.dart';

/// Teams: every team as a row (members and open chats), and the people who
/// are in no team. Opens one team on tap.
class TeamsScreen extends ConsumerWidget {
  const TeamsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final access = ref.watch(teamAccessProvider);
    final teams = ref.watch(teamsProvider);
    final people = ref.watch(teamPeopleProvider).value ?? const [];
    final open = ref.watch(memberOpenChatsProvider).value;

    Future<void> refresh() async {
      ref.invalidate(memberOpenChatsProvider);
      ref.invalidate(teamPeopleProvider);
      ref.invalidate(teamsProvider);
      // A failed re-read shows in the list itself; nothing to rethrow.
      try {
        await ref.read(teamsProvider.future);
      } catch (_) {}
    }

    return Column(
      children: [
        LmPageBar(
          title: l10n.teamsTitle,
          onBack: () => context.pop(),
          actions: [
            if (access.create)
              LmButton(
                icon: LucideIcons.plus,
                kind: LmButtonKind.primary,
                tooltip: l10n.teamsNew,
                onPressed: () => showNewTeamSheet(context, ref),
              ),
          ],
        ),
        Expanded(
          child: teams.when(
            loading: () => const SkeletonList(count: 4, lines: 1),
            error: (_, _) => ErrorRetry(onRetry: refresh),
            data: (list) {
              if (list.isEmpty) {
                return LmEmpty(
                  title: l10n.teamsNoneTitle,
                  message: l10n.teamsNoneBody,
                  action: access.create
                      ? LmButton(
                          label: l10n.teamsNew,
                          icon: LucideIcons.plus,
                          kind: LmButtonKind.primary,
                          tile: true,
                          onPressed: () => showNewTeamSheet(context, ref),
                        )
                      : null,
                );
              }
              final outside = peopleInNoTeam(list, people);
              return RefreshIndicator(
                onRefresh: refresh,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    Insets.lg,
                    0,
                    Insets.lg,
                    Insets.xxl,
                  ),
                  children: [
                    LmCard(
                      children: [
                        for (final (i, team) in list.indexed)
                          _TeamRow(
                            team: team,
                            open: teamOpenChats(team, open),
                            first: i == 0,
                            onTap: () => context.push('/more/teams/${team.id}'),
                          ),
                      ],
                    ),
                    if (outside.isNotEmpty) ...[
                      const SizedBox(height: Insets.lg),
                      LmCard(
                        padding: const EdgeInsets.all(Insets.lg),
                        children: [
                          Text(
                            l10n.teamsNoTeamTitle(outside.length),
                            style: context.text.titleSmall,
                          ),
                          Text(
                            outside.map((p) => p.displayName).join(', '),
                            style: context.text.bodyMedium?.copyWith(
                              color: context.lm.textSecondary,
                            ),
                          ),
                          if (access.edit) ...[
                            const SizedBox(height: Insets.md),
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: LmButton(
                                label: l10n.teamsAddToTeam,
                                onPressed: () => showAddMembersSheet(
                                  context,
                                  ref,
                                  teams: list,
                                  preselected: {
                                    for (final p in outside) p.userId,
                                  },
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// `.lm-teamrow`: a badge, the name over "3 members, 57 open", and a
/// chevron (or the "Empty" tag for a team with no members).
class _TeamRow extends StatelessWidget {
  const _TeamRow({
    required this.team,
    required this.open,
    required this.first,
    required this.onTap,
  });

  final Team team;
  final int? open;
  final bool first;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lm = context.lm;
    final count = team.members.length;
    final summary = count == 0
        ? l10n.teamsNoMembers
        : open == null
        ? l10n.teamsMembers(count)
        : l10n.teamsMembersOpen(count, open!);
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          border: first ? null : Border(top: BorderSide(color: lm.border)),
        ),
        child: Row(
          children: [
            const LmBadge(LucideIcons.users),
            const SizedBox(width: Insets.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    team.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.titleSmall,
                  ),
                  Text(
                    summary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.bodyMedium?.copyWith(
                      color: lm.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: Insets.md),
            if (count == 0)
              LmTag(l10n.teamsEmptyTag, tone: LmTone.warning)
            else
              Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? LucideIcons.chevronLeft
                    : LucideIcons.chevronRight,
                size: 16,
                color: lm.textMuted,
              ),
          ],
        ),
      ),
    );
  }
}
