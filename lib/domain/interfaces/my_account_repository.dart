import 'package:muon/domain/entities/account_keys.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/entities/my_profile.dart';

/// The one account on this phone, in the app database.
abstract class MyAccountRepository {
  Future<MyAccount?> read();

  /// The same, now and after every change.
  Stream<MyAccount?> watch();

  /// Saves what the server holds. Nothing happens if [accountId] is not the
  /// account here.
  Future<void> saveProfile(String accountId, MyProfile profile);

  Future<void> setTheme(AccountTheme theme);

  Future<AccountKeys?> readKeys();

  /// Saves an account the server has not confirmed, replacing an earlier
  /// unconfirmed one. Fails if a confirmed account is already here.
  Future<void> saveUnconfirmed(MyAccount account, AccountKeys keys);

  /// Marks the unconfirmed account of [deviceId] as this active phone's.
  /// Throws [Unknown] when that account is not here.
  Future<void> confirm(String deviceId);

  /// Marks an active phone of [accountId] as signed out. Deletes nothing.
  Future<void> markSignedOut(String accountId);

  /// Removes an unconfirmed account. A confirmed one is never removed.
  Future<void> discardUnconfirmed();
}
