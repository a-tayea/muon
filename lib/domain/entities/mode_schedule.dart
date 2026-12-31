import 'package:meta/meta.dart';

import 'package:muon/domain/entities/local_time.dart';
import 'package:muon/domain/entities/mode.dart';
import 'package:muon/domain/entities/weekdays.dart';

/// A repeating mode window. End earlier than start means it crosses midnight.
@immutable
class ModeSchedule {
  const ModeSchedule({
    required this.id,
    required this.circleId,
    required this.mode,
    required this.days,
    required this.startsAt,
    required this.endsAt,
    required this.enabled,
  });

  final String id;
  final String circleId;
  final ScheduleMode mode;
  final Weekdays days;
  final LocalTime startsAt;
  final LocalTime endsAt;
  final bool enabled;

  @override
  bool operator ==(Object other) {
    return other is ModeSchedule &&
        other.id == id &&
        other.circleId == circleId &&
        other.mode == mode &&
        other.days == days &&
        other.startsAt == startsAt &&
        other.endsAt == endsAt &&
        other.enabled == enabled;
  }

  @override
  int get hashCode => Object.hash(
        id,
        circleId,
        mode,
        days,
        startsAt,
        endsAt,
        enabled,
      );
}
