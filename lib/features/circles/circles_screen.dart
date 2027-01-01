import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/card.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/mode_label.dart';
import 'package:muon/design/screen_header.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/domain/entities/mode.dart';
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

    String? timeOf(DateTime? time) {
      if (time == null) {
        return null;
      }
      return MaterialLocalizations.of(context).formatTimeOfDay(
        TimeOfDay.fromDateTime(time.toLocal()),
        alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
      );
    }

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
                          ModeRow(
                            key: ValueKey(circle.id),
                            title: circle.name,
                            mode: circle.mode,
                            colour: colours.circleColour(circle.colour),
                            people: people,
                            until: circle.mode == Mode.dontDisturb
                                ? timeOf(modeTime(circle))
                                : null,
                            nextAt: circle.mode == Mode.catchUp
                                ? timeOf(modeTime(circle))
                                : null,
                            divided: place > 0,
                          ),
                      ],
                    ),
                  ),
                const SizedBox(height: 14),
                // The New circle screen is not built yet.
                const MuonOutlinedButton(label: Strings.newCircle),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
