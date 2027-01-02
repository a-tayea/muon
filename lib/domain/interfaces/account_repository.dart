import 'dart:typed_data';

import 'package:muon/domain/entities/key_packages.dart';
import 'package:muon/domain/entities/my_profile.dart';

/// How the server sees this phone, for the signed-in user.
enum PhoneStanding {
  /// The user has no account yet.
  noAccount,

  /// This is the account's active phone.
  active,

  /// The account exists, and this is not its active phone.
  notActive,
}

/// The server's answer to creating an account.
enum CreateAccountResult {
  created,
  usernameTaken,
  usernameInvalid,

  /// The signed-in user already has an account.
  accountExists,
}

/// The server's answer to a username change.
sealed class UsernameChange {
  const UsernameChange();
}

final class UsernameChanged extends UsernameChange {
  const UsernameChanged(this.profile);

  final MyProfile profile;
}

final class UsernameTaken extends UsernameChange {
  const UsernameTaken();
}

final class UsernameNotValid extends UsernameChange {
  const UsernameNotValid();
}

/// R-ACC-3: it was changed less than 90 days ago.
final class UsernameTooSoon extends UsernameChange {
  const UsernameTooSoon(this.nextAt);

  /// When a change becomes possible.
  final DateTime nextAt;
}

/// The server's account functions. Implemented in `data/remote`.
///
/// Calls throw [Offline], [NotAllowed], [RateLimited] or [Unknown].
abstract class AccountRepository {
  /// The account ID of the signed-in user, or null.
  Future<String?> signedInAccountId();

  /// The email address of the signed-in user, or null.
  Future<String?> signedInEmail();

  /// Changes nothing. [deviceId] is null when this phone has none.
  Future<PhoneStanding> phoneStanding(String? deviceId);

  Future<MyProfile> myProfile(String deviceId);

  /// A value left out stays. An empty [phone] removes it.
  Future<MyProfile> updateProfile(
    String deviceId, {
    String? displayName,
    String? phone,
    bool? openMessaging,
  });

  Future<UsernameChange> changeUsername(String deviceId, String username);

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
