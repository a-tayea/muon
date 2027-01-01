import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/circle_repository.dart';
import 'package:muon/domain/interfaces/my_account_repository.dart';
import 'package:muon/domain/interfaces/my_circles_repository.dart';
import 'package:muon/domain/rules/starter_circles.dart';
import 'package:uuid/uuid.dart';

/// Creates the circles a new account starts with, and chooses the main one.
///
/// The circles are saved on the phone before the server is asked, with none of
/// them main. A main circle on the phone therefore means that all of this was
/// done. Until then, calling again reuses the saved IDs, so a lost answer never
/// makes a circle twice.
class CreateStarterCircles {
  CreateStarterCircles({
    required this.myAccount,
    required this.circles,
    required this.myCircles,
    String Function()? newCircleId,
  }) : _newCircleId = newCircleId ?? _uuidVersion7;

  final MyAccountRepository myAccount;
  final CircleRepository circles;
  final MyCirclesRepository myCircles;
  final String Function() _newCircleId;

  /// [chosen] gives each chosen circle its name, and [main] is one of them.
  ///
  /// Throws [ArgumentError] when none is chosen, [NotAllowed] when this phone
  /// has no active account, and [Offline], [RateLimited] or [Unknown] when it
  /// could not be finished.
  Future<void> call(
    Map<StarterCircle, String> chosen, {
    required StarterCircle main,
  }) async {
    if (!chosen.containsKey(main)) {
      throw ArgumentError.value(main, 'main', 'is not a chosen circle');
    }
    final account = await myAccount.read();
    if (account == null || account.phoneState != PhoneState.active) {
      throw const NotAllowed();
    }
    final saved = await myCircles.read();
    if (saved.any((circle) => circle.isMain)) {
      return;
    }

    // Each starter circle has its own colour, which tells them apart.
    final earlier = {for (final circle in saved) circle.colour: circle.id};
    Circle circle(StarterCircle kind, {bool isMain = false}) {
      return starterCircle(
        kind,
        id: earlier[kind.colour] ?? (earlier[kind.colour] = _newCircleId()),
        name: chosen[kind]!,
        isMain: isMain,
      );
    }

    final kinds = [
      for (final kind in StarterCircle.values)
        if (chosen.containsKey(kind)) kind,
    ];
    final wanted = [for (final kind in kinds) circle(kind)];
    final mainId = earlier[main.colour]!;
    final ids = {for (final c in wanted) c.id};
    // Chosen in an earlier attempt, and not any more.
    final dropped = [
      for (final c in saved)
        if (!ids.contains(c.id)) c,
    ];

    await myCircles.replaceAll([...wanted, ...dropped]);
    for (final c in wanted) {
      await circles.createCircle(account.deviceId, c);
    }
    await circles.setMainCircle(account.deviceId, mainId);
    // Only now: a dropped circle may have been the server's main one.
    for (final c in dropped) {
      final result = await circles.deleteCircle(account.deviceId, c.id);
      if (result != DeleteCircleResult.deleted) {
        throw const Unknown();
      }
    }
    await myCircles.replaceAll([
      for (final kind in kinds) circle(kind, isMain: kind == main),
    ]);
  }
}

String _uuidVersion7() => const Uuid().v7();
