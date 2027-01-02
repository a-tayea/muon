import 'dart:typed_data';

/// A JPEG without anything that describes the picture or where it was taken:
/// EXIF and its location, XMP, colour profiles, comments, and whatever was added
/// after the image. Only the plain JFIF header stays beside the image itself.
///
/// Throws [FormatException] if [jpeg] is not a whole JPEG, so nothing that
/// could not be checked is ever sent.
Uint8List stripJpegMetadata(Uint8List jpeg) {
  const bad = FormatException('not a JPEG');
  if (jpeg.length < 4 || jpeg[0] != 0xff || jpeg[1] != 0xd8) {
    throw bad;
  }
  final out = BytesBuilder()..add(const [0xff, 0xd8]);
  var at = 2;
  while (at + 1 < jpeg.length) {
    if (jpeg[at] != 0xff) {
      throw bad;
    }
    final marker = jpeg[at + 1];
    // Padding before a marker.
    if (marker == 0xff) {
      at++;
      continue;
    }
    // The end of the image. Anything after it is left behind.
    if (marker == 0xd9) {
      out.add(const [0xff, 0xd9]);
      return out.takeBytes();
    }
    if (at + 3 >= jpeg.length) {
      throw bad;
    }
    final end = at + 2 + (jpeg[at + 2] << 8 | jpeg[at + 3]);
    if (end < at + 4 || end > jpeg.length) {
      throw bad;
    }
    // APP0 is JFIF. APP1 to APP15 and COM describe the picture.
    final describes = (marker >= 0xe1 && marker <= 0xef) || marker == 0xfe;
    if (!describes) {
      out.add(Uint8List.sublistView(jpeg, at, end));
    }
    at = end;
    // After the start of a scan comes image data, up to the next marker. A
    // 0xff in it is followed by 0 or by a restart marker.
    if (marker == 0xda) {
      final from = at;
      while (at + 1 < jpeg.length &&
          !(jpeg[at] == 0xff &&
              jpeg[at + 1] != 0 &&
              (jpeg[at + 1] < 0xd0 || jpeg[at + 1] > 0xd7))) {
        at++;
      }
      out.add(Uint8List.sublistView(jpeg, from, at));
    }
  }
  throw bad;
}
