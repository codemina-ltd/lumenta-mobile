import 'package:dio/dio.dart';

/// A member's place in a team.
class TeamMemberLink {
  const TeamMemberLink({required this.userId, required this.isLead});

  final String userId;
  final bool isLead;

  factory TeamMemberLink.fromMap(Map<String, dynamic> m) => TeamMemberLink(
    userId: m['userId'] as String,
    isLead: m['isLead'] == true,
  );
}

/// A team of workspace members. Teams scope permissions; a team can have
/// more than one lead, or none.
class Team {
  const Team({required this.id, required this.name, required this.members});

  final String id;
  final String name;
  final List<TeamMemberLink> members;

  factory Team.fromMap(Map<String, dynamic> m) => Team(
    id: m['id'] as String,
    name: (m['name'] as String?) ?? '',
    members: [
      for (final e in (m['members'] as List<dynamic>? ?? const []))
        TeamMemberLink.fromMap(e as Map<String, dynamic>),
    ],
  );
}

/// What a member is doing right now (agent status), as the server last saw
/// it. [status] is null when the member is offline.
class MemberNow {
  const MemberNow({
    required this.userId,
    required this.status,
    required this.subState,
    required this.lastActivityAt,
  });

  final String userId;
  final String? status;
  final String? subState;
  final DateTime? lastActivityAt;

  factory MemberNow.fromMap(Map<String, dynamic> m) => MemberNow(
    userId: m['userId'] as String,
    status: m['status'] as String?,
    subState: m['subState'] as String?,
    lastActivityAt: m['lastActivityAt'] == null
        ? null
        : DateTime.tryParse(m['lastActivityAt'] as String),
  );
}

/// `/teams` plus the two member read-outs the Teams screens show.
class TeamsRepo {
  TeamsRepo(this._dio);
  final Dio _dio;

  Future<List<Team>> list() async {
    final res = await _dio.get<Map<String, dynamic>>('/teams');
    return [
      for (final e in (res.data?['data'] as List<dynamic>? ?? const []))
        Team.fromMap(e as Map<String, dynamic>),
    ];
  }

  Future<Team> create(String name) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '/teams',
      data: {'name': name},
    );
    final body = res.data ?? const {};
    return Team.fromMap((body['data'] as Map<String, dynamic>?) ?? body);
  }

  Future<void> rename(String teamId, String name) =>
      _dio.patch<void>('/teams/$teamId', data: {'name': name});

  Future<void> delete(String teamId) => _dio.delete<void>('/teams/$teamId');

  Future<void> addMember(String teamId, String userId, {bool isLead = false}) =>
      _dio.post<void>(
        '/teams/$teamId/members',
        data: {'userId': userId, if (isLead) 'isLead': true},
      );

  Future<void> setLead(String teamId, String userId, bool isLead) => _dio
      .patch<void>('/teams/$teamId/members/$userId', data: {'isLead': isLead});

  Future<void> removeMember(String teamId, String userId) =>
      _dio.delete<void>('/teams/$teamId/members/$userId');

  /// Open chats each member holds: `userId -> count`.
  Future<Map<String, int>> openChats(String tenantId) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '/tenants/$tenantId/members/open-chats',
    );
    return {
      for (final e in (res.data?['data'] as List<dynamic>? ?? const []))
        (e as Map<String, dynamic>)['userId'] as String:
            (e['open'] as num?)?.toInt() ?? 0,
    };
  }

  /// Every member's current agent status.
  Future<Map<String, MemberNow>> agentStatus() async {
    final res = await _dio.get<dynamic>('/agent-status/team');
    final body = res.data;
    final list = body is List
        ? body
        : (body is Map ? body['data'] as List<dynamic>? : null) ?? const [];
    return {
      for (final e in list)
        (e as Map<String, dynamic>)['userId'] as String: MemberNow.fromMap(e),
    };
  }
}
