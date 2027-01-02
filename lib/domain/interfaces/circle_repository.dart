import 'dart:typed_data';

import 'package:muon/domain/entities/circle.dart';

/// The server's answer to deleting a circle.
enum DeleteCircleResult {
  deleted,

  /// A contact or a group is still in the circle.
  inUse,

  /// Another circle has to be made the main one first.
  isMain,
}

/// The server's circle functions. Implemented in `data/remote`.
///
/// A circle's name, colour, icon, order and auto-download choices leave the
/// phone only encrypted. Its photo, mode and main mark are not set by creating
/// or editing it.
///
/// Calls throw [Offline], [NotAllowed] or [Unknown].
abstract class CircleRepository {
  /// The first circle of an account becomes its main circle. Creating the same
  /// circle again changes nothing, so a lost reply can be retried.
  Future<void> createCircle(String deviceId, Circle circle);

  Future<void> updateCircle(String deviceId, Circle circle);

  /// Saves [circles], which are all of them, in their new order. Each one's
  /// `sortOrder` is taken from its place in the list.
  Future<void> reorderCircles(String deviceId, List<Circle> circles);

  /// With [moveTo], the circle's people and groups go there in the same step.
  /// Without it, a circle that holds any is not deleted.
  Future<DeleteCircleResult> deleteCircle(
    String deviceId,
    String circleId, {
    String? moveTo,
  });

  Future<void> setMainCircle(String deviceId, String circleId);

  /// A name for one upload. The server refuses any other, so that trying a
  /// name cannot tell whether someone's photo is there.
  Future<String> newPhotoName(String deviceId);

  /// Uploads a photo under a name from [newPhotoName].
  Future<void> uploadPhoto(String name, Uint8List jpeg);

  /// Shows an uploaded photo on a circle.
  Future<void> setPhoto(String deviceId, String circleId, String name);

  /// Removes the account's uploaded photos that no circle shows.
  Future<void> removeUnusedPhotos(String deviceId);
}
