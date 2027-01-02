import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/card.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/icons.dart';
import 'package:muon/design/mode_label.dart';
import 'package:muon/design/motion.dart';
import 'package:muon/design/setting_row.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/top_bar.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/features/circles/circle_mode_times.dart';
import 'package:muon/features/circles/state/circles_state.dart';

/// One circle: its mode, what its people can send, and what they can see.
class CircleScreen extends ConsumerWidget {
  const CircleScreen({required this.circleId, super.key});

  final String circleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colours = MuonColours.of(context);
    final entry = ref.watch(circleProvider(circleId));
    void back() => context.go(RoutePaths.circles);
    if (entry == null) {
      return Scaffold(
        body: Align(
          alignment: Alignment.topCenter,
          child: MuonTopBar(onBack: back),
        ),
      );
    }
    final (:circle, :people) = entry;
    final times = circleModeTimes(context, circle);
    final motion = MuonMotion.of(context);

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuonTopBar(
            onBack: back,
            trailing: PopupMenuButton<void>(
              tooltip: Strings.moreOptions,
              icon: MuonMoreIcon(colour: colours.textDim),
              popUpAnimationStyle: AnimationStyle(
                duration: motion,
                reverseDuration: motion,
              ),
              itemBuilder: (_) => [
                PopupMenuItem<void>(
                  onTap: () => context.go(RoutePaths.circleName(circleId)),
                  child: const Text(Strings.nameAndColour),
                ),
                PopupMenuItem<void>(
                  onTap: () => context.go(RoutePaths.deleteCircle(circleId)),
                  child: const Text(Strings.deleteCircle),
                ),
              ],
            ),
            child: ModeTitle(
              title: circle.name,
              mode: circle.mode,
              colour: colours.circleColour(circle.colour),
              until: times.until,
              nextAt: times.nextAt,
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                MuonSpacing.cardEdge,
                0,
                MuonSpacing.cardEdge,
                24 + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                const MuonSectionLabel(Strings.rightNow, top: 8),
                ModePicker(selected: circle.mode),
                const MuonSectionLabel(Strings.theyCanSend),
                MuonCard(
                  child: Column(
                    children: [
                      MuonSwitchRow(
                        title: Strings.images,
                        value: circle.allowImage,
                        onChanged: (on) => changeCircle(
                          ref,
                          circleId,
                          (c) => c.copyWith(allowImage: on),
                        ),
                      ),
                      MuonSwitchRow(
                        title: Strings.files,
                        value: circle.allowFile,
                        divided: true,
                        onChanged: (on) => changeCircle(
                          ref,
                          circleId,
                          (c) => c.copyWith(allowFile: on),
                        ),
                      ),
                      MuonSwitchRow(
                        title: Strings.voiceNotes,
                        value: circle.allowVoice,
                        divided: true,
                        onChanged: (on) => changeCircle(
                          ref,
                          circleId,
                          (c) => c.copyWith(allowVoice: on),
                        ),
                      ),
                    ],
                  ),
                ),
                const MuonSectionLabel(Strings.theyCanSee),
                MuonCard(
                  child: Column(
                    children: [
                      MuonValueRow(
                        title: Strings.yourProfile(circle.name),
                        value: Strings.photoAndBio,
                        onTap: () =>
                            context.go(RoutePaths.circleProfile(circleId)),
                      ),
                      MuonValueRow(
                        title: Strings.people,
                        value: '$people',
                        divided: true,
                        onTap: () =>
                            context.go(RoutePaths.circlePeople(circleId)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
