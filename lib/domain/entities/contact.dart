import 'package:meta/meta.dart';

/// A person this user has placed in a circle. One-directional.
@immutable
class Contact {
  const Contact({
    required this.accountId,
    required this.circleId,
    required this.addedAt,
  });

  final String accountId;
  final String circleId;
  final DateTime addedAt;

  @override
  bool operator ==(Object other) {
    return other is Contact &&
        other.accountId == accountId &&
        other.circleId == circleId &&
        other.addedAt == addedAt;
  }

  @override
  int get hashCode => Object.hash(accountId, circleId, addedAt);
}
