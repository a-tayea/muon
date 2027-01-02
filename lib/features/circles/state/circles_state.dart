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

/// One circle with its number of people. Null while the phone is reading, and
/// once it is deleted.
final circleProvider = Provider.autoDispose.family<CircleWithPeople?, String>((
  ref,
  circleId,
) {
  final circles = ref.watch(myCirclesProvider).value ?? const [];
  return circles.where((entry) => entry.circle.id == circleId).firstOrNull;
});

final circlePeopleProvider = StreamProvider.autoDispose
    .family<List<CirclePerson>, String>((ref, circleId) {
      return ref.watch(myCirclesRepositoryProvider).watchPeople(circleId);
    });

final circleGroupsProvider = StreamProvider.autoDispose
    .family<List<CircleGroup>, String>((ref, circleId) {
      return ref.watch(myCirclesRepositoryProvider).watchGroups(circleId);
    });

/// The user's display name, for the picture on a circle's profile.
final myDisplayNameProvider = FutureProvider.autoDispose<String?>((ref) async {
  final account = await ref.watch(myAccountRepositoryProvider).read();
  return account?.displayName;
});

/// Saves a change made on a circle's screens.
///
/// A failure is not shown or logged: the switch stays where it was, and an
/// error could name the circle.
Future<void> changeCircle(
  WidgetRef ref,
  String circleId,
  Circle Function(Circle circle) change,
) async {
  try {
    await ref.read(changeCircleProvider).call(circleId, change);
  } catch (_) {}
}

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
