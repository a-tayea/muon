import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/domain/interfaces/my_account_repository.dart';
import 'package:muon/domain/rules/key_package_supply.dart';

/// Keeps enough key packages on the server for others to start chats.
///
/// Does nothing unless this phone holds the signed-in, confirmed account. The
/// keys are opened only when something has to be made.
class TopUpKeyPackages {
  const TopUpKeyPackages({
    required this.accounts,
    required this.myAccount,
    required this.keys,
  });

  final AccountRepository accounts;
  final MyAccountRepository myAccount;
  final KeyService keys;

  Future<void> call() async {
    final account = await myAccount.read();
    if (account == null || account.phoneState != PhoneState.active) {
      return;
    }
    if (await accounts.signedInAccountId() != account.accountId) {
      return;
    }
    final status = await accounts.keyPackageStatus(account.deviceId);
    final singleUse = keyPackagesToAdd(status.singleUse);
    if (singleUse == 0 && status.hasLastResort) {
      return;
    }
    final accountKeys = await myAccount.readKeys();
    if (accountKeys == null) {
      return;
    }
    await keys.ensureOpen();
    final packages = await keys.createKeyPackages(
      accountId: account.accountId,
      keys: accountKeys,
      singleUse: singleUse,
      lastResort: !status.hasLastResort,
    );
    await accounts.publishKeyPackages(account.deviceId, packages);
  }
}
