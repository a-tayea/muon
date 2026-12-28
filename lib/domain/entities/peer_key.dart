import 'dart:typed_data';

import 'package:meta/meta.dart';

import 'package:muon/domain/entities/bytes.dart';

/// The other person's identity key for a direct chat.
@immutable
class PeerKey {
  PeerKey({
    required this.accountId,
    required List<int> identityPublicKey,
    required this.changedAt,
    this.verifiedAt,
  }) : _identityPublicKey = copyBytes(identityPublicKey);

  final String accountId;
  final Uint8List _identityPublicKey;
  final DateTime? verifiedAt;
  final DateTime changedAt;

  Uint8List get identityPublicKey => copyBytes(_identityPublicKey);

  @override
  bool operator ==(Object other) {
    return other is PeerKey &&
        other.accountId == accountId &&
        bytesEqual(other._identityPublicKey, _identityPublicKey) &&
        other.verifiedAt == verifiedAt &&
        other.changedAt == changedAt;
  }

  @override
  int get hashCode => Object.hash(
        accountId,
        bytesHash(_identityPublicKey),
        verifiedAt,
        changedAt,
      );
}
