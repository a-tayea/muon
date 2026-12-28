import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/features/assistant/assistant_screen.dart';
import 'package:muon/features/circles/circles_screen.dart';
import 'package:muon/features/home/home_screen.dart';
import 'package:muon/features/settings/settings_screen.dart';

const tabBarKey = Key('tab-bar');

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
      bottomNavigationBar: _TabBar(
        selectedIndex: navigationShell.currentIndex,
        onSelected: navigationShell.goBranch,
      ),
    );
  }
}

class _TabBar extends StatelessWidget {
  const _TabBar({
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _labels = [
    Strings.home,
    Strings.circles,
    Strings.assistant,
    Strings.settings,
  ];

  static const _icons = [
    Icons.home_outlined,
    Icons.people_outlined,
    Icons.auto_awesome_outlined,
    Icons.settings_outlined,
  ];

  static const _selectedIcons = [
    Icons.home,
    Icons.people,
    Icons.auto_awesome,
    Icons.settings,
  ];

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return Material(
      key: tabBarKey,
      color: colours.surface,
      child: SafeArea(
        top: false,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: colours.line)),
          ),
          child: Row(
            children: [
              for (var i = 0; i < _labels.length; i++)
                Expanded(
                  child: _TabDestination(
                    label: _labels[i],
                    icon: selectedIndex == i ? _selectedIcons[i] : _icons[i],
                    selected: selectedIndex == i,
                    onTap: () => onSelected(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabDestination extends StatelessWidget {
  const _TabDestination({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final colour = selected ? colours.text : colours.textDim;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        child: ExcludeSemantics(
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: selected ? colours.accent : colours.textDim),
                  const SizedBox(height: 3),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: MuonTextStyles.small(colours).copyWith(
                      color: colour,
                      fontWeight: selected
                          ? MuonTextStyles.medium
                          : MuonTextStyles.regular,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
