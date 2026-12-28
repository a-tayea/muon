import 'package:meta/meta.dart';

/// A blocked person. Unblock uses [id], never an account ID.
@immutable
class Block {
  const Block({
    required this.id,
    required this.shownName,
    required this.createdAt,
    this.fromChatName,
    this.username,
  });

  final String id;
  final String shownName;
  final String? fromChatName;
  final String? username;
  final DateTime createdAt;

  @override
  bool operator ==(Object other) {
    return other is Block &&
        other.id == id &&
        other.shownName == shownName &&
        other.fromChatName == fromChatName &&
        other.username == username &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(
        id,
        shownName,
        fromChatName,
        username,
        createdAt,
      );
}
