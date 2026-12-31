import 'package:muon/domain/entities/message_status.dart';

/// Whether a sender-visible status may move from [from] to [to].
///
/// Status never moves backward. The same status is allowed. Held may become
/// Sent, Delivered or Not delivered. Sent may become Delivered or Not
/// delivered. Delivered may become Read. Read and Not delivered stay put.
bool canMoveMessageStatus({
  required MessageStatus from,
  required MessageStatus to,
}) {
  if (from == to) {
    return true;
  }
  return switch ((from, to)) {
    (MessageStatus.held, MessageStatus.sent) => true,
    (MessageStatus.held, MessageStatus.delivered) => true,
    (MessageStatus.held, MessageStatus.notDelivered) => true,
    (MessageStatus.sent, MessageStatus.delivered) => true,
    (MessageStatus.sent, MessageStatus.notDelivered) => true,
    (MessageStatus.delivered, MessageStatus.read) => true,
    _ => false,
  };
}
