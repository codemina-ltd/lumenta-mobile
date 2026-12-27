import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/core/i18n/arb/app_localizations.dart';
import 'package:mobile/core/theme/app_theme.dart';
import 'package:mobile/data/repos/teams_repo.dart';
import 'package:mobile/data/repos/tenant_repo.dart';
import 'package:mobile/features/auth/auth_controller.dart';
import 'package:mobile/features/shared/member_permissions.dart';
import 'package:mobile/features/teams/team_screen.dart';
import 'package:mobile/features/teams/teams_providers.dart';
import 'package:mobile/features/teams/teams_screen.dart';

class _StubAuthController extends AuthController {
  @override
  AuthState build() => const AuthState(
    status: AuthStatus.authenticated,
    activeTenantId: 'tenant-1',
  );
}

const _north = Team(
  id: 't1',
  name: 'North desk',
  members: [
    TeamMemberLink(userId: 'u2', isLead: false),
    TeamMemberLink(userId: 'u1', isLead: true),
    TeamMemberLink(userId: 'u3', isLead: false),
  ],
);
const _empty = Team(id: 't2', name: 'Night desk', members: []);

const _people = [
  TenantMemberLite(userId: 'u1', role: 'ADMIN', displayName: 'Rana Aziz'),
  TenantMemberLite(userId: 'u2', role: 'MEMBER', displayName: 'Omar Said'),
  TenantMemberLite(userId: 'u3', role: 'MEMBER', displayName: 'Ines Petit'),
  TenantMemberLite(userId: 'u4', role: 'MEMBER', displayName: 'Jon Vale'),
];

Widget _host(Widget child, {Map<String, bool> permissions = const {}}) =>
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith(_StubAuthController.new),
        memberPermissionsProvider.overrideWith((ref) async => permissions),
        teamsProvider.overrideWith((ref) async => const [_north, _empty]),
        teamPeopleProvider.overrideWith((ref) async => _people),
        memberOpenChatsProvider.overrideWith(
          (ref) async => const {'u1': 2, 'u2': 9, 'u3': 4},
        ),
        memberNowProvider.overrideWith((ref) async => null),
      ],
      child: MaterialApp(
        theme: AppTheme.light,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    );

void main() {
  group('team rules', () {
    test('open chats of a team are the sum over its members', () {
      expect(teamOpenChats(_north, const {'u1': 2, 'u2': 9, 'u9': 50}), 11);
      expect(teamOpenChats(_north, null), isNull);
    });

    test('overloaded means more than twice the next busiest member', () {
      const open = {'u1': 2, 'u2': 9, 'u3': 4};
      expect(isOverloaded(_north, 'u2', open), isTrue);
      expect(isOverloaded(_north, 'u3', open), isFalse);
      // Exactly twice is not over.
      expect(isOverloaded(_north, 'u2', const {'u2': 8, 'u3': 4}), isFalse);
      // Nobody else holds a chat: nothing to compare with.
      expect(isOverloaded(_north, 'u2', const {'u2': 8}), isFalse);
      expect(isOverloaded(_north, 'u2', null), isFalse);
    });

    test('leads come first, then names in order', () {
      final names = {for (final p in _people) p.userId: p.displayName};
      expect(orderedMembers(_north, names).map((m) => m.userId), [
        'u1',
        'u3',
        'u2',
      ]);
    });

    test('people in no team', () {
      expect(
        peopleInNoTeam(const [_north, _empty], _people).map((p) => p.userId),
        ['u4'],
      );
    });

    test('a working member with no activity for two minutes is away', () {
      final at = DateTime.utc(2026, 1, 1, 12);
      MemberNow now(String? status, {Duration ago = Duration.zero}) =>
          MemberNow(
            userId: 'u1',
            status: status,
            subState: null,
            lastActivityAt: at.subtract(ago),
          );
      expect(nowStateOf(now('working'), at), NowState.working);
      expect(
        nowStateOf(now('working', ago: const Duration(minutes: 2)), at),
        NowState.away,
      );
      expect(nowStateOf(now('break'), at), NowState.onBreak);
      expect(nowStateOf(now(null), at), NowState.offline);
      expect(nowStateOf(null, at), NowState.offline);
    });

    test('access without loaded permissions offers nothing', () {
      expect(TeamAccess.from(null).any, isFalse);
      expect(TeamAccess.from(const {'team:edit': true}).any, isTrue);
      expect(TeamAccess.from(const {'team:edit': true}).create, isFalse);
    });

    test('initials', () {
      expect(initialsOf('Rana Aziz'), 'RA');
      expect(initialsOf('omar'), 'O');
      expect(initialsOf('  '), '?');
    });
  });

  testWidgets('teams list shows each team, its load and people in no team', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        const TeamsScreen(),
        permissions: const {'team:create': true, 'team:edit': true},
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('North desk'), findsOneWidget);
    expect(find.text('3 members, 15 open'), findsOneWidget);
    expect(find.text('Night desk'), findsOneWidget);
    expect(find.text('No members yet'), findsOneWidget);
    expect(find.text('Empty'), findsOneWidget);
    expect(find.text('1 person is in no team'), findsOneWidget);
    expect(find.text('Add to a team'), findsOneWidget);
    expect(find.byTooltip('New team'), findsOneWidget);
  });

  testWidgets('teams list offers no changes without the permissions', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(const TeamsScreen(), permissions: const {'team:delete': true}),
    );
    await tester.pumpAndSettle();

    expect(find.text('North desk'), findsOneWidget);
    expect(find.byTooltip('New team'), findsNothing);
    expect(find.text('Add to a team'), findsNothing);
  });

  testWidgets('a team lists its lead first with each member\'s open chats', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        const TeamScreen(teamId: 't1'),
        permissions: const {'team:edit': true},
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('North desk'), findsOneWidget);
    expect(find.textContaining('Led by Rana Aziz.'), findsOneWidget);
    expect(find.textContaining('15 open chats.'), findsOneWidget);
    expect(find.text('Lead'), findsOneWidget);
    expect(find.text('9 open'), findsOneWidget);
    expect(find.text('Add members'), findsOneWidget);

    final rana = tester.getTopLeft(find.text('Rana Aziz')).dy;
    final omar = tester.getTopLeft(find.text('Omar Said')).dy;
    expect(rana, lessThan(omar));
  });

  testWidgets('a team that is gone says so', (tester) async {
    await tester.pumpWidget(_host(const TeamScreen(teamId: 'missing')));
    await tester.pumpAndSettle();
    expect(find.text('This team no longer exists.'), findsOneWidget);
  });
}
