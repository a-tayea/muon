import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/tab_bar.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/features/assistant/assistant_screen.dart';
import 'package:muon/features/circles/circles_screen.dart';
import 'package:muon/features/home/home_screen.dart';
import 'package:muon/features/settings/settings_screen.dart';

export 'package:muon/design/tab_bar.dart' show tabBarKey;

GoRouter createMuonRouter() {
  return GoRouter(
    initialLocation: RoutePaths.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _TabShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.circles,
                builder: (context, state) => const CirclesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.assistant,
                builder: (context, state) => const AssistantScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.settings,
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

class _TabShell extends StatelessWidget {
  const _TabShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: MuonTabBar(
        selectedIndex: navigationShell.currentIndex,
        onSelected: navigationShell.goBranch,
      ),
    );
  }
}
