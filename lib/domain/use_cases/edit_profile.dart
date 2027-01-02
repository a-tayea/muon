import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/entities/my_profile.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/domain/interfaces/my_account_repository.dart';

/// Reads and changes the user's own profile. The server is asked first and the
/// phone saves what it answers, so the screen never shows a setting, such as
/// open messaging, that the server does not hold.
///
/// Calls take turns, so an older answer never replaces a newer one.
///
/// Calls throw [Offline], [NotAllowed], [RateLimited] or [Unknown].
class EditProfile {
  EditProfile({required this.accounts, required this.myAccount});

  final AccountRepository accounts;
  final MyAccountRepository myAccount;

  /// Done when the last call asked for has ended.
  Future<void> _turn = Future<void>.value();

  /// Brings the phone up to date, which also covers a change whose answer was
  /// lost.
  Future<void> refresh() {
    return _queue((account) async {
      await _save(account, await accounts.myProfile(account.deviceId));
    });
  }

  /// A value left out stays. An empty [phone] removes it.
  Future<void> update({
    String? displayName,
    String? phone,
    bool? openMessaging,
  }) {
    return _queue((account) async {
      final profile = await accounts.updateProfile(
        account.deviceId,
        displayName: displayName,
        phone: phone,
        openMessaging: openMessaging,
      );
      await _save(account, profile);
    });
  }

  Future<UsernameChange> changeUsername(String username) {
    return _queue((account) async {
      final change = await accounts.changeUsername(account.deviceId, username);
      if (change case UsernameChanged(:final profile)) {
        await _save(account, profile);
      } else if (change is UsernameTooSoon) {
        // The phone missed an earlier change, so it reads the new name.
        try {
          await _save(account, await accounts.myProfile(account.deviceId));
        } on Failure {
          // The refusal is still the answer.
        }
      }
      return change;
    });
  }

  Future<void> _save(MyAccount account, MyProfile profile) {
    return myAccount.saveProfile(account.accountId, profile);
  }

  Future<T> _queue<T>(Future<T> Function(MyAccount account) work) {
    final result = _turn.then((_) async => work(await _account()));
    _turn = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }

  /// The account of this phone, while it is active and signed in.
  Future<MyAccount> _account() async {
    final account = await myAccount.read();
    if (account == null ||
        account.phoneState != PhoneState.active ||
        await accounts.signedInAccountId() != account.accountId) {
      throw const NotAllowed();
    }
    return account;
  }
}
