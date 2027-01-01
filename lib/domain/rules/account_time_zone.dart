/// A fixed offset, such as "GMT+02:00", "Etc/GMT+3" or "-0500".
final _fixedOffset = RegExp(r'^((Etc/)?GMT([+-]|0$)|[+-])');

/// The other names the server refuses. Keep the same as
/// `private.account_time_zone_is_allowed`.
final _refused = RegExp(
  r'^((EST|MST|HST|Factory|localtime|posixrules)$|(posix|right)/)',
);

/// The zone to save for a phone that reports [deviceZone].
///
/// The server takes zone names only, never a fixed offset. A phone that
/// reports one, or another name the server refuses, gets UTC, so the account
/// can still be created.
String accountTimeZone(String deviceZone) {
  if (deviceZone.isEmpty ||
      _fixedOffset.hasMatch(deviceZone) ||
      _refused.hasMatch(deviceZone)) {
    return 'UTC';
  }
  return deviceZone;
}
