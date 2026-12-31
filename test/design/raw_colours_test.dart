import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('raw colour values live only in lib/design/colours.dart', () {
    final violations = <String>[];
    final dartFiles = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));

    for (final file in dartFiles) {
      final path = file.path.replaceAll('\\', '/');
      if (path.endsWith('lib/design/colours.dart')) {
        continue;
      }
      final source = file.readAsStringSync();
      if (_rawColour.hasMatch(source)) {
        violations.add(path);
      }
    }

    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}

final _rawColour = RegExp(
  r'Color\(0x|Color\.from|Colors\.|CupertinoColors\.|0xFF[0-9A-Fa-f]{6}',
);
