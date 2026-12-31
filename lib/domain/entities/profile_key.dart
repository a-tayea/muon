import 'package:meta/meta.dart';

/// Cache key for a face. Account keys and group-member keys stay distinct.
@immutable
class ProfileKey {
  const ProfileKey._(this.value);

  factory ProfileKey.account(String accountId) {
    if (accountId.isEmpty || accountId.contains(':')) {
      throw ArgumentError.value(accountId, 'accountId', 'must be a non-empty ID');
    }
    return ProfileKey._('account:$accountId');
  }

  factory ProfileKey.member({required String chatId, required String tag}) {
    if (chatId.isEmpty || chatId.contains(':')) {
      throw ArgumentError.value(chatId, 'chatId', 'must be a non-empty ID');
    }
    if (tag.isEmpty || tag.contains(':')) {
      throw ArgumentError.value(tag, 'tag', 'must be a non-empty ID');
    }
    return ProfileKey._('member:$chatId:$tag');
  }

  factory ProfileKey.parse(String value) {
    if (value.startsWith('account:') && value.length > 'account:'.length) {
      return ProfileKey._(value);
    }
    if (value.startsWith('member:')) {
      final parts = value.split(':');
      if (parts.length == 3 && parts[1].isNotEmpty && parts[2].isNotEmpty) {
        return ProfileKey._(value);
      }
    }
    throw ArgumentError.value(value, 'value', 'not a profile key');
  }

  final String value;

  bool get isAccount => value.startsWith('account:');

  bool get isMember => value.startsWith('member:');

  @override
  bool operator ==(Object other) => other is ProfileKey && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}
