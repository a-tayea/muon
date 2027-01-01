import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/domain/interfaces/my_account_repository.dart';
import 'package:muon/domain/use_cases/top_up_key_packages.dart';
import 'package:uuid/uuid.dart';

/// Makes the keys for a new account, creates it with this as its first phone,
/// and publishes the first key packages.
///
/// The keys are saved before the server is asked, so an answer that is lost
/// never leaves an account whose private key is gone. Calling again finishes
/// an attempt that was cut off. Calls take turns, so two never make two sets
/// of keys for one account.
class CreateAccount {
  CreateAccount({
    required this.accounts,
    required this.myAccount,
    required this.keys,
    required this.topUpKeyPackages,
    String Function()? newDeviceId,
  }) : _newDeviceId = newDeviceId ?? _uuidVersion7;

  final AccountRepository accounts;
  final MyAccountRepository myAccount;
  final KeyService keys;
  final TopUpKeyPackages topUpKeyPackages;
  final String Function() _newDeviceId;

  /// Done when the last attempt asked for has ended.
  Future<void> _turn = Future<void>.value();

  /// Throws [NotAllowed] when nobody is signed in or this phone holds another
  /// account, and [Offline] or [Unknown] when the outcome is not known.
  Future<CreateAccountResult> call({
    required String username,
    required String displayName,
    required String timeZone,
    required String appVersion,
    String? phone,
  }) {
    final attempt = _turn.then(
      (_) => _attempt(
        username: username,
        displayName: displayName,
        timeZone: timeZone,
        appVersion: appVersion,
        phone: phone,
      ),
    );
    _turn = attempt.then((_) {}, onError: (_) {});
    return attempt;
  }

  Future<CreateAccountResult> _attempt({
    required String username,
    required String displayName,
    required String timeZone,
    required String appVersion,
    required String? phone,
  }) async {
    final accountId = await accounts.signedInAccountId();
    if (accountId == null) {
      throw const NotAllowed();
    }

    final saved = await myAccount.read();
    if (saved != null && !saved.isUnconfirmed) {
      if (saved.accountId != accountId) {
        // Never replace the data of the account that was here.
        throw const NotAllowed();
      }
      if (saved.phoneState != PhoneState.active) {
        return CreateAccountResult.accountExists;
      }
      await _publishKeyPackages();
      return CreateAccountResult.created;
    }

    // The table holds one account. An unconfirmed one of another user is
    // replaced below, keys and all, although the server may have created it and
    // lost the answer. That user then needs the new-phone route (M5).
    final earlier = saved?.accountId == accountId ? saved : null;
    if (earlier != null && await _isActivePhone(earlier.deviceId)) {
      return _confirm(earlier.deviceId);
    }

    var accountKeys = earlier == null ? null : await myAccount.readKeys();
    if (accountKeys == null) {
      await keys.ensureOpen();
      accountKeys = await keys.createAccountKeys();
    }
    final deviceId = earlier?.deviceId ?? _newDeviceId();
    await myAccount.saveUnconfirmed(
      MyAccount(
        accountId: accountId,
        deviceId: deviceId,
        username: username,
        displayName: displayName,
        phone: phone,
        openMessaging: false,
        timeZone: timeZone,
        theme: AccountTheme.system,
        assistantEnabled: false,
        phoneState: PhoneState.waiting,
      ),
      accountKeys,
    );

    final result = await accounts.createAccount(
      username: username,
      displayName: displayName,
      timeZone: timeZone,
      identityPublicKey: accountKeys.identityPublicKey,
      deviceId: deviceId,
      appVersion: appVersion,
      phone: phone,
    );
    if (result == CreateAccountResult.created) {
      return _confirm(deviceId);
    }
    // Refused. An earlier request that got no answer may have landed while this
    // one was on its way, so the keys go only if this phone is not the active
    // one.
    if (await _isActivePhone(deviceId)) {
      if (earlier != null) {
        // This request was refused, so the server holds what was sent before.
        await myAccount.saveUnconfirmed(earlier, accountKeys);
      }
      return _confirm(deviceId);
    }
    await myAccount.discardUnconfirmed();
    return result;
  }

  Future<CreateAccountResult> _confirm(String deviceId) async {
    await myAccount.confirm(deviceId);
    await _publishKeyPackages();
    return CreateAccountResult.created;
  }

  Future<bool> _isActivePhone(String deviceId) async {
    try {
      await accounts.keyPackageStatus(deviceId);
      return true;
    } on NotAllowed {
      return false;
    }
  }

  /// The account exists either way, and the next start tops up again.
  Future<void> _publishKeyPackages() async {
    try {
      await topUpKeyPackages();
    } catch (_) {
      // Never log the error. It could name a key.
    }
  }
}

String _uuidVersion7() => const Uuid().v7();
