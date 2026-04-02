import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'models/category.dart';
import 'models/game_type.dart';
import 'models/match.dart';
import 'models/rps_mode.dart';
import 'screens/home_screen.dart';
import 'screens/invite_code_screen.dart';
import 'screens/recent_matches_screen.dart';
import 'screens/result_screen.dart';
import 'screens/room_lobby_screen.dart';
import 'screens/solo/solo_mode_screen.dart';
import 'screens/solo/solo_2048_screen.dart';
import 'screens/solo/solo_play_screen.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();
final homeTabNavigatorKey = GlobalKey<NavigatorState>();
final recentTabNavigatorKey = GlobalKey<NavigatorState>();
final profileTabNavigatorKey = GlobalKey<NavigatorState>();

GoRouter createRouter() {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/home',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _ShellScaffold(shell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: homeTabNavigatorKey,
            routes: [
              GoRoute(
                path: '/home',
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: HomeScreen(),
                ),
                routes: [
                  GoRoute(
                    path: 'invite',
                    builder: (context, state) {
                      final extra = state.extra as _InviteExtra;
                      return InviteCodeScreen(
                        category: extra.category,
                        gameType: extra.gameType,
                        rpsMode: extra.rpsMode,
                      );
                    },
                  ),
                  GoRoute(
                    path: 'solo',
                    builder: (context, state) => const SoloModeScreen(),
                    routes: [
                      GoRoute(
                        path: '2048',
                        builder: (context, state) => const Solo2048Screen(),
                      ),
                      GoRoute(
                        path: 'play',
                        builder: (context, state) {
                          final id = state.extra as GameTypeId;
                          return SoloPlayScreen(gameTypeId: id);
                        },
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'lobby',
                    builder: (context, state) {
                      final match = state.extra as Match;
                      return RoomLobbyScreen(match: match);
                    },
                  ),
                  GoRoute(
                    path: 'result',
                    builder: (context, state) {
                      final match = state.extra as Match;
                      return ResultScreen(match: match);
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: recentTabNavigatorKey,
            routes: [
              GoRoute(
                path: '/recent',
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: RecentMatchesScreen(),
                ),
                routes: [
                  GoRoute(
                    path: 'lobby',
                    builder: (context, state) {
                      final match = state.extra as Match;
                      return RoomLobbyScreen(match: match);
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: profileTabNavigatorKey,
            routes: [
              GoRoute(
                path: '/profile',
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: _ProfilePlaceholderScreen(),
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

class _InviteExtra {
  final Category category;
  final GameType gameType;
  final RpsMode? rpsMode;

  const _InviteExtra({
    required this.category,
    required this.gameType,
    this.rpsMode,
  });
}

void goToInvite(
  BuildContext context, {
  required Category category,
  required GameType gameType,
  RpsMode? rpsMode,
}) {
  context.push(
    '/home/invite',
    extra: _InviteExtra(category: category, gameType: gameType, rpsMode: rpsMode),
  );
}

class _ShellScaffold extends StatelessWidget {
  final StatefulNavigationShell shell;

  const _ShellScaffold({required this.shell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) => shell.goBranch(
          i,
          initialLocation: i == shell.currentIndex,
        ),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: '홈'),
          NavigationDestination(icon: Icon(Icons.history_rounded), label: '최근'),
          NavigationDestination(icon: Icon(Icons.person_rounded), label: '내 정보'),
        ],
      ),
    );
  }
}

class _ProfilePlaceholderScreen extends StatelessWidget {
  const _ProfilePlaceholderScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('내 정보')),
      body: SafeArea(
        child: Center(
          child: Text(
            '추후 구현 예정',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
        ),
      ),
    );
  }
}

