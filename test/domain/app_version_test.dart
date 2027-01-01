import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/app_version.dart';

void main() {
  test('the app version sent to the server is the one in pubspec.yaml', () {
    final line = File('pubspec.yaml')
        .readAsLinesSync()
        .firstWhere((line) => line.startsWith('version:'));

    expect(appVersion, line.split(':')[1].trim().split('+').first);
  });
}
