import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/domain/interfaces/my_account_repository.dart';
import 'package:muon/domain/interfaces/my_circles_repository.dart';

/// Where a signed-in user is in setting up muon.
enum OnboardingStep {
  /// The name and username screen.
  username,

  /// The starter circles.
  circles,

  /// Setting up is finished.
  done,

  /// The account is on another phone. Moving it comes in milestone 5.
  unsupported,
}

/// Reads the step from what the phone has saved, so that closing muon midway
/// continues at the same place.
///
/// Until setting up is done it also asks whether the account is on another
/// phone. Without an answer it goes by what is saved.
class ReadOnboardingStep {
  const ReadOnboardingStep({
    required this.accounts,
    required this.myAccount,
    required this.myCircles,
  });

  final AccountRepository accounts;
  final MyAccountRepository myAccount;
  final MyCirclesRepository myCircles;

  Future<OnboardingStep> call() async {
    final account = await myAccount.read();
    final signedIn = await accounts.signedInAccountId();
    final own = account != null && account.accountId == signedIn;
    if (!own || account.isUnconfirmed) {
      final standing = await _standing(own ? account.deviceId : null);
      return standing == PhoneStanding.notActive
          ? OnboardingStep.unsupported
          : OnboardingStep.username;
    }
    if (account.phoneState != PhoneState.active) {
      return OnboardingStep.unsupported;
    }
    // A main circle is saved only once the starter circles are all made.
    final circles = await myCircles.read();
    if (circles.any((circle) => circle.isMain)) {
      return OnboardingStep.done;
    }
    if (await _standing(account.deviceId) == PhoneStanding.notActive) {
      await myAccount.markSignedOut(account.accountId);
      return OnboardingStep.unsupported;
    }
    return OnboardingStep.circles;
  }

  Future<PhoneStanding?> _standing(String? deviceId) async {
    try {
      return await accounts.phoneStanding(deviceId);
    } on Failure {
      return null;
    }
  }
}
