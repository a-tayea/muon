/// Sort key for a stored message.
///
/// Incoming messages use arrival time, so a held message released later
/// appears at the bottom while [sentAt] still shows the original send time.
/// Own messages use the time they were sent. Until the server time is known,
/// that local send time is stored in [sentAt]. The key is fixed at insert and
/// is not rewritten when [sentAt] later becomes the server time.
///
/// The key keeps microseconds so two messages saved in the same second still
/// sort by arrival. Drift stores [DateTime] columns as unix seconds.
///
/// This is only the time part. The app database moves the key past the chat's
/// last message when the phone's clock is behind it.
int messageSortKey({
  required bool isMine,
  DateTime? sentAt,
  DateTime? receivedAt,
}) {
  if (isMine) {
    if (sentAt == null) {
      throw ArgumentError.notNull('sentAt');
    }
    return sentAt.toUtc().microsecondsSinceEpoch;
  }
  if (receivedAt == null) {
    throw ArgumentError.notNull('receivedAt');
  }
  return receivedAt.toUtc().microsecondsSinceEpoch;
}
