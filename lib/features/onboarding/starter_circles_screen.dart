import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/step_page.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/di/route_paths.dart';

/// Temporary stand-in until M2-07 builds the starter circles.
class StarterCirclesScreen extends ConsumerWidget {
  const StarterCirclesScreen({super.key});

  static const screenKey = Key('starter-circles-screen');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colours = MuonColours.of(context);
    return MuonStepPage(
      key: screenKey,
      actions: [
        MuonPlainButton(
          label: Strings.signOut,
          onPressed: () => _signOut(context, ref),
        ),
      ],
      children: [
        const SizedBox(height: 40),
        Text(
          Strings.starterCirclesTitle,
          style: MuonTextStyles.largeQuestion(colours),
        ),
        const SizedBox(height: 10),
        Text(
          Strings.starterCirclesBody,
          style: MuonTextStyles.stepBody(colours),
        ),
      ],
    );
  }

  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(signInGatewayProvider).signOut();
    } catch (_) {
      return;
    }
    if (context.mounted) {
      context.go(RoutePaths.welcome);
    }
  }
}
