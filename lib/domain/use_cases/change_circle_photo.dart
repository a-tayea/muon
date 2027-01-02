import 'dart:typed_data';

import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/domain/interfaces/circle_repository.dart';
import 'package:muon/domain/interfaces/my_account_repository.dart';
import 'package:muon/domain/interfaces/my_circles_repository.dart';
import 'package:muon/domain/interfaces/photos.dart';
import 'package:muon/domain/rules/photo_metadata.dart';
import 'package:muon/domain/use_cases/sync_circles.dart';

/// Puts a new photo on a circle: shrinks it, removes what describes it, uploads
/// it under a new name from the server, and keeps a copy on the phone.
///
/// It needs a connection, because a photo is not sent later.
class ChangeCirclePhoto {
  const ChangeCirclePhoto({
    required this.accounts,
    required this.myAccount,
    required this.circles,
    required this.myCircles,
    required this.sync,
    required this.encoder,
    required this.files,
  });

  final AccountRepository accounts;
  final MyAccountRepository myAccount;
  final CircleRepository circles;
  final MyCirclesRepository myCircles;
  final SyncCircles sync;
  final PhotoEncoder encoder;
  final PhotoFiles files;

  /// [png] is the part of the picture the user chose.
  ///
  /// Throws [Offline], [NotAllowed], [RateLimited] or [Unknown] when it could
  /// not be finished. Calling again is safe.
  Future<void> call(String circleId, Uint8List png) async {
    final Uint8List jpeg;
    try {
      jpeg = stripJpegMetadata(await encoder.jpeg(png));
    } catch (_) {
      throw const Unknown();
    }
    // What is on the phone is sent first, so the server has the circle. No
    // other run may be in progress: one could remove the new photo as unused.
    await sync.sendThen(() async {
      final account = await myAccount.read();
      if (account == null ||
          account.phoneState != PhoneState.active ||
          await accounts.signedInAccountId() != account.accountId) {
        throw const NotAllowed();
      }
      // Uploads that were never put on a circle go first. Too many of them
      // would stop every later upload.
      await _removeUnused(account.deviceId);
      final name = await circles.newPhotoName(account.deviceId);
      await circles.uploadPhoto(name, jpeg);
      await circles.setPhoto(account.deviceId, circleId, name);

      String? before;
      final String local;
      try {
        local = await files.save(name, jpeg);
        await myCircles.edit(circleId, (circle) {
          before = circle.photoLocalPath;
          return circle.copyWith(photoPath: name, photoLocalPath: local);
        });
      } catch (_) {
        throw const Unknown();
      }

      // Tidying up. What is left behind is found again next time.
      try {
        final old = before;
        if (old != null && old != local) {
          await files.delete(old);
        }
      } catch (_) {}
      await _removeUnused(account.deviceId);
    });
  }

  Future<void> _removeUnused(String deviceId) async {
    try {
      await circles.removeUnusedPhotos(deviceId);
    } catch (_) {}
  }
}
