import 'package:flutter/material.dart';

import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/mode.dart';
import 'package:muon/features/circles/state/circles_state.dart';

/// The times named in the words of [circle]'s mode, as the phone shows them.
({String? until, String? nextAt}) circleModeTimes(
  BuildContext context,
  Circle circle,
) {
  final time = modeTime(circle);
  final text = time == null
      ? null
      : MaterialLocalizations.of(context).formatTimeOfDay(
          TimeOfDay.fromDateTime(time.toLocal()),
          alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
        );
  return (
    until: circle.mode == Mode.dontDisturb ? text : null,
    nextAt: circle.mode == Mode.catchUp ? text : null,
  );
}
