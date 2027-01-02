import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/design/strings.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/domain/failures.dart';

/// Saving a circle's photo: whether it is under way, and what went wrong.
typedef CirclePhotoStatus = ({bool saving, String? error});

final circlePhotoProvider = NotifierProvider.autoDispose
    .family<CirclePhoto, CirclePhotoStatus, String>(CirclePhoto.new);

class CirclePhoto extends Notifier<CirclePhotoStatus> {
  CirclePhoto(this.circleId);

  final String circleId;

  /// The picture chooser is open. A second one cannot be.
  bool _picking = false;

  @override
  CirclePhotoStatus build() => (saving: false, error: null);

  /// The picture the user chose, or null if they chose none.
  Future<Uint8List?> pick() async {
    if (_picking) {
      return null;
    }
    _picking = true;
    state = (saving: false, error: null);
    try {
      return await ref.read(photoSourceProvider).pick();
    } catch (_) {
      if (ref.mounted) {
        state = (saving: false, error: Strings.photoNotOpened);
      }
      return null;
    } finally {
      _picking = false;
    }
  }

  Future<void> save(Uint8List png) async {
    final change = ref.read(changeCirclePhotoProvider);
    // Kept while it runs, so that leaving the screen and coming back shows it.
    final keep = ref.keepAlive();
    state = (saving: true, error: null);
    String? error;
    try {
      await change(circleId, png);
    } on Offline {
      error = Strings.noConnection;
    } catch (_) {
      error = Strings.photoNotChanged;
    }
    if (ref.mounted) {
      state = (saving: false, error: error);
    }
    keep.close();
  }
}
