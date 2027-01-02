import 'package:meta/meta.dart';

/// What the server holds about the signed-in user that they can see and edit.
@immutable
class MyProfile {
  const MyProfile({
    required this.username,
    required this.displayName,
    required this.openMessaging,
    this.usernameChangedAt,
    this.phone,
  });

  final String username;
  final DateTime? usernameChangedAt;
  final String displayName;
  final String? phone;
  final bool openMessaging;

  @override
  bool operator ==(Object other) {
    return other is MyProfile &&
        other.username == username &&
        other.usernameChangedAt == usernameChangedAt &&
        other.displayName == displayName &&
        other.phone == phone &&
        other.openMessaging == openMessaging;
  }

  @override
  int get hashCode => Object.hash(
        username,
        usernameChangedAt,
        displayName,
        phone,
        openMessaging,
      );
}
