import 'package:meta/meta.dart';

import 'package:muon/domain/entities/profile_key.dart';

/// A cached face, exactly as the server returned it. Null means not visible.
@immutable
class Profile {
  const Profile({
    required this.key,
    required this.fetchedAt,
    this.username,
    this.displayName,
    this.bio,
    this.phone,
    this.lastSeenAt,
    this.photoPath,
    this.photoLocalPath,
  });

  final ProfileKey key;
  final String? username;
  final String? displayName;
  final String? bio;
  final String? phone;
  final DateTime? lastSeenAt;
  final String? photoPath;
  final String? photoLocalPath;
  final DateTime fetchedAt;

  @override
  bool operator ==(Object other) {
    return other is Profile &&
        other.key == key &&
        other.username == username &&
        other.displayName == displayName &&
        other.bio == bio &&
        other.phone == phone &&
        other.lastSeenAt == lastSeenAt &&
        other.photoPath == photoPath &&
        other.photoLocalPath == photoLocalPath &&
        other.fetchedAt == fetchedAt;
  }

  @override
  int get hashCode => Object.hash(
        key,
        username,
        displayName,
        bio,
        phone,
        lastSeenAt,
        photoPath,
        photoLocalPath,
        fetchedAt,
      );
}
