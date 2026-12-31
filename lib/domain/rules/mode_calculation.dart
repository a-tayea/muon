import 'package:meta/meta.dart';
import 'package:muon/domain/entities/catch_up_time.dart';
import 'package:muon/domain/entities/local_time.dart';
import 'package:muon/domain/entities/mode.dart';
import 'package:muon/domain/entities/mode_schedule.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Effective mode at one instant, plus when the job must look again.
@immutable
class ModeCalculation {
  const ModeCalculation({
    required this.effectiveMode,
    required this.nextChangeAt,
  });

  final Mode effectiveMode;
  final DateTime? nextChangeAt;

  @override
  bool operator ==(Object other) {
    return other is ModeCalculation &&
        other.effectiveMode == effectiveMode &&
        other.nextChangeAt == nextChangeAt;
  }

  @override
  int get hashCode => Object.hash(effectiveMode, nextChangeAt);
}

/// Calculates the effective mode from section 4 of the server data model.
///
/// [now] is passed in. The zone name is always used, so clock changes follow
/// the IANA rules: a skipped local time moves to the next valid time, and a
/// repeated local time uses the first occurrence.
ModeCalculation calculateMode({
  required DateTime now,
  required String timeZone,
  required List<ModeSchedule> schedules,
  required List<CatchUpTime> catchUpTimes,
  Mode? overrideMode,
  DateTime? overrideEndsAt,
}) {
  _ensureTimeZones();
  final instant = now.toUtc();
  final location = _location(timeZone);
  final overrideActive = _overrideActive(
    instant: instant,
    overrideMode: overrideMode,
    overrideEndsAt: overrideEndsAt,
  );

  final effectiveMode = overrideActive
      ? overrideMode!
      : _scheduledMode(
          instant: instant,
          location: location,
          schedules: schedules,
        );

  return ModeCalculation(
    effectiveMode: effectiveMode,
    nextChangeAt: _nextChangeAt(
      instant: instant,
      location: location,
      schedules: schedules,
      catchUpTimes: catchUpTimes,
      overrideActive: overrideActive,
      overrideEndsAt: overrideEndsAt?.toUtc(),
    ),
  );
}

bool _overrideActive({
  required DateTime instant,
  required Mode? overrideMode,
  required DateTime? overrideEndsAt,
}) {
  if (overrideMode == null) {
    return false;
  }
  if (overrideEndsAt == null) {
    return true;
  }
  return instant.isBefore(overrideEndsAt.toUtc());
}

Mode _scheduledMode({
  required DateTime instant,
  required tz.Location location,
  required List<ModeSchedule> schedules,
}) {
  var strictest = Mode.available;
  for (final schedule in schedules) {
    if (!schedule.enabled) {
      continue;
    }
    if (!_scheduleActive(instant: instant, location: location, schedule: schedule)) {
      continue;
    }
    final mode = _modeFromSchedule(schedule.mode);
    if (_strictness(mode) > _strictness(strictest)) {
      strictest = mode;
    }
  }
  return strictest;
}

DateTime? _nextChangeAt({
  required DateTime instant,
  required tz.Location location,
  required List<ModeSchedule> schedules,
  required List<CatchUpTime> catchUpTimes,
  required bool overrideActive,
  required DateTime? overrideEndsAt,
}) {
  DateTime? earliest;

  void consider(DateTime candidate) {
    if (!candidate.isAfter(instant)) {
      return;
    }
    if (earliest == null || candidate.isBefore(earliest!)) {
      earliest = candidate;
    }
  }

  if (overrideActive && overrideEndsAt != null) {
    consider(overrideEndsAt);
  }

  final localNow = tz.TZDateTime.from(instant, location);
  for (var dayOffset = -1; dayOffset <= 8; dayOffset++) {
    final day = DateTime.utc(localNow.year, localNow.month, localNow.day)
        .add(Duration(days: dayOffset));
    for (final schedule in schedules) {
      if (!schedule.enabled || !_includesDay(schedule.days.bits, day.weekday)) {
        continue;
      }
      final window = _window(location: location, day: day, schedule: schedule);
      consider(window.start);
      consider(window.end);
    }
    if (dayOffset < 0) {
      continue;
    }
    for (final catchUpTime in catchUpTimes) {
      if (!_includesDay(catchUpTime.days.bits, day.weekday)) {
        continue;
      }
      consider(
        _instantForLocal(
          location: location,
          year: day.year,
          month: day.month,
          day: day.day,
          time: catchUpTime.releaseAt,
        ),
      );
    }
  }

  return earliest;
}

bool _scheduleActive({
  required DateTime instant,
  required tz.Location location,
  required ModeSchedule schedule,
}) {
  final localNow = tz.TZDateTime.from(instant, location);
  for (var dayOffset = -1; dayOffset <= 0; dayOffset++) {
    final day = DateTime.utc(localNow.year, localNow.month, localNow.day)
        .add(Duration(days: dayOffset));
    if (!_includesDay(schedule.days.bits, day.weekday)) {
      continue;
    }
    final window = _window(location: location, day: day, schedule: schedule);
    if (!instant.isBefore(window.start) && instant.isBefore(window.end)) {
      return true;
    }
  }
  return false;
}

