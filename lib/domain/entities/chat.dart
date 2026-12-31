import 'package:meta/meta.dart';

import 'package:muon/domain/entities/profile_key.dart';

enum ChatKind { direct, group }

enum ChatPlace { circle, requests, unfiled }

enum ChatState { joining, active, lockedOut, left, removed }

enum SendBlocked { repairing, unknownMember }

enum MemberRole { member, moderator, admin }

/// A direct chat or a group, as stored on this phone.
@immutable
class Chat {
  const Chat({
    required this.id,
    required this.kind,
    required this.place,
    required this.allowVoice,
    required this.allowImage,
    required this.allowFile,
    required this.hideMyUsername,
    required this.isVisible,
    required this.state,
    required this.unreadCount,
    this.peerProfileKey,
    this.circleId,
    this.title,
    this.photoPath,
    this.myTag,
    this.myRole,
    this.sendBlocked,
    this.lastMessageId,
    this.lastActivityAt,
    this.draft,
  });

  final String id;
  final ChatKind kind;
  final ProfileKey? peerProfileKey;
  final String? circleId;
  final ChatPlace place;
  final String? title;
  final String? photoPath;
  final bool allowVoice;
  final bool allowImage;
  final bool allowFile;
  final String? myTag;
  final MemberRole? myRole;
  final bool hideMyUsername;
  final bool isVisible;
  final ChatState state;
  final SendBlocked? sendBlocked;
  final String? lastMessageId;
  final DateTime? lastActivityAt;
  final int unreadCount;
  final String? draft;

  @override
  bool operator ==(Object other) {
    return other is Chat &&
        other.id == id &&
        other.kind == kind &&
        other.peerProfileKey == peerProfileKey &&
        other.circleId == circleId &&
        other.place == place &&
        other.title == title &&
        other.photoPath == photoPath &&
        other.allowVoice == allowVoice &&
        other.allowImage == allowImage &&
        other.allowFile == allowFile &&
        other.myTag == myTag &&
        other.myRole == myRole &&
        other.hideMyUsername == hideMyUsername &&
        other.isVisible == isVisible &&
        other.state == state &&
        other.sendBlocked == sendBlocked &&
        other.lastMessageId == lastMessageId &&
        other.lastActivityAt == lastActivityAt &&
        other.unreadCount == unreadCount &&
        other.draft == draft;
  }

  @override
  int get hashCode => Object.hash(
        id,
        kind,
        peerProfileKey,
        circleId,
        place,
        title,
        photoPath,
        allowVoice,
        allowImage,
        allowFile,
        Object.hash(
          myTag,
          myRole,
          hideMyUsername,
          isVisible,
          state,
          sendBlocked,
          lastMessageId,
          lastActivityAt,
          unreadCount,
          draft,
        ),
      );
}
