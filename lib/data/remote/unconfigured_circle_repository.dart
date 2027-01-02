import 'dart:typed_data';

import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/circle_repository.dart';

/// Used when the build has no Supabase settings.
class UnconfiguredCircleRepository implements CircleRepository {
  const UnconfiguredCircleRepository();

  @override
  Future<void> createCircle(String deviceId, Circle circle) async {
    throw const Unknown();
  }

  @override
  Future<void> updateCircle(String deviceId, Circle circle) async {
    throw const Unknown();
  }

  @override
  Future<void> reorderCircles(String deviceId, List<Circle> circles) async {
    throw const Unknown();
  }

  @override
  Future<DeleteCircleResult> deleteCircle(
    String deviceId,
    String circleId, {
    String? moveTo,
  }) async {
    throw const Unknown();
  }

  @override
  Future<void> setMainCircle(String deviceId, String circleId) async {
    throw const Unknown();
  }

  @override
  Future<String> newPhotoName(String deviceId) async {
    throw const Unknown();
  }

  @override
  Future<void> uploadPhoto(String name, Uint8List jpeg) async {
    throw const Unknown();
  }

  @override
  Future<void> setPhoto(String deviceId, String circleId, String name) async {
    throw const Unknown();
  }

  @override
  Future<void> removeUnusedPhotos(String deviceId) async {
    throw const Unknown();
  }
}
