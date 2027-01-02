import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/tab_bar.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/interfaces/sign_in_gateway.dart';
import 'package:muon/domain/use_cases/read_onboarding_step.dart';
import 'package:muon/features/assistant/assistant_screen.dart';
import 'package:muon/features/circles/circle_people_screen.dart';
import 'package:muon/features/circles/circle_profile_screen.dart';
import 'package:muon/features/circles/circle_screen.dart';
import 'package:muon/features/circles/circles_screen.dart';
import 'package:muon/features/circles/delete_circle_screen.dart';
import 'package:muon/features/circles/edit_circle_screen.dart';
import 'package:muon/features/home/home_screen.dart';
import 'package:muon/features/onboarding/email_code_screen.dart';
import 'package:muon/features/onboarding/email_screen.dart';
import 'package:muon/features/onboarding/main_circle_screen.dart';
import 'package:muon/features/onboarding/not_supported_screen.dart';
import 'package:muon/features/onboarding/starter_circles_screen.dart';
import 'package:muon/features/onboarding/username_screen.dart';
import 'package:muon/features/onboarding/welcome_screen.dart';
import 'package:muon/features/settings/appearance_screen.dart';
import 'package:muon/features/settings/edit_profile_screen.dart';
import 'package:muon/features/settings/profile_screen.dart';
import 'package:muon/features/settings/settings_screen.dart';

export 'package:muon/design/tab_bar.dart' show tabBarKey;

class MuonRouter {
  /// [readOnboardingStep] is only called while someone is signed in.
  MuonRouter({
    required SignInGateway signInGateway,
    required Future<OnboardingStep> Function() readOnboardingStep,
  }) : _refresh = _GatewayRefresh(signInGateway) {
    // Screens without the tab bar open over the tabs.
    final root = GlobalKey<NavigatorState>();
    GoRoute overTabs(
      String path,
      Widget Function(String circleId) screen, [
      List<RouteBase> routes = const [],
    ]) {
      return GoRoute(
        path: path,
        parentNavigatorKey: root,
        builder: (context, state) => screen(state.pathParameters['circleId']!),
        routes: routes,
      );
    }

    router = GoRouter(
      navigatorKey: root,
      initialLocation: RoutePaths.welcome,
      refreshListenable: _refresh,
      redirect: (context, state) {
        final signedIn = signInGateway.isSignedIn;
        final location = state.matchedLocation;
        final signingIn = location == RoutePaths.welcome ||
            location.startsWith('${RoutePaths.welcome}/');
        final onboarding = location == RoutePaths.username ||
            location == RoutePaths.starterCircles ||
            location == RoutePaths.mainCircle;
        if (!signedIn) {
          return signingIn ? null : RoutePaths.welcome;
        }
        if (signingIn || onboarding) {
          return _onboardingRedirect(location, readOnboardingStep);
        }
        return null;
      },
      routes: [
        GoRoute(
          path: RoutePaths.welcome,
          builder: (context, state) => const WelcomeScreen(),
          routes: [
            GoRoute(
              path: 'email',
              builder: (context, state) => const EmailScreen(),
              routes: [
                GoRoute(
                  path: 'code',
                  builder: (context, state) => const EmailCodeScreen(),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: RoutePaths.username,
          builder: (context, state) => const UsernameScreen(),
        ),
        GoRoute(
          path: RoutePaths.notSupported,
          builder: (context, state) => const NotSupportedScreen(),
        ),
        GoRoute(
          path: RoutePaths.starterCircles,
          builder: (context, state) => const StarterCirclesScreen(),
          routes: [
            GoRoute(
              path: 'main',
              builder: (context, state) => const MainCircleScreen(),
            ),
          ],
        ),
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
                  routes: [
                    // Before ':circleId', which would take it for one.
                    GoRoute(
                      path: 'new',
                      parentNavigatorKey: root,
                      builder: (context, state) => const EditCircleScreen(),
                    ),
                    overTabs(
                      ':circleId',
                      (id) => CircleScreen(circleId: id),
                      [
                        overTabs(
                          'name',
                          (id) => EditCircleScreen(circleId: id),
                        ),
                        overTabs(
                          'profile',
                          (id) => CircleProfileScreen(circleId: id),
                        ),
                        overTabs(
                          'people',
                          (id) => CirclePeopleScreen(circleId: id),
                        ),
                        overTabs(
                          'delete',
                          (id) => DeleteCircleScreen(circleId: id),
                        ),
                      ],
                    ),
                  ],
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
                  routes: [
                    GoRoute(
                      path: 'profile',
                      parentNavigatorKey: root,
                      builder: (context, state) => const ProfileScreen(),
                      routes: [
                        for (final field in ProfileField.values)
                          GoRoute(
                            path: field.name,
                            parentNavigatorKey: root,
                            builder: (context, state) =>
                                EditProfileScreen(field: field),
                          ),
                      ],
                    ),
                    GoRoute(
                      path: 'appearance',
                      parentNavigatorKey: root,
                      builder: (context, state) => const AppearanceScreen(),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  final _GatewayRefresh _refresh;
  late final GoRouter router;

  void dispose() {
    router.dispose();
    _refresh.dispose();
  }
}

/// The path of the step the signed-in user is at, or null when [location] is
/// already it or part of it. Home once setting up is done.
Future<String?> _onboardingRedirect(
  String location,
  Future<OnboardingStep> Function() readStep,
) async {
  OnboardingStep step;
  try {
    step = await readStep();
  } catch (_) {
    // Never log the error. The username screen's Continue reports it, and
    // finishes at once when the account turns out to be here.
    step = OnboardingStep.username;
  }
  final target = switch (step) {
    OnboardingStep.username => RoutePaths.username,
    OnboardingStep.circles => RoutePaths.starterCircles,
    OnboardingStep.done => RoutePaths.home,
    OnboardingStep.unsupported => RoutePaths.notSupported,
  };
  final there = location == target || location.startsWith('$target/');
  return there ? null : target;
}

class _GatewayRefresh extends ChangeNotifier {
  _GatewayRefresh(SignInGateway gateway) {
    _subscription = gateway.signedInChanges.listen((_) {
      notifyListeners();
    });
  }

  late final StreamSubscription<bool> _subscription;

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }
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
