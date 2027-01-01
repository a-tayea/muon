import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/tab_bar.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/interfaces/sign_in_gateway.dart';
import 'package:muon/features/assistant/assistant_screen.dart';
import 'package:muon/features/circles/circles_screen.dart';
import 'package:muon/features/home/home_screen.dart';
import 'package:muon/features/onboarding/email_code_screen.dart';
import 'package:muon/features/onboarding/email_screen.dart';
import 'package:muon/features/onboarding/onboarding_next_screen.dart';
import 'package:muon/features/onboarding/welcome_screen.dart';
import 'package:muon/features/settings/settings_screen.dart';

export 'package:muon/design/tab_bar.dart' show tabBarKey;

class MuonRouter {
  MuonRouter({required SignInGateway signInGateway})
      : _refresh = _GatewayRefresh(signInGateway) {
    router = GoRouter(
      initialLocation: RoutePaths.welcome,
      refreshListenable: _refresh,
      redirect: (context, state) {
        final signedIn = signInGateway.isSignedIn;
        final location = state.matchedLocation;
        final signingIn = location == RoutePaths.welcome ||
            location.startsWith('${RoutePaths.welcome}/');
        if (!signedIn && !signingIn) {
          return RoutePaths.welcome;
        }
        if (signedIn && signingIn) {
          return RoutePaths.onboardingNext;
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
          path: RoutePaths.onboardingNext,
          builder: (context, state) => const OnboardingNextScreen(),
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

  final _GatewayRefresh _refresh;
  late final GoRouter router;

  void dispose() {
    router.dispose();
    _refresh.dispose();
  }
}

GoRouter createMuonRouter({required SignInGateway signInGateway}) {
  return MuonRouter(signInGateway: signInGateway).router;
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