({DateTime start, DateTime end}) _window({
  required tz.Location location,
  required DateTime day,
  required ModeSchedule schedule,
}) {
  final start = _instantForLocal(
    location: location,
    year: day.year,
    month: day.month,
    day: day.day,
    time: schedule.startsAt,
  );
  final crossesMidnight = _minutes(schedule.endsAt) < _minutes(schedule.startsAt);
  final endDay = crossesMidnight ? day.add(const Duration(days: 1)) : day;
  final end = _instantForLocal(
    location: location,
    year: endDay.year,
    month: endDay.month,
    day: endDay.day,
    time: schedule.endsAt,
  );
  return (start: start, end: end);
}

DateTime _instantForLocal({
  required tz.Location location,
  required int year,
  required int month,
  required int day,
  required LocalTime time,
}) {
  final wallUtcMs =
      DateTime.utc(year, month, day, time.hour, time.minute).millisecondsSinceEpoch;
  const padMs = 48 * 60 * 60 * 1000;
  final fromMs = wallUtcMs - padMs;
  final toMs = wallUtcMs + padMs;

  final offsets = <int>{
    location.timeZone(fromMs).offset.inMilliseconds,
    location.timeZone(toMs).offset.inMilliseconds,
  };
  for (final transition in location.transitionAt) {
    if (transition < fromMs || transition > toMs) {
      continue;
    }
    offsets.add(location.timeZone(transition).offset.inMilliseconds);
    offsets.add(location.timeZone(transition - 1).offset.inMilliseconds);
  }

  final matches = <int>[];
  for (final offset in offsets) {
    final utcMs = wallUtcMs - offset;
    final local = tz.TZDateTime.fromMillisecondsSinceEpoch(location, utcMs);
    if (local.year == year &&
        local.month == month &&
        local.day == day &&
        local.hour == time.hour &&
        local.minute == time.minute) {
      matches.add(utcMs);
    }
  }
  if (matches.isNotEmpty) {
    // A repeated local time uses the first occurrence.
    matches.sort();
    return DateTime.fromMillisecondsSinceEpoch(matches.first, isUtc: true);
  }

  // A skipped local time moves to the next valid time, the gap's transition.
  final requested = DateTime.utc(year, month, day, time.hour, time.minute);
  int? nextValidMs;
  for (final transition in location.transitionAt) {
    if (transition < fromMs || transition > toMs) {
      continue;
    }
    final before = tz.TZDateTime.fromMillisecondsSinceEpoch(location, transition - 1);
    final at = tz.TZDateTime.fromMillisecondsSinceEpoch(location, transition);
    final beforeCivil = DateTime.utc(
      before.year,
      before.month,
      before.day,
      before.hour,
      before.minute,
    );
    final atCivil = DateTime.utc(at.year, at.month, at.day, at.hour, at.minute);
    if (atCivil.isAfter(beforeCivil) &&
        beforeCivil.isBefore(requested) &&
        !atCivil.isBefore(requested)) {
      if (nextValidMs == null || transition < nextValidMs) {
        nextValidMs = transition;
      }
    }
  }
  if (nextValidMs == null) {
    throw ArgumentError(
      'No valid instant for $year-$month-$day ${time.hour}:${time.minute} '
      'in ${location.name}',
    );
  }
  return DateTime.fromMillisecondsSinceEpoch(nextValidMs, isUtc: true);
}

Mode _modeFromSchedule(ScheduleMode mode) {
  return switch (mode) {
    ScheduleMode.quiet => Mode.quiet,
    ScheduleMode.catchUp => Mode.catchUp,
    ScheduleMode.dontDisturb => Mode.dontDisturb,
  };
}

int _strictness(Mode mode) {
  return switch (mode) {
    Mode.available => 0,
    Mode.quiet => 1,
    Mode.catchUp => 2,
    Mode.dontDisturb => 3,
  };
}

int _minutes(LocalTime time) => time.hour * 60 + time.minute;

bool _includesDay(int bits, int dartWeekday) => bits & (1 << (dartWeekday - 1)) != 0;

tz.Location _location(String timeZone) {
  final name = timeZone == 'UTC' ? 'Etc/UTC' : timeZone;
  try {
    return tz.getLocation(name);
  } on tz.LocationNotFoundException {
    throw ArgumentError.value(timeZone, 'timeZone', 'unknown IANA zone name');
  }
}

var _timeZonesReady = false;

// The default data set leaves out names that phones really report, such as
// Asia/Kuwait and Europe/Stockholm. The full set has every IANA name.
void _ensureTimeZones() {
  if (_timeZonesReady) {
    return;
  }
  tzdata.initializeTimeZones();
  _timeZonesReady = true;
}
