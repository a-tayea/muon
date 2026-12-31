import 'package:meta/meta.dart';

import 'package:muon/domain/entities/local_time.dart';
import 'package:muon/domain/entities/weekdays.dart';

/// A local time when Catch-up releases held messages.
@immutable
class CatchUpTime {
  const CatchUpTime({
    required this.id,
    required this.circleId,
    required this.days,
    required this.releaseAt,
  });

  final String id;
  final String circleId;
  final Weekdays days;
  final LocalTime releaseAt;

  @override
  bool operator ==(Object other) {
    return other is CatchUpTime &&
        other.id == id &&
        other.circleId == circleId &&
        other.days == days &&
        other.releaseAt == releaseAt;
  }

  @override
  int get hashCode => Object.hash(id, circleId, days, releaseAt);
}
