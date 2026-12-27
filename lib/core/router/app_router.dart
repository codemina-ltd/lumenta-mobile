import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/auth_controller.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/splash_screen.dart';
import '../../features/auth/tenant_picker_screen.dart';
import '../../features/chats/chat_detail_screen.dart';
import '../../features/chats/chats_screen.dart';
import '../../features/clients/client_detail/client_detail_screen.dart';
import '../../features/clients/clients_screen.dart';
import '../../features/notifications/notifications_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/reminders/reminders_screen.dart';
import '../../features/search/search_screen.dart';
import '../../features/shell/home_shell.dart';
import '../../features/teams/team_screen.dart';
import '../../features/teams/teams_screen.dart';
import '../../features/today/today_screen.dart';
import '../../features/you/you_screen.dart';

final _rootKey = GlobalKey<NavigatorState>();
final _shellKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  // Rebuild routing decisions when auth status changes.
  final refresh = _AuthRefresh(ref);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    navigatorKey: _rootKey,
    initialLocation: '/splash',
    refreshListenable: refresh,
    redirect: (context, state) {
      final status = ref.read(authControllerProvider).status;
      final loc = state.matchedLocation;

      switch (status) {
        case AuthStatus.bootstrapping:
          return loc == '/splash' ? null : '/splash';
        case AuthStatus.unauthenticated:
          return loc == '/login' ? null : '/login';
        case AuthStatus.needsTenant:
          return loc == '/select-tenant' ? null : '/select-tenant';
        case AuthStatus.authenticated:
          if (loc == '/splash' || loc == '/login' || loc == '/select-tenant') {
            return '/today';
          }
          return null;
      }
    },
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(
        path: '/select-tenant',
        builder: (_, _) => const TenantPickerScreen(),
      ),
      // Root-level (outside the tab shell) like chat detail, so it stacks on
      // top of whichever tab it was opened from.
      GoRoute(
        path: '/profile',
        parentNavigatorKey: _rootKey,
        builder: (_, _) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/chats/:clientId',
        parentNavigatorKey: _rootKey,
        builder: (_, state) => ChatDetailScreen(
          clientId: state.pathParameters['clientId']!,
          highlightMessageId: state.uri.queryParameters['messageId'],
        ),
      ),
      // Full contact profile, opened from the chat header. Root-level so it
      // stacks over the chat and `pop` returns there.
      GoRoute(
        path: '/clients/:clientId',
        parentNavigatorKey: _rootKey,
        builder: (_, state) => ClientDetailScreen(
          clientId: state.pathParameters['clientId']!,
          highlightNoteId: state.uri.queryParameters['noteId'],
        ),
      ),
      GoRoute(
        path: '/search',
        parentNavigatorKey: _rootKey,
        builder: (_, _) => const SearchScreen(),
      ),
      GoRoute(
        path: '/notifications',
        parentNavigatorKey: _rootKey,
        builder: (_, _) => const NotificationsPage(),
      ),
      // Tab order must match [HomeTab].
      StatefulShellRoute.indexedStack(
        builder: (_, _, navigationShell) =>
            HomeShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            navigatorKey: _shellKey,
            routes: [
              GoRoute(path: '/today', builder: (_, _) => const TodayScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/chats', builder: (_, _) => const ChatsScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/clients',
                builder: (_, _) => const ClientsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/reminders',
                builder: (_, _) => const RemindersScreen(),
              ),
            ],
          ),
          // Teams live inside the More branch, so the tab bar stays under
          // them as the canvas draws it. They bring their own page bar.
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/more',
                builder: (_, _) => const YouScreen(),
                routes: [
                  GoRoute(
                    path: 'teams',
                    builder: (_, _) => const TeamsScreen(),
                    routes: [
                      GoRoute(
                        path: ':teamId',
                        builder: (_, state) =>
                            TeamScreen(teamId: state.pathParameters['teamId']!),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

/// Bridges Riverpod auth-state changes to go_router's [refreshListenable].
class _AuthRefresh extends ChangeNotifier {
  _AuthRefresh(Ref ref) {
    _sub = ref.listen<AuthState>(
      authControllerProvider,
      (_, _) => notifyListeners(),
    );
  }

  late final ProviderSubscription<AuthState> _sub;

  @override
  void dispose() {
    _sub.close();
    super.dispose();
  }
}
