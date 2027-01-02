import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:muon/data/crypto/circle_data_cipher.dart';
import 'package:muon/data/remote/server_call.dart';
import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/circle_repository.dart';
import 'package:muon/domain/interfaces/my_account_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// The server's circle functions. Everything private about a circle is
/// encrypted here, before it is sent. Never logs what it sends or receives.
class SupabaseCircleRepository implements CircleRepository {
  SupabaseCircleRepository(
    this._connect, {
    required this.myAccount,
    this.cipher = const CircleDataCipher(),
    this.timeLimit = const Duration(seconds: 30),
  });

  /// Starts Supabase on first use, so the app also opens offline.
  final Future<SupabaseClient> Function() _connect;

  /// Holds the circle data key.
  final MyAccountRepository myAccount;

  final CircleDataCipher cipher;

  /// How long one request may take.
  final Duration timeLimit;

  @override
  Future<void> createCircle(String deviceId, Circle circle) {
    return _save('create_circle', deviceId, circle);
  }

  @override
  Future<void> updateCircle(String deviceId, Circle circle) {
    return _save('update_circle', deviceId, circle);
  }

  @override
  Future<void> reorderCircles(String deviceId, List<Circle> circles) async {
    if (circles.isEmpty) {
      return;
    }
    final key = await _dataKey();
    await _run('reorder_circles', {
      'p_device_id': deviceId,
      'p_circle_ids': [for (final circle in circles) circle.id],
      'p_private_data': [
        for (final (place, circle) in circles.indexed)
          await _seal(key, circle, sortOrder: place),
      ],
    });
  }

  @override
  Future<DeleteCircleResult> deleteCircle(
    String deviceId,
    String circleId, {
    String? moveTo,
  }) async {
    try {
      await _call('delete_circle', {
        'p_device_id': deviceId,
        'p_circle_id': circleId,
        'p_move_to': ?moveTo,
      });
      return DeleteCircleResult.deleted;
    } on PostgrestException catch (error) {
      return switch (refusalOf(error)) {
        'circle_in_use' => DeleteCircleResult.inUse,
        'circle_is_main' => DeleteCircleResult.isMain,
        // Not on the server for this account, which is what was wanted. This is
        // also the answer when an earlier reply was lost.
        'unknown_circle' => DeleteCircleResult.deleted,
        _ => throw failureOf(error),
      };
    }
  }

  @override
  Future<void> setMainCircle(String deviceId, String circleId) {
    return _run('set_main_circle', {
      'p_device_id': deviceId,
      'p_circle_id': circleId,
    });
  }

  @override
  Future<String> newPhotoName(String deviceId) async {
    final Object? name;
    try {
      name = await _call('new_circle_photo', {'p_device_id': deviceId});
    } on PostgrestException catch (error) {
      throw failureOf(error);
    }
    if (name is! String) {
      throw const Unknown();
    }
    return name;
  }

  @override
  Future<void> uploadPhoto(String name, Uint8List jpeg) {
    return _store((photos) {
      return photos.uploadBinary(
        name,
        jpeg,
        fileOptions: const FileOptions(contentType: 'image/jpeg'),
      );
    });
  }

  @override
  Future<void> setPhoto(String deviceId, String circleId, String name) {
    return _run('set_circle_photo', {
      'p_device_id': deviceId,
      'p_circle_id': circleId,
      'p_photo_path': name,
    });
  }

  @override
  Future<void> removeUnusedPhotos(String deviceId) async {
    final Object? unused;
    try {
      unused = await _call('unused_circle_photos', {'p_device_id': deviceId});
    } on PostgrestException catch (error) {
      throw failureOf(error);
    }
    if (unused is! List) {
      throw const Unknown();
    }
    final names = [...unused.whereType<String>()];
    if (names.isNotEmpty) {
      await _store((photos) => photos.remove(names));
    }
  }

  /// One request to the private bucket that holds the photos.
  Future<void> _store(
    Future<Object?> Function(StorageFileApi photos) request,
  ) async {
    Future<Object?> run() async {
      final client = await _connect();
      return request(client.storage.from('avatars'));
    }

    try {
      await run().timeout(timeLimit);
    } on IOException {
      throw const Offline();
    } on TimeoutException {
      throw const Offline();
    } on AuthRetryableFetchException {
      throw const Offline();
    } catch (_) {
      // Never keep the original text. It can name a path.
      throw const Unknown();
    }
  }

  Future<void> _save(String function, String deviceId, Circle circle) async {
    final key = await _dataKey();
    await _run(function, {
      'p_device_id': deviceId,
      'p_circle_id': circle.id,
      'p_private_data': await _seal(key, circle, sortOrder: circle.sortOrder),
      'p_bio': circle.bio,
      'p_photo_public': circle.photoPublic,
      'p_show_phone': circle.showPhone,
      'p_show_last_seen': circle.showLastSeen,
      'p_show_typing': circle.showTyping,
      'p_show_read_receipts': circle.showReadReceipts,
      'p_show_hold_until': circle.showHoldUntil,
      'p_allow_voice': circle.allowVoice,
      'p_allow_image': circle.allowImage,
      'p_allow_file': circle.allowFile,
    });
  }

  Future<String> _seal(
    Uint8List key,
    Circle circle, {
    required int sortOrder,
  }) async {
    final sealed = await cipher.seal(
      key: key,
      circleId: circle.id,
      data: CircleData(
        name: circle.name,
        colour: circle.colour,
        icon: circle.icon,
        sortOrder: sortOrder,
        autoDownloadImages: circle.autoDownloadImages,
        autoDownloadFiles: circle.autoDownloadFiles,
      ),
    );
    return bytea(sealed);
  }

  Future<Uint8List> _dataKey() async {
    try {
      final keys = await myAccount.readKeys();
      if (keys != null) {
        return keys.circleDataKey;
      }
    } catch (_) {
      throw const Unknown();
    }
    throw const Unknown();
  }

  /// Runs a function whose every refusal is a failure.
  Future<void> _run(String function, Map<String, Object?> params) async {
    try {
      await _call(function, params);
    } on PostgrestException catch (error) {
      throw failureOf(error);
    }
  }

  Future<Object?> _call(String function, Map<String, Object?> params) {
    return callServer(_connect, function, params, timeLimit: timeLimit);
  }
}
