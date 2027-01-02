/// R-ACC-3: a username changes once every 90 days.
library;

const usernameChangeWait = Duration(days: 90);

/// When the username can next be changed, or null when it can be now.
DateTime? nextUsernameChange(DateTime? changedAt, DateTime now) {
  final next = changedAt?.add(usernameChangeWait);
  return next != null && next.isAfter(now) ? next : null;
}

/// The first day that [next], in local time, has passed for all of: its own day
/// when it is midnight, else the day after. Named to the user, so that nobody is
/// refused on the day they were told.
DateTime firstDayFrom(DateTime next) {
  final day = DateTime(next.year, next.month, next.day);
  return next == day ? day : DateTime(next.year, next.month, next.day + 1);
}
