import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/i18n/arb/app_localizations.dart';
import '../../core/providers.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_theme.dart';
import '../../data/repos/teams_repo.dart';
import '../../data/repos/tenant_repo.dart';
import '../shared/lm.dart';
import 'teams_providers.dart';

/// The sheets and menus of the Teams screens. Every change goes through
/// [_change], which re-reads the teams afterwards so both screens follow.

/// Runs a change, refreshes the teams and says so when it failed. Returns
/// whether it worked.
Future<bool> _change(
  BuildContext context,
  WidgetRef ref,
  Future<void> Function(TeamsRepo repo) action, {
  String? done,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  final repo = ref.read(teamsRepoProvider);
  final reread = _rereadTeams(context);
  try {
    await action(repo);
    reread();
    if (done != null) {
      messenger.showSnackBar(SnackBar(content: Text(done)));
    }
    return true;
  } catch (_) {
    reread();
    messenger.showSnackBar(SnackBar(content: Text(l10n.teamsActionFailed)));
    return false;
  }
}

/// A "read the teams again" call that is safe after an await: it goes through
/// the provider container, not the widget's ref, which may be gone by then
/// (the person can leave the screen while the request is in flight).
VoidCallback _rereadTeams(BuildContext context) {
  final container = ProviderScope.containerOf(context, listen: false);
  return () => container.invalidate(teamsProvider);
}

Future<T?> _showSheet<T>(BuildContext context, WidgetBuilder builder) =>
    showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: builder,
    );

/// Sheet frame: a title, an optional line under it, the content, and the
/// actions in a row at the bottom. Moves up with the keyboard.
class _SheetFrame extends StatelessWidget {
  const _SheetFrame({
    required this.title,
    this.subtitle,
    required this.content,
    this.actions = const [],
  });

  final String title;
  final String? subtitle;
  final List<Widget> content;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: Insets.xxl,
        right: Insets.xxl,
        bottom: MediaQuery.viewInsetsOf(context).bottom + Insets.lg,
      ),
      // Scrolls when the keyboard leaves less room than the content needs.
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(title, style: context.text.titleLarge),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 2),
              Text(
                subtitle!,
                style: context.text.bodyMedium?.copyWith(
                  color: context.lm.textSecondary,
                ),
              ),
            ],
            const SizedBox(height: Insets.lg),
            ...content,
            if (actions.isNotEmpty) ...[
              const SizedBox(height: Insets.xxl),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  for (final (i, a) in actions.indexed) ...[
                    if (i > 0) const SizedBox(width: Insets.sm),
                    a,
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A menu row in a sheet (`.lm-menu button`).
class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: Controls.lg),
        padding: const EdgeInsets.symmetric(horizontal: Insets.xxl),
        child: Row(
          children: [
            Icon(icon, size: 16, color: danger ? lm.dangerText : lm.textMuted),
            const SizedBox(width: Insets.md),
            Expanded(
              child: Text(
                label,
                style: context.text.bodyMedium?.copyWith(
                  color: danger ? lm.dangerText : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// New team
// ---------------------------------------------------------------------------

/// Asks for a name and, when the member may edit teams, a first lead.
Future<void> showNewTeamSheet(BuildContext context, WidgetRef ref) async {
  final canAddPeople = ref.read(teamAccessProvider).edit;
  final people = canAddPeople
      ? (ref.read(teamPeopleProvider).value ?? const <TenantMemberLite>[])
      : const <TenantMemberLite>[];
  final draft = await _showSheet<(String, String?)>(
    context,
    (_) => _NewTeamSheet(people: people),
  );
  if (draft == null || !context.mounted) return;
  final (name, leadId) = draft;
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final repo = ref.read(teamsRepoProvider);
  final reread = _rereadTeams(context);
  try {
    final team = await repo.create(name);
    if (leadId != null) {
      try {
        await repo.addMember(team.id, leadId, isLead: true);
      } catch (_) {
        reread();
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.teamsCreatedNoLead)),
        );
        return;
      }
    }
    reread();
    messenger.showSnackBar(SnackBar(content: Text(l10n.teamsCreated)));
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.teamsActionFailed)));
  }
}

class _NewTeamSheet extends StatefulWidget {
  const _NewTeamSheet({required this.people});

  final List<TenantMemberLite> people;

  @override
  State<_NewTeamSheet> createState() => _NewTeamSheetState();
}

