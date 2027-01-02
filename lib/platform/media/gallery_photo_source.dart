import 'dart:io';
import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/photos.dart';
import 'package:path_provider/path_provider.dart';

/// Android's picture chooser. Needs no permission.
class GalleryPhotoSource implements PhotoSource {
  const GalleryPhotoSource();

  @override
  Future<Uint8List?> pick() async {
    try {
      final chosen = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        requestFullMetadata: false,
      );
      if (chosen == null) {
        return null;
      }
      try {
        return await chosen.readAsBytes();
      } finally {
        await _removeCopy(chosen.path);
      }
    } catch (_) {
      // The error could name the file.
      throw const Unknown();
    }
  }

  /// The picker leaves a copy in the cache, location and all. Only that copy is
  /// removed, never the user's own picture.
  Future<void> _removeCopy(String path) async {
    try {
      final cache = await getTemporaryDirectory();
      if (path.startsWith('${cache.path}${Platform.pathSeparator}')) {
        await File(path).delete();
      }
    } catch (_) {
      // Android clears the cache itself.
    }
  }
}
