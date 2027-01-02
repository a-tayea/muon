import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/card.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/mode_label.dart';
import 'package:muon/design/screen_header.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/features/circles/circle_mode_times.dart';
import 'package:muon/features/circles/state/circles_state.dart';

/// The user's circles, from the phone, each with its mode and its people.
class CirclesScreen extends ConsumerWidget {
  const CirclesScreen({super.key});

  static const screenKey = Key('circles-screen');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colours = MuonColours.of(context);
    // Empty only while the phone is still reading them.
    final circles = ref.watch(myCirclesProvider).value ?? const [];

    return KeyedSubtree(
      key: screenKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const MuonScreenHeader(title: Strings.circles),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                MuonSpacing.cardEdge,
                0,
                MuonSpacing.cardEdge,
                24,
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
                  child: Text(
                    Strings.circlesIntro,
                    style: MuonTextStyles.supporting(colours),
                  ),
                ),
                if (circles.isNotEmpty)
                  MuonCard(
                    child: Column(
                      children: [
                        for (final (place, (:circle, :people))
                            in circles.indexed)
                          () {
                            final times = circleModeTimes(context, circle);
                            return ModeRow(
                              key: ValueKey(circle.id),
                              title: circle.name,
                              mode: circle.mode,
                              colour: colours.circleColour(circle.colour),
                              people: people,
                              until: times.until,
                              nextAt: times.nextAt,
                              divided: place > 0,
                              onTap: () =>
                                  context.go(RoutePaths.circle(circle.id)),
                            );
                          }(),
                      ],
                    ),
                  ),
                const SizedBox(height: 14),
                MuonOutlinedButton(
                  label: Strings.newCircle,
                  onPressed: () => context.go(RoutePaths.newCircle),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
