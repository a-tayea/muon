import 'package:meta/meta.dart';

import 'package:muon/domain/entities/profile_key.dart';

enum RequestKind { addIn, addOut, groupInvite }

enum RequestStatus { pending, accepted, declined, cancelled }

/// One row in the Requests tray.
@immutable
class Request {
  const Request({
    required this.id,
    required this.kind,
    required this.profileKey,
    required this.status,
    required this.createdAt,
    this.chatId,
    this.groupName,
    this.groupPhotoPath,
  });

  final String id;
  final RequestKind kind;
  final ProfileKey profileKey;
  final String? chatId;
  final String? groupName;
  final String? groupPhotoPath;
  final RequestStatus status;
  final DateTime createdAt;

  @override
  bool operator ==(Object other) {
    return other is Request &&
        other.id == id &&
        other.kind == kind &&
        other.profileKey == profileKey &&
        other.chatId == chatId &&
        other.groupName == groupName &&
        other.groupPhotoPath == groupPhotoPath &&
        other.status == status &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(
        id,
        kind,
        profileKey,
        chatId,
        groupName,
        groupPhotoPath,
        status,
        createdAt,
      );
}
