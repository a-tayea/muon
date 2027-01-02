import 'dart:typed_data';

/// Lets the user choose a picture on the phone. Implemented in
/// `platform/media`.
abstract class PhotoSource {
  /// The chosen picture as it was stored, which may say where it was taken.
  /// Null if nothing was chosen.
  Future<Uint8List?> pick();
}

/// Implemented in `platform/media`.
abstract class PhotoEncoder {
  /// A small JPEG of a square PNG.
  Future<Uint8List> jpeg(Uint8List png);
}

/// Pictures kept in the app's private folder, so they show offline.
/// Implemented in `platform/media`.
abstract class PhotoFiles {
  /// Returns where it was saved.
  Future<String> save(String name, Uint8List bytes);

  /// Nothing happens if there is no such file.
  Future<void> delete(String path);
}
