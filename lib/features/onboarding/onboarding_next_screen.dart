import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/di/route_paths.dart';

/// Temporary stand-in until M2-05 builds the username screen.
class OnboardingNextScreen extends ConsumerWidget {
  const OnboardingNextScreen({super.key});

  static const screenKey = Key('onboarding-next-screen');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colours = MuonColours.of(context);
    return Scaffold(
      key: screenKey,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                Strings.onboardingNextTitle,
                style: MuonTextStyles.largeQuestion(colours),
              ),
              const SizedBox(height: 10),
              Text(
                Strings.onboardingNextBody,
                style: MuonTextStyles.message(colours).copyWith(
                  color: colours.textDim,
                  fontSize: 15,
                ),
              ),
              const Spacer(),
              MuonPlainButton(
                label: Strings.signOut,
                onPressed: () => _signOut(context, ref),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(signInGatewayProvider).signOut();
    } catch (_) {
      return;
    }
    if (!context.mounted) {
      return;
    }
    context.go(RoutePaths.welcome);
  }
}