class _NewTeamSheetState extends State<_NewTeamSheet> {
  final _name = TextEditingController();
  String? _leadId;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = _name.text.trim();
    return _SheetFrame(
      title: l10n.teamsNew,
      content: [
        TextField(
          controller: _name,
          autofocus: true,
          maxLength: 80,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: l10n.teamsNameLabel,
            counterText: '',
          ),
        ),
        if (widget.people.isNotEmpty) ...[
          const SizedBox(height: Insets.md),
          DropdownButtonFormField<String?>(
            initialValue: _leadId,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.teamsLeadLabel),
            items: [
              DropdownMenuItem(value: null, child: Text(l10n.teamsLeadNone)),
              for (final p in widget.people)
                DropdownMenuItem(
                  value: p.userId,
                  child: Text(p.displayName, overflow: TextOverflow.ellipsis),
                ),
            ],
            onChanged: (v) => setState(() => _leadId = v),
          ),
        ],
      ],
      actions: [
        LmButton(
          label: l10n.cancel,
          kind: LmButtonKind.ghost,
          onPressed: () => Navigator.pop(context),
        ),
        LmButton(
          label: l10n.teamsCreate,
          kind: LmButtonKind.primary,
          onPressed: name.isEmpty
              ? null
              : () => Navigator.pop(context, (name, _leadId)),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Add members
// ---------------------------------------------------------------------------

/// Tick people to add to a team. With [team] the team is fixed; without it
/// (from "Add to a team") the sheet also asks which team. [preselected]
/// starts with those people ticked.
Future<void> showAddMembersSheet(
  BuildContext context,
  WidgetRef ref, {
  required List<Team> teams,
  Team? team,
  Set<String> preselected = const {},
}) async {
  final people = ref.read(teamPeopleProvider).value ?? const [];
  final pick = await _showSheet<(Team, List<String>)>(
    context,
    (_) => _AddMembersSheet(
      teams: teams,
      team: team,
      people: people,
      preselected: preselected,
    ),
  );
  if (pick == null || !context.mounted) return;
  final (target, userIds) = pick;
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final repo = ref.read(teamsRepoProvider);
  final reread = _rereadTeams(context);
  var done = 0;
  for (final id in userIds) {
    try {
      await repo.addMember(target.id, id);
      done++;
    } catch (_) {
      break;
    }
  }
  reread();
  messenger.showSnackBar(
    SnackBar(
      content: Text(
        done == userIds.length
            ? l10n.teamsAdded(done, target.name)
            : done == 0
            ? l10n.teamsActionFailed
            : l10n.teamsAddedSome(done, userIds.length),
      ),
    ),
  );
}

class _AddMembersSheet extends StatefulWidget {
  const _AddMembersSheet({
    required this.teams,
    required this.team,
    required this.people,
    required this.preselected,
  });

  final List<Team> teams;
  final Team? team;
  final List<TenantMemberLite> people;
  final Set<String> preselected;

  @override
  State<_AddMembersSheet> createState() => _AddMembersSheetState();
}

class _AddMembersSheetState extends State<_AddMembersSheet> {
  late Team _team = widget.team ?? widget.teams.first;
  late final Set<String> _picked = {...widget.preselected};
  String _query = '';

  /// People not in the chosen team yet; those in no team come first.
  List<TenantMemberLite> get _candidates {
    final inTeam = {for (final m in _team.members) m.userId};
    final placed = {
      for (final t in widget.teams)
        for (final m in t.members) m.userId,
    };
    final q = _query.trim().toLowerCase();
    final list = [
      for (final p in widget.people)
        if (!inTeam.contains(p.userId) &&
            (q.isEmpty || p.displayName.toLowerCase().contains(q)))
          p,
    ];
    list.sort((a, b) {
      final ap = placed.contains(a.userId);
      final bp = placed.contains(b.userId);
      if (ap != bp) return ap ? 1 : -1;
      return a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase());
    });
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lm = context.lm;
    final candidates = _candidates;
    final inTeam = {for (final m in _team.members) m.userId};
    final chosen = [
      for (final id in _picked)
        if (!inTeam.contains(id)) id,
    ];
    return _SheetFrame(
      title: widget.team == null
          ? l10n.teamsAddToTeam
          : l10n.teamsAddTitle(_team.name),
      content: [
        if (widget.team == null) ...[
          DropdownButtonFormField<String>(
            initialValue: _team.id,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.teamsPickTeam),
            items: [
              for (final t in widget.teams)
                DropdownMenuItem(
                  value: t.id,
                  child: Text(t.name, overflow: TextOverflow.ellipsis),
                ),
            ],
            onChanged: (id) => setState(
              () => _team = widget.teams.firstWhere((t) => t.id == id),
            ),
          ),
          const SizedBox(height: Insets.md),
        ],
        TextField(
          onChanged: (v) => setState(() => _query = v),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: l10n.teamsAddSearch,
            prefixIcon: const Icon(LucideIcons.search, size: 16),
          ),
        ),
        const SizedBox(height: Insets.md),
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 240),
          child: candidates.isEmpty
              ? Padding(
                  padding: const EdgeInsets.symmetric(vertical: Insets.lg),
                  child: Text(
                    _query.trim().isEmpty
                        ? l10n.teamsAddNone
                        : l10n.teamsNoResults,
                    style: context.text.bodyMedium?.copyWith(
                      color: lm.textSecondary,
                    ),
                  ),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  itemCount: candidates.length,
                  itemBuilder: (context, i) {
                    final p = candidates[i];
                    final on = _picked.contains(p.userId);
                    void toggle() => setState(
                      () =>
                          on ? _picked.remove(p.userId) : _picked.add(p.userId),
                    );
                    return LmItem(
                      first: i == 0,
                      onTap: toggle,
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      gap: Insets.xs,
                      leading: LmCheck(
                        value: on,
                        label: p.displayName,
                        onChanged: (_) => toggle(),
                      ),
                      title: Text(p.displayName),
                    );
                  },
                ),
        ),
      ],
      actions: [
        LmButton(
          label: l10n.cancel,
          kind: LmButtonKind.ghost,
          onPressed: () => Navigator.pop(context),
        ),
        LmButton(
          label: chosen.isEmpty
              ? l10n.teamsAddMembers
              : l10n.teamsAddCount(chosen.length),
          kind: LmButtonKind.primary,
          onPressed: chosen.isEmpty
              ? null
              : () => Navigator.pop(context, (_team, chosen)),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Team menu: rename, delete
// ---------------------------------------------------------------------------

Future<void> showTeamMenu(
  BuildContext context,
  WidgetRef ref, {
  required Team team,
  required Map<String, String> names,
  required VoidCallback onDeleted,
}) async {
  final access = ref.read(teamAccessProvider);
  final l10n = AppLocalizations.of(context);
  final choice = await showModalBottomSheet<String>(
    context: context,
    builder: (sheet) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (access.edit)
            _MenuRow(
              icon: LucideIcons.pencil,
              label: l10n.teamsRename,
              onTap: () => Navigator.pop(sheet, 'rename'),
            ),
          if (access.delete)
            _MenuRow(
              icon: LucideIcons.trash2,
              label: l10n.teamsDelete,
              danger: true,
              onTap: () => Navigator.pop(sheet, 'delete'),
            ),
          const SizedBox(height: Insets.sm),
        ],
      ),
    ),
  );
  if (choice == null || !context.mounted) return;
  if (choice == 'rename') {
    final name = await _showSheet<String>(
      context,
      (_) => _RenameSheet(current: team.name),
    );
    if (name == null || name == team.name || !context.mounted) return;
    await _change(context, ref, (repo) => repo.rename(team.id, name));
    return;
  }
  final confirmed = await _confirm(
    context,
    title: l10n.teamsDeleteTitle(team.name),
    body: l10n.teamsDeleteBody,
    action: l10n.teamsDelete,
  );
  if (!confirmed || !context.mounted) return;
  final ok = await _change(context, ref, (repo) => repo.delete(team.id));
  if (ok) onDeleted();
}

