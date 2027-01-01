import 'dart:typed_data';

import 'package:meta/meta.dart';
import 'package:muon/domain/entities/bytes.dart';

/// The keys an account owns. Kept only in the encrypted app database.
///
/// Never log or send the private key or the circle data key.
@immutable
class AccountKeys {
  AccountKeys({
    required List<int> identityPrivateKey,
    required List<int> identityPublicKey,
    required List<int> circleDataKey,
  }) : identityPrivateKey = copyBytes(identityPrivateKey),
       identityPublicKey = copyBytes(identityPublicKey),
       circleDataKey = copyBytes(circleDataKey);

  /// Signs in all direct chats.
  final Uint8List identityPrivateKey;
  final Uint8List identityPublicKey;

  /// Encrypts circle names and colours.
  final Uint8List circleDataKey;

  @override
  bool operator ==(Object other) {
    return other is AccountKeys &&
        bytesEqual(other.identityPrivateKey, identityPrivateKey) &&
        bytesEqual(other.identityPublicKey, identityPublicKey) &&
        bytesEqual(other.circleDataKey, circleDataKey);
  }

  @override
  int get hashCode => bytesHash(identityPublicKey);
}
