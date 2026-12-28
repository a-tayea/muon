import 'package:meta/meta.dart';

/// Seven bits of weekdays. Monday is bit 0. At least one day is set.
@immutable
class Weekdays {
  factory Weekdays(int bits) {
    if (bits < 1 || bits > 127) {
      throw ArgumentError.value(bits, 'bits', 'at least one weekday must be set');
    }
    return Weekdays._(bits);
  }

  const Weekdays._(this.bits);

  static const monday = 1 << 0;
  static const tuesday = 1 << 1;
  static const wednesday = 1 << 2;
  static const thursday = 1 << 3;
  static const friday = 1 << 4;
  static const saturday = 1 << 5;
  static const sunday = 1 << 6;

  final int bits;

  bool includesMonday() => bits & monday != 0;

  bool includesTuesday() => bits & tuesday != 0;

  bool includesWednesday() => bits & wednesday != 0;

  bool includesThursday() => bits & thursday != 0;

  bool includesFriday() => bits & friday != 0;

  bool includesSaturday() => bits & saturday != 0;

  bool includesSunday() => bits & sunday != 0;

  @override
  bool operator ==(Object other) => other is Weekdays && other.bits == bits;

  @override
  int get hashCode => bits.hashCode;
}
