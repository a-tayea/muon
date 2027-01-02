import 'dart:typed_data';

import 'package:flutter_image_compress/flutter_image_compress.dart';

import 'package:muon/domain/interfaces/photos.dart';

/// A profile photo as a JPEG of at most 512 by 512, which is a few tens of KB.
class CompressPhotoEncoder implements PhotoEncoder {
  const CompressPhotoEncoder();

  @override
  Future<Uint8List> jpeg(Uint8List png) {
    return FlutterImageCompress.compressWithList(
      png,
      minWidth: 512,
      minHeight: 512,
      quality: 80,
      format: CompressFormat.jpeg,
      keepExif: false,
    );
  }
}
