import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/di/providers.dart';
import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/mode.dart';

/// The user's circles as the phone has them, in the user's order.
final myCirclesProvider = StreamProvider.autoDispose<List<CircleWithPeople>>((
  ref,
) {
  return ref.watch(myCirclesRepositoryProvider).watch();
});

/// The time named in the words of [circle]'s mode: the end of Don't Disturb, or
/// the next Catch-up release. Null when there is none to name.
DateTime? modeTime(Circle circle) {
  return switch (circle.mode) {
    Mode.available || Mode.quiet => null,
    Mode.catchUp => circle.nextChangeAt,
    // Set by hand, it ends with that setting, or not until turned off.
    Mode.dontDisturb =>
      circle.overrideMode == Mode.dontDisturb
          ? circle.overrideEndsAt
          : circle.nextChangeAt,
  };
}
