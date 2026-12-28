/// A circle mode. One mode per circle at a time.
enum Mode { available, quiet, catchUp, dontDisturb }

/// A mode a schedule may turn on. Available is the absence of a schedule.
enum ScheduleMode { quiet, catchUp, dontDisturb }
