import 'package:drift/drift.dart';

import 'package:muon/data/local/app_database.dart';
import 'package:muon/domain/entities/account_keys.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/entities/my_profile.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/my_account_repository.dart';

const _themes = {
  AccountTheme.system: 'system',
  AccountTheme.light: 'light',
  AccountTheme.dark: 'dark',
};

const _phoneStates = {
  PhoneState.waiting: 'waiting',
  PhoneState.active: 'active',
  PhoneState.signedOut: 'signed_out',
};

/// The `my_account` row. It holds the identity key and the circle data key, so
/// it lives only in the encrypted app database.
class DriftMyAccountRepository implements MyAccountRepository {
  DriftMyAccountRepository(this._database);

  final AppDatabase _database;

  @override
  Future<MyAccount?> read() async {
    final row = await _row();
    return row == null ? null : _account(row);
  }

  @override
  Stream<MyAccount?> watch() {
    return _database
        .select(_database.myAccount)
        .watchSingleOrNull()
        .map((row) => row == null ? null : _account(row));
  }

  @override
  Future<void> saveProfile(String accountId, MyProfile profile) async {
    await (_database.update(
      _database.myAccount,
    )..where((row) => row.accountId.equals(accountId))).write(
      MyAccountCompanion(
        username: Value(profile.username),
        usernameChangedAt: Value(profile.usernameChangedAt),
        displayName: Value(profile.displayName),
        phone: Value(profile.phone),
        openMessaging: Value(profile.openMessaging),
      ),
    );
  }

  @override
  Future<void> setTheme(AccountTheme theme) async {
    await _database
        .update(_database.myAccount)
        .write(MyAccountCompanion(theme: Value(_themes[theme]!)));
  }

  MyAccount _account(MyAccountRow row) {
    return MyAccount(
      accountId: row.accountId,
      deviceId: row.deviceId,
      username: row.username,
      usernameChangedAt: row.usernameChangedAt?.toUtc(),
      displayName: row.displayName,
      phone: row.phone,
      openMessaging: row.openMessaging,
      timeZone: row.timeZone,
      theme: _themes.entries.firstWhere((e) => e.value == row.theme).key,
      assistantEnabled: row.assistantEnabled,
      phoneState: _phoneStates.entries
          .firstWhere((e) => e.value == row.phoneState)
          .key,
      waitingUntil: row.waitingUntil?.toUtc(),
      lastBackupAt: row.lastBackupAt?.toUtc(),
    );
  }

  @override
  Future<AccountKeys?> readKeys() async {
    final row = await _row();
    if (row == null) {
      return null;
    }
    return AccountKeys(
      identityPrivateKey: row.identityPrivateKey,
      identityPublicKey: row.identityPublicKey,
      circleDataKey: row.circleDataKey,
    );
  }

  @override
  Future<void> saveUnconfirmed(MyAccount account, AccountKeys keys) {
    return _database.transaction(() async {
      await discardUnconfirmed();
      // The one-row index refuses this while a confirmed account is here.
      await _database
          .into(_database.myAccount)
          .insert(
            MyAccountCompanion.insert(
              accountId: account.accountId,
              deviceId: account.deviceId,
              username: account.username,
              displayName: account.displayName,
              phone: Value(account.phone),
              openMessaging: account.openMessaging,
              timeZone: account.timeZone,
              theme: _themes[account.theme]!,
              assistantEnabled: account.assistantEnabled,
              identityPrivateKey: keys.identityPrivateKey,
              identityPublicKey: keys.identityPublicKey,
              circleDataKey: keys.circleDataKey,
              phoneState: _phoneStates[PhoneState.waiting]!,
            ),
          );
    });
  }

  @override
  Future<void> confirm(String deviceId) {
    return _database.transaction(() async {
      final updated =
          await (_database.update(_database.myAccount)..where(
                (row) => _isUnconfirmed(row) & row.deviceId.equals(deviceId),
              ))
              .write(
                MyAccountCompanion(
                  phoneState: Value(_phoneStates[PhoneState.active]!),
                ),
              );
      if (updated != 1) {
        throw const Unknown();
      }
    });
  }

  @override
  Future<void> markSignedOut(String accountId) async {
    await (_database.update(_database.myAccount)..where(
          (row) =>
              row.accountId.equals(accountId) &
              row.phoneState.equals(_phoneStates[PhoneState.active]!),
        ))
        .write(
          MyAccountCompanion(
            phoneState: Value(_phoneStates[PhoneState.signedOut]!),
          ),
        );
  }

  @override
  Future<void> discardUnconfirmed() async {
    await (_database.delete(_database.myAccount)..where(_isUnconfirmed)).go();
  }

  Future<MyAccountRow?> _row() {
    return _database.select(_database.myAccount).getSingleOrNull();
  }

  /// The same test as [MyAccount.isUnconfirmed].
  Expression<bool> _isUnconfirmed($MyAccountTable row) {
    return row.phoneState.equals(_phoneStates[PhoneState.waiting]!) &
        row.waitingUntil.isNull();
  }
}
