import 'package:meta/meta.dart';

enum MessageLabel { text, voice, image, file, system }

/// Outgoing and incoming states from the phone data model.
enum MessageState {
  queued,
  sending,
  failed,
  sent,
  held,
  cancelled,
  delivered,
  expired,
  read,
  received,
  hiddenMismatch,
  unreadable,
}

@immutable
class Message {
  const Message({
    required this.id,
    required this.chatId,
    required this.senderTag,
    required this.isMine,
    required this.label,
    required this.sortKey,
    required this.state,
    this.serverSeq,
    this.body,
    this.mediaId,
    this.sentAt,
    this.receivedAt,
    this.failReason,
  });

  final String id;
  final String chatId;
  final String senderTag;
  final bool isMine;
  final int? serverSeq;
  final MessageLabel label;
  final String? body;
  final String? mediaId;
  final DateTime? sentAt;
  final DateTime? receivedAt;
  final int sortKey;
  final MessageState state;
  final String? failReason;

  @override
  bool operator ==(Object other) {
    return other is Message &&
        other.id == id &&
        other.chatId == chatId &&
        other.senderTag == senderTag &&
        other.isMine == isMine &&
        other.serverSeq == serverSeq &&
        other.label == label &&
        other.body == body &&
        other.mediaId == mediaId &&
        other.sentAt == sentAt &&
        other.receivedAt == receivedAt &&
        other.sortKey == sortKey &&
        other.state == state &&
        other.failReason == failReason;
  }

  @override
  int get hashCode => Object.hash(
        id,
        chatId,
        senderTag,
        isMine,
        serverSeq,
        label,
        body,
        mediaId,
        sentAt,
        receivedAt,
        sortKey,
        state,
        failReason,
      );
}
