import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/rules/photo_metadata.dart';

import '../../helpers/fake_photos.dart';

void main() {
  test('location, comments and anything after the image are removed', () {
    expect(stripJpegMetadata(jpegWithLocation), cleanJpeg);
    expect(String.fromCharCodes(cleanJpeg), isNot(contains('GPS')));
    expect(stripJpegMetadata(cleanJpeg), cleanJpeg);
  });

  test('metadata between two scans is removed too', () {
    final progressive = Uint8List.fromList([
      0xff, 0xd8, //
      0xff, 0xda, 0x00, 0x02, 0x11, //
      0xff, 0xe1, 0x00, 0x03, 0x99, //
      0xff, 0xda, 0x00, 0x02, 0x22, //
      0xff, 0xd9, //
    ]);

    expect(stripJpegMetadata(progressive), [
      0xff, 0xd8, //
      0xff, 0xda, 0x00, 0x02, 0x11, //
      0xff, 0xda, 0x00, 0x02, 0x22, //
      0xff, 0xd9, //
    ]);
  });

  test('anything that cannot be checked is refused', () {
    for (final bad in <List<int>>[
      [],
      [0x89, 0x50, 0x4e, 0x47],
      [0xff, 0xd8, 0xff, 0xe1, 0xff, 0xff, 0x00],
      [0xff, 0xd8, 0x00, 0x00],
      // Cut off before the end.
      [0xff, 0xd8, 0xff, 0xda, 0x00, 0x02, 0x11, 0x22],
    ]) {
      expect(
        () => stripJpegMetadata(Uint8List.fromList(bad)),
        throwsFormatException,
        reason: '$bad',
      );
    }
  });
}
