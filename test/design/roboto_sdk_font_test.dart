import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'roboto_fonts.dart';

void main() {
  test('goldens load the Roboto files shipped by the Flutter SDK', () async {
    final dir = materialFontsDirectory();
    expect(dir, isNotNull, reason: 'Roboto ships with the Flutter SDK');

    for (final name in robotoSdkFontFiles) {
      final file = robotoSdkFontFile(dir!, name);
      expect(
        file.existsSync(),
        isTrue,
        reason: '$name is the filename in the pinned Flutter SDK',
      );
      final bytes = await file.readAsBytes();
      expect(bytes, isNotEmpty);

      if (!Platform.isWindows) {
        expect(
          file.uri.pathSegments.last,
          name,
          reason: 'Linux must open the case-sensitive SDK filename',
        );
      }
    }
  });
}
