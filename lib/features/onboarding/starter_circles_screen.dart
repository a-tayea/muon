import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/card.dart';
import 'package:muon/design/choice_row.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/step_page.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/rules/allowed_message_types.dart';
import 'package:muon/domain/rules/starter_circles.dart';
import 'package:muon/features/onboarding/starter_circles_error_text.dart';
import 'package:muon/features/onboarding/state/starter_circles_state.dart';

/// The circles a new account starts with. Each is optional, but not all.
class StarterCirclesScreen extends ConsumerWidget {
  const StarterCirclesScreen({super.key});

  static const screenKey = Key('starter-circles-screen');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colours = MuonColours.of(context);
    final state = ref.watch(starterCirclesNotifierProvider);
    final notifier = ref.read(starterCirclesNotifierProvider.notifier);
    final count = state.chosen.length;
    final error = state.error;

    return MuonStepPage(
      key: screenKey,
      actions: [
        if (error != null) ...[
          MuonErrorLine(starterCirclesErrorText(error)),
          const SizedBox(height: 12),
        ],
        MuonMainButton(
          label: Strings.continueWithCircles(count),
          onPressed: count == 0 || state.busy
              ? null
              : () => _continue(context, ref),
        ),
      ],
      children: [
        // With no back icon, the question starts lower.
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
        const SizedBox(height: 20),
        MuonCard(
          child: Column(
            children: [
              for (final circle in StarterCircle.values)
                MuonCheckRow(
                  title: starterCircleName(circle),
                  detail: _canSend(circle),
                  checked: state.chosen.contains(circle),
                  divided: circle != StarterCircle.values.first,
                  onTap: state.busy ? null : () => notifier.toggle(circle),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(8, 14, 8, 0),
          child: Text(
            Strings.circlesCanChange,
            style: MuonTextStyles.supporting(colours),
          ),
        ),
      ],
    );
  }

  /// With one circle there is nothing to ask: it is the main one.
  Future<void> _continue(BuildContext context, WidgetRef ref) async {
    final notifier = ref.read(starterCirclesNotifierProvider.notifier);
    if (ref.read(starterCirclesNotifierProvider).chosen.length > 1) {
      notifier.clearError();
      context.go(RoutePaths.mainCircle);
      return;
    }
    if (await notifier.finish() && context.mounted) {
      context.go(RoutePaths.home);
    }
  }
}

/// The second line of a circle, from its R-TYPE-4 defaults.
String _canSend(StarterCircle circle) {
  final types = defaultMessageTypeFlags(circle.audience);
  if (types.allowVoice) {
    return Strings.canSendEverything;
  }
  return types.allowImage
      ? Strings.canSendImagesAndFiles
      : Strings.canSendTextOnly;
}
