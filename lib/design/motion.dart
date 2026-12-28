import 'package:flutter/widgets.dart';

/// Motion from design.md: fades and slides of at most 200 ms, in reply to a tap.
abstract final class MuonMotion {
  static const max = Duration(milliseconds: 200);

  /// Returns [Duration.zero] when the phone asks to remove animations.
  static Duration of(
    BuildContext context, [
    Duration duration = max,
  ]) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return Duration.zero;
    }
    if (duration > max) {
      return max;
    }
    return duration;
  }
}
