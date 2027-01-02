import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/domain/interfaces/circle_repository.dart';
import 'package:muon/domain/interfaces/my_account_repository.dart';
import 'package:muon/domain/interfaces/my_circles_repository.dart';
import 'package:muon/domain/use_cases/sync_circles.dart';

/// Deletes a circle, moving what it holds to another one (P-2).
///
/// It needs a connection, because a deletion is not sent later: the server is
/// asked first, and the phone changes only when the server has done it.
class DeleteCircle {
  const DeleteCircle({
    required this.accounts,
    required this.myAccount,
    required this.circles,
    required this.myCircles,
    required this.sync,
  });

  final AccountRepository accounts;
  final MyAccountRepository myAccount;
  final CircleRepository circles;
  final MyCirclesRepository myCircles;
  final SyncCircles sync;

  /// Throws [Offline], [NotAllowed], [RateLimited] or [Unknown] when it could
  /// not be finished. Calling again is safe.
  Future<DeleteCircleResult> call(String circleId, {String? moveTo}) {
    // What is on the phone is sent first, so the server has [moveTo]. No other
    // run may be in progress: one could create the deleted circle again.
    return sync.sendThen(() async {
      final account = await myAccount.read();
      if (account == null ||
          account.phoneState != PhoneState.active ||
          await accounts.signedInAccountId() != account.accountId) {
        throw const NotAllowed();
      }
      final result = await circles.deleteCircle(
        account.deviceId,
        circleId,
        moveTo: moveTo,
      );
      if (result == DeleteCircleResult.deleted) {
        await myCircles.delete(circleId, moveTo: moveTo);
      }
      return result;
    });
  }
}
