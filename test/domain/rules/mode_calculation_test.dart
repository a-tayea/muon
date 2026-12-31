import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/catch_up_time.dart';
import 'package:muon/domain/entities/local_time.dart';
import 'package:muon/domain/entities/mode.dart';
import 'package:muon/domain/entities/mode_schedule.dart';
import 'package:muon/domain/entities/weekdays.dart';
import 'package:muon/domain/rules/mode_calculation.dart';

void main() {
  final fixtureFile = File('test/fixtures/mode_calculation_cases.json');

  test('shared mode calculation fixtures exist for M1-15', () {
    expect(fixtureFile.existsSync(), isTrue);
    final decoded = jsonDecode(fixtureFile.readAsStringSync()) as Map<String, Object?>;
    final cases = decoded['cases']! as List<Object?>;
    expect(cases, isNotEmpty);
  });

  test('every time zone the server accepts can be calculated', () {
    final zones = File('test/fixtures/server_time_zones.txt').readAsLinesSync();
    expect(zones, containsAll(['Africa/Cairo', 'Asia/Kuwait', 'GMT', 'UTC']));
    final unknown = <String>[];
    for (final zone in zones) {
      try {
        calculateMode(
          now: DateTime.utc(2026, 6, 15, 12),
          timeZone: zone,
          schedules: const [],
          catchUpTimes: const [],
        );
      } on ArgumentError {
        unknown.add(zone);
      }
    }
    expect(unknown, isEmpty);
  });

  final decoded = jsonDecode(fixtureFile.readAsStringSync()) as Map<String, Object?>;
  final cases = (decoded['cases']! as List<Object?>).cast<Map<String, Object?>>();

  for (final fixture in cases) {
    test(fixture['name']! as String, () {
      final result = calculateMode(
        now: DateTime.parse(fixture['now']! as String),
        timeZone: fixture['time_zone']! as String,
        overrideMode: _modeOrNull(fixture['override_mode']),
        overrideEndsAt: _instantOrNull(fixture['override_ends_at']),
        schedules: [
          for (final row in (fixture['schedules']! as List<Object?>).cast<Map<String, Object?>>())
            ModeSchedule(
              id: row['id']! as String,
              circleId: row['circle_id']! as String,
              mode: _scheduleMode(row['mode']! as String),
              days: Weekdays(row['days']! as int),
              startsAt: _localTime(row['starts_at']! as String),
              endsAt: _localTime(row['ends_at']! as String),
              enabled: row['enabled']! as bool,
            ),
        ],
        catchUpTimes: [
          for (final row
              in (fixture['catch_up_times']! as List<Object?>).cast<Map<String, Object?>>())
            CatchUpTime(
              id: row['id']! as String,
              circleId: row['circle_id']! as String,
              days: Weekdays(row['days']! as int),
              releaseAt: _localTime(row['release_at']! as String),
            ),
        ],
      );

      expect(result.effectiveMode, _mode(fixture['expected_effective_mode']! as String));
      expect(
        result.nextChangeAt?.toUtc(),
        _instantOrNull(fixture['expected_next_change_at']),
      );
    });
  }
}

Mode? _modeOrNull(Object? value) {
  if (value == null) {
    return null;
  }
  return _mode(value as String);
}

Mode _mode(String value) {
  return switch (value) {
    'available' => Mode.available,
    'quiet' => Mode.quiet,
    'catch_up' => Mode.catchUp,
    'dnd' => Mode.dontDisturb,
    _ => throw ArgumentError.value(value, 'mode'),
  };
}

ScheduleMode _scheduleMode(String value) {
  return switch (value) {
    'quiet' => ScheduleMode.quiet,
    'catch_up' => ScheduleMode.catchUp,
    'dnd' => ScheduleMode.dontDisturb,
    _ => throw ArgumentError.value(value, 'schedule mode'),
  };
}

LocalTime _localTime(String value) {
  final parts = value.split(':');
  return LocalTime(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
}

DateTime? _instantOrNull(Object? value) {
  if (value == null) {
    return null;
  }
  return DateTime.parse(value as String).toUtc();
}
