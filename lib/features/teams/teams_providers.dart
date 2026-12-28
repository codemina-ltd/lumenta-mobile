import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../data/repos/teams_repo.dart';
import '../../data/repos/tenant_repo.dart';
import '../auth/auth_controller.dart';
import '../shared/member_permissions.dart';

/// Permission keys of the Teams screens (same keys as the web portal).
abstract final class TeamPermissions {
  static const create = 'team:create';
  static const edit = 'team:edit';
  static const delete = 'team:delete';
  static const agentStatus = 'agent_status:view';
}

/// What the signed-in member may do with teams. The team list itself needs
/// any one of the three.
class TeamAccess {
  const TeamAccess({
    required this.create,
    required this.edit,
    required this.delete,
    required this.agentStatus,
  });

  final bool create;
  final bool edit;
  final bool delete;
  final bool agentStatus;

  bool get any => create || edit || delete;

  /// Until the permissions have loaded nothing is offered.
  static const none = TeamAccess(
    create: false,
    edit: false,
    delete: false,
    agentStatus: false,
  );

  factory TeamAccess.from(Map<String, bool>? permissions) {
    if (permissions == null) return none;
    bool can(String key) => permissions[key] ?? false;
    return TeamAccess(
      create: can(TeamPermissions.create),
      edit: can(TeamPermissions.edit),
      delete: can(TeamPermissions.delete),
      agentStatus: can(TeamPermissions.agentStatus),
    );
  }
}

final teamAccessProvider = Provider<TeamAccess>(
  (ref) => TeamAccess.from(ref.watch(memberPermissionsProvider).value),
);

/// The workspace's teams. Re-read after every change with `ref.invalidate`.
/// Like the three reads below it is dropped when no screen shows it, so
/// coming back to Teams reads it again.
final teamsProvider = FutureProvider.autoDispose<List<Team>>((ref) async {
  ref.watch(authControllerProvider.select((s) => s.activeTenantId));
  return ref.watch(teamsRepoProvider).list();
});

/// Everyone in the workspace, for names and for the pickers.
final teamPeopleProvider = FutureProvider.autoDispose<List<TenantMemberLite>>((
  ref,
) async {
  final tenantId = ref.watch(
    authControllerProvider.select((s) => s.activeTenantId),
  );
  if (tenantId == null) return const [];
  return ref.watch(tenantRepoProvider).members(tenantId);
});

/// Open chats per member. A failure reads as "no counts", so the screens
/// still show the teams.
final memberOpenChatsProvider = FutureProvider.autoDispose<Map<String, int>?>((
  ref,
) async {
  final tenantId = ref.watch(
    authControllerProvider.select((s) => s.activeTenantId),
  );
  if (tenantId == null) return null;
  try {
    return await ref.watch(teamsRepoProvider).openChats(tenantId);
  } catch (_) {
    return null;
  }
});

/// What each member is doing now. Null when the signed-in member may not
/// see agent status, or the read failed; the status line is then left out.
final memberNowProvider = FutureProvider.autoDispose<Map<String, MemberNow>?>((
  ref,
) async {
  ref.watch(authControllerProvider.select((s) => s.activeTenantId));
  if (!ref.watch(teamAccessProvider).agentStatus) return null;
  try {
    return await ref.watch(teamsRepoProvider).agentStatus();
  } catch (_) {
    return null;
  }
});

/// The states a member's "now" line can show.
enum NowState { working, away, onBreak, meeting, coaching, offline }

/// A member counts as away after two minutes without activity while their
/// status is "working" (the same window the portal uses).
const _activeWindow = Duration(minutes: 2);

NowState nowStateOf(MemberNow? now, DateTime at) {
  switch (now?.status) {
    case 'working':
      if (now!.subState == 'away') return NowState.away;
      final last = now.lastActivityAt;
      if (last != null && at.difference(last) >= _activeWindow) {
        return NowState.away;
      }
      return NowState.working;
    case 'break':
      return NowState.onBreak;
    case 'meeting':
      return NowState.meeting;
    case 'coaching':
      return NowState.coaching;
    default:
      return NowState.offline;
  }
}

/// Open chats of a team: the sum over its members, or null without counts.
int? teamOpenChats(Team team, Map<String, int>? open) {
  if (open == null) return null;
  var total = 0;
  for (final m in team.members) {
    total += open[m.userId] ?? 0;
  }
  return total;
}

/// True when [userId] holds more than twice the open chats of the next
/// busiest member of the team (and that member holds at least one).
bool isOverloaded(Team team, String userId, Map<String, int>? open) {
  if (open == null) return false;
  final mine = open[userId] ?? 0;
  var next = 0;
  for (final m in team.members) {
    if (m.userId == userId) continue;
    final n = open[m.userId] ?? 0;
    if (n > next) next = n;
  }
  return next > 0 && mine > next * 2;
}

/// Members of a team in display order: leads first, then by name.
List<TeamMemberLink> orderedMembers(Team team, Map<String, String> names) {
  final members = [...team.members];
  members.sort((a, b) {
    if (a.isLead != b.isLead) return a.isLead ? -1 : 1;
    return (names[a.userId] ?? a.userId).toLowerCase().compareTo(
      (names[b.userId] ?? b.userId).toLowerCase(),
    );
  });
  return members;
}

/// People who are in no team.
List<TenantMemberLite> peopleInNoTeam(
  List<Team> teams,
  List<TenantMemberLite> people,
) {
  final placed = {
    for (final t in teams)
      for (final m in t.members) m.userId,
  };
  return [
    for (final p in people)
      if (!placed.contains(p.userId)) p,
  ];
}

/// Two-letter initials of a display name.
String initialsOf(String name) {
  final parts = name
      .split(RegExp(r'\s+'))
      .where((p) => RegExp(r'[\p{L}\p{N}]', unicode: true).hasMatch(p))
      .toList();
  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
  return (parts[0].substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
}
