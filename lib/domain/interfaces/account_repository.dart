import 'dart:typed_data';

import 'package:muon/domain/entities/key_packages.dart';

/// The server's answer to creating an account.
enum CreateAccountResult {
  created,
  usernameTaken,
  usernameInvalid,

  /// The signed-in user already has an account.
  accountExists,
}

/// The server's account functions. Implemented in `data/remote`.
///
/// Calls throw [Offline], [NotAllowed], [RateLimited] or [Unknown].
abstract class AccountRepository {
  /// The account ID of the signed-in user, or null.
  Future<String?> signedInAccountId();

  Future<CreateAccountResult> createAccount({
    required String username,
    required String displayName,
    required String timeZone,
    required Uint8List identityPublicKey,
    required String deviceId,
    required String appVersion,
    String? phone,
  });

  /// Throws [NotAllowed] when [deviceId] is not the account's active phone.
  Future<KeyPackageStatus> keyPackageStatus(String deviceId);

  Future<void> publishKeyPackages(String deviceId, NewKeyPackages packages);
}
