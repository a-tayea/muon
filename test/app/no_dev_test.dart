import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('lib/dev is gone and nothing refers to it', () {
    expect(Directory('lib/dev').existsSync(), isFalse);

    final dartFiles = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));
    final testFiles = Directory('test')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));

    for (final file in [...dartFiles, ...testFiles]) {
      if (file.path.endsWith('no_dev_test.dart')) {
        continue;
      }
      final source = file.readAsStringSync();
      expect(source.contains('package:muon/dev/'), isFalse, reason: file.path);
      expect(source.contains('lib/dev/'), isFalse, reason: file.path);
    }
  });
}
