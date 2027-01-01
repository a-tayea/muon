import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/domain/interfaces/my_account_repository.dart';

/// Where a signed-in user is in setting up muon.
enum OnboardingStep {
  /// The name and username screen.
  username,

  /// The starter circles.
  circles,
}

/// Reads the step from what the phone has saved, so that closing muon midway
/// continues at the same place. It asks no server.
class ReadOnboardingStep {
  const ReadOnboardingStep({required this.accounts, required this.myAccount});

  final AccountRepository accounts;
  final MyAccountRepository myAccount;

  Future<OnboardingStep> call() async {
    final account = await myAccount.read();
    if (account == null ||
        account.isUnconfirmed ||
        account.accountId != await accounts.signedInAccountId()) {
      return OnboardingStep.username;
    }
    return OnboardingStep.circles;
  }
}