class _RenameSheet extends StatefulWidget {
  const _RenameSheet({required this.current});

  final String current;

  @override
  State<_RenameSheet> createState() => _RenameSheetState();
}

class _RenameSheetState extends State<_RenameSheet> {
  late final _name = TextEditingController(text: widget.current);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = _name.text.trim();
    return _SheetFrame(
      title: l10n.teamsRenameTitle,
      content: [
        TextField(
          controller: _name,
          autofocus: true,
          maxLength: 80,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: l10n.teamsNameLabel,
            counterText: '',
          ),
        ),
      ],
      actions: [
        LmButton(
          label: l10n.cancel,
          kind: LmButtonKind.ghost,
          onPressed: () => Navigator.pop(context),
        ),
        LmButton(
          label: l10n.teamsSave,
          kind: LmButtonKind.primary,
          onPressed: name.isEmpty || name == widget.current
              ? null
              : () => Navigator.pop(context, name),
        ),
      ],
    );
  }
}

/// A destructive confirmation. Returns true only on the danger button.
Future<bool> _confirm(
  BuildContext context, {
  required String title,
  required String body,
  required String action,
}) async {
  final l10n = AppLocalizations.of(context);
  final ok = await _showSheet<bool>(
    context,
    (sheet) => _SheetFrame(
      title: title,
      subtitle: body,
      content: const [],
      actions: [
        LmButton(
          label: l10n.cancel,
          kind: LmButtonKind.ghost,
          onPressed: () => Navigator.pop(sheet, false),
        ),
        LmButton(
          label: action,
          kind: LmButtonKind.danger,
          onPressed: () => Navigator.pop(sheet, true),
        ),
      ],
    ),
  );
  return ok ?? false;
}

