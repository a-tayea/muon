import 'package:meta/meta.dart';

/// A message waiting to send. The message ID never changes between retries.
@immutable
class OutboxItem {
  const OutboxItem({
    required this.messageId,
    required this.attempts,
    required this.uploadDone,
    this.nextAttemptAt,
    this.lastError,
  });

  final String messageId;
  final int attempts;
  final DateTime? nextAttemptAt;
  final bool uploadDone;
  final String? lastError;

  @override
  bool operator ==(Object other) {
    return other is OutboxItem &&
        other.messageId == messageId &&
        other.attempts == attempts &&
        other.nextAttemptAt == nextAttemptAt &&
        other.uploadDone == uploadDone &&
        other.lastError == lastError;
  }

  @override
  int get hashCode => Object.hash(
        messageId,
        attempts,
        nextAttemptAt,
        uploadDone,
        lastError,
      );
}
