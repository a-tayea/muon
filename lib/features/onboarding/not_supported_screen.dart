import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/step_page.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/di/providers.dart';

/// Shown when the account is on another phone, until milestone 5 can move it.
class NotSupportedScreen extends ConsumerWidget {
  const NotSupportedScreen({super.key});

  static const screenKey = Key('not-supported-screen');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colours = MuonColours.of(context);
    return MuonStepPage(
      key: screenKey,
      actions: [
        MuonPlainButton(
          label: Strings.signOut,
          onPressed: () => _signOut(ref),
        ),
      ],
      children: [
        // With no back icon, the title starts lower.
        const SizedBox(height: 40),
        Text(
          Strings.notSupportedTitle,
          style: MuonTextStyles.largeQuestion(colours),
        ),
        const SizedBox(height: 10),
        Text(Strings.notSupportedBody, style: MuonTextStyles.stepBody(colours)),
      ],
    );
  }

  /// The router leaves for Welcome once signed out.
  Future<void> _signOut(WidgetRef ref) async {
    try {
      await ref.read(signInGatewayProvider).signOut();
    } catch (_) {
      // Never log the error. The screen stays, to try again.
    }
  }
}