// ---------------------------------------------------------------------------
// Member menu: lead, move, remove
// ---------------------------------------------------------------------------

Future<void> showMemberMenu(
  BuildContext context,
  WidgetRef ref, {
  required Team team,
  required List<Team> teams,
  required TeamMemberLink member,
  required String name,
}) async {
  final l10n = AppLocalizations.of(context);
  // Teams this person is not in yet.
  final others = [
    for (final t in teams)
      if (t.id != team.id && !t.members.any((m) => m.userId == member.userId))
        t,
  ];
  final choice = await showModalBottomSheet<String>(
    context: context,
    builder: (sheet) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _MenuRow(
            icon: LucideIcons.crown,
            label: member.isLead ? l10n.teamsRemoveLead : l10n.teamsMakeLead,
            onTap: () => Navigator.pop(sheet, 'lead'),
          ),
          if (others.isNotEmpty)
            _MenuRow(
              icon: LucideIcons.arrowRightLeft,
              label: l10n.teamsMove,
              onTap: () => Navigator.pop(sheet, 'move'),
            ),
          _MenuRow(
            icon: LucideIcons.userMinus,
            label: l10n.teamsRemove,
            danger: true,
            onTap: () => Navigator.pop(sheet, 'remove'),
          ),
          const SizedBox(height: Insets.sm),
        ],
      ),
    ),
  );
  if (choice == null || !context.mounted) return;

  switch (choice) {
    case 'lead':
      await _change(
        context,
        ref,
        (repo) => repo.setLead(team.id, member.userId, !member.isLead),
      );
    case 'move':
      final target = await showModalBottomSheet<Team>(
        context: context,
        builder: (sheet) => SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    Insets.xxl,
                    0,
                    Insets.xxl,
                    Insets.sm,
                  ),
                  child: Text(
                    l10n.teamsMoveTitle(name),
                    style: sheet.text.titleLarge,
                  ),
                ),
                for (final t in others)
                  _MenuRow(
                    icon: LucideIcons.users,
                    label: t.name,
                    onTap: () => Navigator.pop(sheet, t),
                  ),
                const SizedBox(height: Insets.sm),
              ],
            ),
          ),
        ),
      );
      if (target == null || !context.mounted) return;
      await _move(
        context,
        ref,
        from: team,
        to: target,
        member: member,
        name: name,
      );
    case 'remove':
      final confirmed = await _confirm(
        context,
        title: l10n.teamsRemoveTitle(name, team.name),
        body: l10n.teamsRemoveBody,
        action: l10n.teamsRemoveConfirm,
      );
      if (!confirmed || !context.mounted) return;
      await _change(
        context,
        ref,
        (repo) => repo.removeMember(team.id, member.userId),
      );
  }
}

/// Adds the member to the new team (keeping the lead role), then removes
/// them from the old one. If only the first half worked, says so: the person
/// is then in both teams.
Future<void> _move(
  BuildContext context,
  WidgetRef ref, {
  required Team from,
  required Team to,
  required TeamMemberLink member,
  required String name,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final repo = ref.read(teamsRepoProvider);
  final reread = _rereadTeams(context);
  try {
    await repo.addMember(to.id, member.userId, isLead: member.isLead);
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.teamsActionFailed)));
    return;
  }
  try {
    await repo.removeMember(from.id, member.userId);
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.teamsMoved(name, to.name))),
    );
  } catch (_) {
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.teamsMovedHalf(name, to.name, from.name))),
    );
  } finally {
    reread();
  }
}
