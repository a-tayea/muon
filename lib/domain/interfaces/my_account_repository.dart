import 'package:muon/domain/entities/account_keys.dart';
import 'package:muon/domain/entities/my_account.dart';

/// The one account on this phone, in the app database.
abstract class MyAccountRepository {
  Future<MyAccount?> read();

  Future<AccountKeys?> readKeys();

  /// Saves an account the server has not confirmed, replacing an earlier
  /// unconfirmed one. Fails if a confirmed account is already here.
  Future<void> saveUnconfirmed(MyAccount account, AccountKeys keys);

  /// Marks the unconfirmed account of [deviceId] as this active phone's.
  /// Throws [Unknown] when that account is not here.
  Future<void> confirm(String deviceId);

  /// Removes an unconfirmed account. A confirmed one is never removed.
  Future<void> discardUnconfirmed();
}
