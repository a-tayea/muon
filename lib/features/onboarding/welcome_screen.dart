import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/step_page.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/interfaces/sign_in_gateway.dart';
import 'package:muon/features/onboarding/state/email_sign_in_state.dart';
import 'package:muon/features/onboarding/state/welcome_state.dart';

class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  static const screenKey = Key('welcome-screen');
  static const errorKey = Key('welcome-error');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colours = MuonColours.of(context);
    final state = ref.watch(welcomeNotifierProvider);

    return MuonStepPage(
      key: screenKey,
      actions: [
        if (state.failed) ...[
          Text(
            Strings.signInFailed,
            key: errorKey,
            textAlign: TextAlign.center,
            style: MuonTextStyles.message(colours),
          ),
          const SizedBox(height: 16),
        ],
        MuonMainButton(
          label: Strings.continueWithGoogle,
          onPressed:
              state.busy ? null : () => _continueWithGoogle(context, ref),
        ),
        MuonPlainButton(
          label: Strings.continueWithEmail,
          onPressed: state.busy ? null : () => _continueWithEmail(context, ref),
        ),
      ],
      children: [
        Text(
          Strings.welcomeTitle,
          style: MuonTextStyles.largeQuestion(colours),
        ),
        const SizedBox(height: 10),
        Text(
          Strings.welcomeBody,
          style: MuonTextStyles.message(colours).copyWith(
            color: colours.textDim,
            fontSize: 15,
          ),
        ),
      ],
    );
  }

  Future<void> _continueWithGoogle(BuildContext context, WidgetRef ref) async {
    final result =
        await ref.read(welcomeNotifierProvider.notifier).continueWithGoogle();
    if (!context.mounted) {
      return;
    }
    if (result == SignInResult.success) {
      context.go(RoutePaths.onboardingNext);
    }
  }

  void _continueWithEmail(BuildContext context, WidgetRef ref) {
    ref.read(emailSignInNotifierProvider.notifier).clearErrors();
    context.go(RoutePaths.email);
  }
}
