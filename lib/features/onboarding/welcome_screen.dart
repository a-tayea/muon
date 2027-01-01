import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/sign_in_choice.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/design/welcome_picture.dart';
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

    final words = Padding(
      padding: const EdgeInsets.symmetric(horizontal: MuonSpacing.stepEdge),
      child: Column(
        children: [
          Text(
            Strings.appName,
            textAlign: TextAlign.center,
            style: MuonTextStyles.appName(colours),
          ),
          const SizedBox(height: 8),
          Text(
            Strings.welcomeTagline,
            textAlign: TextAlign.center,
            style: MuonTextStyles.tagline(colours),
          ),
        ],
      ),
    );

    final buttons = Padding(
      padding: const EdgeInsets.fromLTRB(
        MuonSpacing.stepEdge,
        30,
        MuonSpacing.stepEdge,
        MuonSpacing.stepEdgeTop,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (state.failed) ...[
            const MuonErrorLine(key: errorKey, Strings.signInFailed),
            const SizedBox(height: 16),
          ],
          MuonSignInChoice(
            kind: MuonSignInKind.google,
            label: Strings.continueWithGoogle,
            onPressed:
                state.busy ? null : () => _continueWithGoogle(context, ref),
          ),
          const SizedBox(height: 10),
          MuonSignInChoice(
            kind: MuonSignInKind.email,
            label: Strings.continueWithEmail,
            onPressed:
                state.busy ? null : () => _continueWithEmail(context, ref),
          ),
        ],
      ),
    );

    return Scaffold(
      key: screenKey,
      body: SafeArea(
        // The rings shrink first, then the words scroll. The buttons stay.
        child: LayoutBuilder(
          builder: (context, constraints) {
            final limit = BoxConstraints(maxHeight: constraints.maxHeight);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, above) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Expanded(child: MuonWelcomePicture()),
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxHeight: above.maxHeight,
                            ),
                            child: SingleChildScrollView(child: words),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                ConstrainedBox(
                  constraints: limit,
                  child: SingleChildScrollView(child: buttons),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _continueWithGoogle(BuildContext context, WidgetRef ref) async {
    final result =
        await ref.read(welcomeNotifierProvider.notifier).continueWithGoogle();
    if (!context.mounted) {
      return;
    }
    if (result == SignInResult.success) {
      context.go(RoutePaths.username);
    }
  }

  void _continueWithEmail(BuildContext context, WidgetRef ref) {
    ref.read(emailSignInNotifierProvider.notifier).clearErrors();
    context.go(RoutePaths.email);
  }
}
