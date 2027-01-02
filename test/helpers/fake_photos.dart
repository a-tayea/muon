import 'dart:typed_data';

import 'package:muon/domain/interfaces/photos.dart';

class FakePhotoSource implements PhotoSource {
  /// What the user chooses. Null is closing the picker.
  Uint8List? picked;

  int picks = 0;

  /// The chooser stays open until this ends.
  Future<void>? open;

  @override
  Future<Uint8List?> pick() async {
    picks++;
    await open;
    return picked;
  }
}

/// A JPEG as an encoder could make it, with EXIF that names a place.
final jpegWithLocation = Uint8List.fromList([
  0xff, 0xd8, //
  0xff, 0xe0, 0x00, 0x04, 0x4a, 0x46, // APP0, JFIF
  0xff, 0xe1, 0x00, 0x09, 0x45, 0x78, 0x69, 0x66, 0x47, 0x50, 0x53, // EXIF GPS
  0xff, 0xfe, 0x00, 0x03, 0x68, // comment
  0xff, 0xdb, 0x00, 0x03, 0x07, // tables
  0xff, 0xda, 0x00, 0x03, 0x01, // scan
  0x11, 0xff, 0x00, 0xff, 0xd0, 0x22, // image data
  0xff, 0xd9, //
  0x47, 0x50, 0x53, // appended after the image
]);

/// The same without what describes the picture.
final cleanJpeg = Uint8List.fromList([
  0xff, 0xd8, //
  0xff, 0xe0, 0x00, 0x04, 0x4a, 0x46, //
  0xff, 0xdb, 0x00, 0x03, 0x07, //
  0xff, 0xda, 0x00, 0x03, 0x01, //
  0x11, 0xff, 0x00, 0xff, 0xd0, 0x22, //
  0xff, 0xd9, //
]);

class FakePhotoEncoder implements PhotoEncoder {
  Uint8List? given;

  /// Returned for any picture.
  Uint8List result = jpegWithLocation;

  @override
  Future<Uint8List> jpeg(Uint8List png) async {
    given = png;
    return result;
  }
}

class FakePhotoFiles implements PhotoFiles {
  final Map<String, Uint8List> saved = {};

  @override
  Future<String> save(String name, Uint8List bytes) async {
    saved['photos/$name'] = bytes;
    return 'photos/$name';
  }

  @override
  Future<void> delete(String path) async {
    saved.remove(path);
  }
}
