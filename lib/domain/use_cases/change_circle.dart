import 'dart:async';

import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/interfaces/my_circles_repository.dart';
import 'package:muon/domain/use_cases/sync_circles.dart';

/// Saves a change to a circle on the phone, so that it shows at once and
/// offline, and then sends it.
class ChangeCircle {
  const ChangeCircle({required this.myCircles, required this.sync});

  final MyCirclesRepository myCircles;
  final SyncCircles sync;

  /// Returns once the phone has saved it. With [send] false, [send] is left to
  /// the caller, for text that is still being typed.
  Future<void> call(
    String circleId,
    Circle Function(Circle circle) change, {
    bool send = true,
  }) async {
    await myCircles.edit(circleId, change);
    if (send) {
      this.send();
    }
  }

  /// Not waited for, and a failure is not reported: being offline is normal,
  /// and the next run sends what this one could not.
  void send() {
    unawaited(sync().catchError((Object _) {}));
  }
}
