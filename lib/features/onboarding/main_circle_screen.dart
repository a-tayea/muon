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
import 'package:muon/features/onboarding/starter_circles_error_text.dart';
import 'package:muon/features/onboarding/state/starter_circles_state.dart';

/// Which of the chosen circles is the main one.
class MainCircleScreen extends ConsumerWidget {
  const MainCircleScreen({super.key});

  static const screenKey = Key('main-circle-screen');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colours = MuonColours.of(context);
    final state = ref.watch(starterCirclesNotifierProvider);
    final notifier = ref.read(starterCirclesNotifierProvider.notifier);
    final main = state.main;
    final error = state.error;

    // Back waits while the circles are being made.
    return PopScope(
      canPop: !state.busy,
      child: MuonStepPage(
        key: screenKey,
        onBack: () {
          if (!state.busy) {
            notifier.clearError();
            context.go(RoutePaths.starterCircles);
          }
        },
        actions: [
          if (error != null) ...[
            MuonErrorLine(starterCirclesErrorText(error)),
            const SizedBox(height: 12),
          ],
          if (main != null)
            MuonMainButton(
              label: Strings.makeMainCircle(starterCircleName(main)),
              onPressed: state.busy ? null : () => _finish(context, ref),
            ),
        ],
        children: [
          Text(
            Strings.mainCircleTitle,
            style: MuonTextStyles.largeQuestion(colours),
          ),
          const SizedBox(height: 10),
          Text(
            Strings.mainCircleBody,
            style: MuonTextStyles.stepBody(colours),
          ),
          const SizedBox(height: 20),
          MuonCard(
            child: Column(
              children: [
                for (final (place, circle) in state.inOrder.indexed)
                  MuonRadioRow(
                    title: starterCircleName(circle),
                    chosen: circle == main,
                    divided: place > 0,
                    onTap: state.busy ? null : () => notifier.pickMain(circle),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(8, 14, 8, 0),
            child: Text(
              Strings.mainCircleCanChange,
              style: MuonTextStyles.supporting(colours),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _finish(BuildContext context, WidgetRef ref) async {
    final done =
        await ref.read(starterCirclesNotifierProvider.notifier).finish();
    if (done && context.mounted) {
      context.go(RoutePaths.home);
    }
  }
}
