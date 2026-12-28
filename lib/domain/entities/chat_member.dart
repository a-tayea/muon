import 'package:meta/meta.dart';

import 'package:muon/domain/entities/chat.dart';
import 'package:muon/domain/entities/profile_key.dart';

@immutable
class ChatMember {
  const ChatMember({
    required this.chatId,
    required this.memberTag,
    required this.profileKey,
    required this.role,
    required this.joinedAt,
    this.leftAt,
  });

  final String chatId;
  final String memberTag;
  final ProfileKey profileKey;
  final MemberRole role;
  final DateTime joinedAt;
  final DateTime? leftAt;

  @override
  bool operator ==(Object other) {
    return other is ChatMember &&
        other.chatId == chatId &&
        other.memberTag == memberTag &&
        other.profileKey == profileKey &&
        other.role == role &&
        other.joinedAt == joinedAt &&
        other.leftAt == leftAt;
  }

  @override
  int get hashCode => Object.hash(
        chatId,
        memberTag,
        profileKey,
        role,
        joinedAt,
        leftAt,
      );
}
