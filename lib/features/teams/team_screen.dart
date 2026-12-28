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

/// One team: who leads it, its members with what each is doing now and how
/// many chats they hold, and the actions on the team and on each member.
class TeamScreen extends ConsumerWidget {
  const TeamScreen({super.key, required this.teamId});

  final String teamId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final access = ref.watch(teamAccessProvider);
    final teams = ref.watch(teamsProvider);
    final people = ref.watch(teamPeopleProvider).value ?? const [];
    final open = ref.watch(memberOpenChatsProvider).value;
    final now = ref.watch(memberNowProvider).value;
    final names = {for (final p in people) p.userId: p.displayName};

    final list = teams.value;
    Team? team;
    for (final t in list ?? const <Team>[]) {
      if (t.id == teamId) team = t;
    }

    Future<void> refresh() async {
      ref.invalidate(memberOpenChatsProvider);
      ref.invalidate(memberNowProvider);
      ref.invalidate(teamsProvider);
      // A failed re-read shows in the list itself; nothing to rethrow.
      try {
        await ref.read(teamsProvider.future);
      } catch (_) {}
    }

    final found = team;
    return Column(
      children: [
        LmPageBar(
          title: found?.name ?? l10n.teamsTitle,
          onBack: () => context.pop(),
          backTooltip: l10n.teamsBack,
          actions: [
            if (found != null && (access.edit || access.delete))
              LmButton(
                icon: LucideIcons.ellipsis,
                kind: LmButtonKind.ghost,
                tooltip: l10n.teamsMenu,
                onPressed: () => showTeamMenu(
                  context,
                  ref,
                  team: found,
                  names: names,
                  onDeleted: () {
                    if (context.mounted) context.pop();
                  },
                ),
              ),
          ],
        ),
        Expanded(
          child: Builder(
            builder: (context) {
              if (list == null) {
                return teams.hasError
                    ? ErrorRetry(onRetry: refresh)
                    : const SkeletonList(count: 4, lines: 1);
              }
              if (found == null) {
                // Deleted from somewhere else while this screen was open.
                return LmEmpty(message: l10n.teamsGone);
              }
              return RefreshIndicator(
                onRefresh: refresh,
                child: _TeamBody(
                  team: found,
                  teams: list,
                  names: names,
                  open: open,
                  now: now,
                  canEdit: access.edit,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _TeamBody extends ConsumerWidget {
  const _TeamBody({
    required this.team,
    required this.teams,
    required this.names,
    required this.open,
    required this.now,
    required this.canEdit,
  });

  final Team team;
  final List<Team> teams;
  final Map<String, String> names;
  final Map<String, int>? open;
  final Map<String, MemberNow>? now;
  final bool canEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final lm = context.lm;
    final members = orderedMembers(team, names);
    final leads = [
      for (final m in members)
        if (m.isLead) names[m.userId] ?? l10n.teamsUnknownMember,
    ];
    final total = teamOpenChats(team, open);
    final summary = [
      if (members.isNotEmpty)
        leads.isEmpty ? l10n.teamsNoLead : l10n.teamsLedBy(leads.join(', ')),
      if (members.isNotEmpty && total != null) l10n.teamsOpenChats(total),
    ].join(' ');
    final at = DateTime.now();

    final addMembers = canEdit
        ? LmButton(
            label: l10n.teamsAddMembers,
            icon: LucideIcons.userPlus,
            kind: LmButtonKind.primary,
            tile: true,
            block: true,
            onPressed: () =>
                showAddMembersSheet(context, ref, teams: teams, team: team),
          )
        : null;

    if (members.isEmpty) {
      return ListView(
        padding: const EdgeInsets.symmetric(horizontal: Insets.lg),
        children: [
          LmEmpty(
            title: l10n.teamsNoMembers,
            message: l10n.teamsEmptyBody,
            action: addMembers,
          ),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(Insets.lg, 0, Insets.lg, Insets.xxl),
      children: [
        if (summary.isNotEmpty) ...[
          Text(
            summary,
            style: context.text.bodyMedium?.copyWith(color: lm.textSecondary),
          ),
          const SizedBox(height: Insets.lg),
        ],
        LmCard(
          children: [
            for (final (i, m) in members.indexed)
              _MemberRow(
                name: names[m.userId] ?? l10n.teamsUnknownMember,
                isLead: m.isLead,
                first: i == 0,
                state: now == null ? null : nowStateOf(now![m.userId], at),
                open: open?[m.userId],
                overloaded: isOverloaded(team, m.userId, open),
                onMore: canEdit
                    ? () => showMemberMenu(
                        context,
                        ref,
                        team: team,
                        teams: teams,
                        member: m,
                        name: names[m.userId] ?? l10n.teamsUnknownMember,
                      )
                    : null,
              ),
          ],
        ),
        if (addMembers != null) ...[
          const SizedBox(height: Insets.lg),
          addMembers,
        ],
      ],
    );
  }
}

class _MemberRow extends StatelessWidget {
  const _MemberRow({
    required this.name,
    required this.isLead,
    required this.first,
    required this.state,
    required this.open,
    required this.overloaded,
    required this.onMore,
  });

  final String name;
  final bool isLead;
  final bool first;
  final NowState? state;
  final int? open;
  final bool overloaded;
  final VoidCallback? onMore;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lm = context.lm;
    final status = switch (state) {
      null => null,
      NowState.working => l10n.teamsNowWorking,
      NowState.away => l10n.teamsNowAway,
      NowState.onBreak => l10n.teamsNowBreak,
      NowState.meeting => l10n.teamsNowMeeting,
      NowState.coaching => l10n.teamsNowCoaching,
      NowState.offline => l10n.teamsNowOffline,
    };
    return LmItem(
      first: first,
      padding: const EdgeInsetsDirectional.only(
        start: Insets.lg,
        end: Insets.sm,
        top: Insets.md,
        bottom: Insets.md,
      ),
      leading: LmAvatar(initials: initialsOf(name)),
      title: Row(
        children: [
          Flexible(
            child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          if (isLead) ...[
            const SizedBox(width: Insets.sm),
            LmTag(l10n.teamsLead, dot: false),
          ],
        ],
      ),
      subtitle: status == null ? null : Text(status),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (open != null)
            Text(
              l10n.teamsOpen(open!),
              style: context.text.labelMedium?.copyWith(
                color: overloaded ? lm.warningText : null,
              ),
            ),
          if (onMore != null)
            LmButton(
              icon: LucideIcons.ellipsis,
              kind: LmButtonKind.ghost,
              tooltip: l10n.teamsMemberMore(name),
              onPressed: onMore,
            )
          else
            const SizedBox(width: Insets.sm),
        ],
      ),
    );
  }
}
