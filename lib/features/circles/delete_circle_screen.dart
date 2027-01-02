import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/card.dart';
import 'package:muon/design/choice_row.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/mode_label.dart';
import 'package:muon/design/step_page.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/entities/circle.dart';
import 'package:muon/features/circles/circle_mode_times.dart';
import 'package:muon/features/circles/state/circles_state.dart';
import 'package:muon/features/circles/state/delete_circle_state.dart';

/// Confirms deleting a circle, and asks where its people and groups go.
class DeleteCircleScreen extends ConsumerWidget {
  const DeleteCircleScreen({required this.circleId, super.key});

  final String circleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colours = MuonColours.of(context);
    final state = ref.watch(deleteCircleNotifierProvider(circleId));
    final entry = ref.watch(circleProvider(circleId));
    final groups = ref.watch(circleGroupsProvider(circleId)).value;
    final circles = ref.watch(myCirclesProvider).value ?? const [];
    void back() => context.go(RoutePaths.circle(circleId));

    // Still reading, or just deleted.
    if (entry == null || groups == null) {
      return MuonStepPage(onBack: back, actions: const [], children: const []);
    }
    final (:circle, :people) = entry;
    final others = [
      for (final other in circles)
        if (other.circle.id != circleId) other.circle,
    ];
    final holds = people > 0 || groups.isNotEmpty;
    // The main circle unless the user picked another that is still there.
    final target =
        others.where((other) => other.id == state.target).firstOrNull ??
        others.where((other) => other.isMain).firstOrNull;
    final error = state.error;

    final title = Semantics(
      header: true,
      child: Text(
        Strings.deleteCircleQuestion(circle.name),
        style: MuonTextStyles.largeQuestion(colours),
      ),
    );
    final keep = MuonPlainButton(
      label: Strings.keepNamed(circle.name),
      onPressed: state.busy ? null : back,
    );

    if (circle.isMain || target == null) {
      return MuonStepPage(
        onBack: back,
        actions: [keep],
        children: [
          title,
          const SizedBox(height: 10),
          Text(
            Strings.mainCircleStays(circle.name),
            style: MuonTextStyles.stepBody(colours),
          ),
        ],
      );
    }

    Future<void> delete() async {
      final notifier = ref.read(
        deleteCircleNotifierProvider(circleId).notifier,
      );
      final gone = await notifier.delete(moveTo: holds ? target.id : null);
      if (gone && context.mounted) {
        context.go(RoutePaths.circles);
      }
    }

    String words(Circle other) {
      final times = circleModeTimes(context, other);
      return modeWords(other.mode, until: times.until, nextAt: times.nextAt);
    }

    return MuonStepPage(
      onBack: back,
      actions: [
        if (error != null) ...[
          MuonErrorLine(switch (error) {
            DeleteCircleError.offline => Strings.noConnection,
            DeleteCircleError.tooManyTries => Strings.tooManyTries,
            DeleteCircleError.notDeleted => Strings.circleNotDeleted,
          }),
          const SizedBox(height: 12),
        ],
        MuonMainButton(
          label: holds
              ? Strings.moveAndDelete(target.name)
              : Strings.deleteNamed(circle.name),
          onPressed: state.busy ? null : delete,
        ),
        keep,
      ],
      children: [
        title,
        const SizedBox(height: 10),
        if (holds) ...[
          Text(
            Strings.chooseWhereTheyGo(people, groups.length),
            style: MuonTextStyles.stepBody(colours),
          ),
          const SizedBox(height: 20),
          MuonCard(
            child: Column(
              children: [
                for (final (place, other) in others.indexed)
                  MuonRadioRow(
                    title: other.name,
                    detail: words(other),
                    chosen: other.id == target.id,
                    divided: place > 0,
                    onTap: state.busy
                        ? null
                        : () => ref
                              .read(
                                deleteCircleNotifierProvider(circleId).notifier,
                              )
                              .pick(other.id),
                  ),
              ],
            ),
          ),
        ],
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 14, 8, 0),
          child: Text(
            Strings.whatIsDeleted(circle.name),
            style: MuonTextStyles.supporting(colours),
          ),
        ),
      ],
    );
  }
}
