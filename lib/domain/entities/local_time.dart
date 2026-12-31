import 'package:meta/meta.dart';

/// A local clock time in the account's zone. Not a UTC instant.
@immutable
class LocalTime {
  factory LocalTime({required int hour, required int minute}) {
    if (hour < 0 || hour > 23) {
      throw ArgumentError.value(hour, 'hour', 'must be 0 to 23');
    }
    if (minute < 0 || minute > 59) {
      throw ArgumentError.value(minute, 'minute', 'must be 0 to 59');
    }
    return LocalTime._(hour, minute);
  }

  const LocalTime._(this.hour, this.minute);

  final int hour;
  final int minute;

  @override
  bool operator ==(Object other) {
    return other is LocalTime && other.hour == hour && other.minute == minute;
  }

  @override
  int get hashCode => Object.hash(hour, minute);
}
