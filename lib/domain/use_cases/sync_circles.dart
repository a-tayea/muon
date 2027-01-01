import 'package:collection/collection.dart';

import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/domain/interfaces/circle_repository.dart';
import 'package:muon/domain/interfaces/my_account_repository.dart';
import 'package:muon/domain/interfaces/my_circles_repository.dart';

/// Brings the server's circles up to date with the phone's.
///
/// Circles are changed only on the phone, which saves them first, so they show
/// at once and offline. Sending all of them again covers a change made without a
/// connection, and one whose answer was lost.
class SyncCircles {
  const SyncCircles({
    required this.accounts,
    required this.myAccount,
    required this.circles,
    required this.myCircles,
  });

  final AccountRepository accounts;
  final MyAccountRepository myAccount;
  final CircleRepository circles;
  final MyCirclesRepository myCircles;

  /// Does nothing unless this phone holds the signed-in, confirmed account and
  /// its starter circles are made.
  ///
  /// Throws [Offline], [NotAllowed], [RateLimited] or [Unknown] when it could
  /// not be finished. Calling again is safe.
  Future<void> call() async {
    final account = await myAccount.read();
    if (account == null || account.phoneState != PhoneState.active) {
      return;
    }
    if (await accounts.signedInAccountId() != account.accountId) {
      return;
    }
    final saved = await myCircles.read();
    // A main circle is saved only once the starter circles are all made.
    final main = saved.firstWhereOrNull((circle) => circle.isMain);
    if (main == null) {
      return;
    }
    for (final circle in saved) {
      // Creating changes nothing when the server already has the circle, so
      // what was edited since goes with the update.
      await circles.createCircle(account.deviceId, circle);
      await circles.updateCircle(account.deviceId, circle);
    }
    await circles.setMainCircle(account.deviceId, main.id);
  }
}
