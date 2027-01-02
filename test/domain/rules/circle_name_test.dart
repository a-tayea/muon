import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/rules/circle_name.dart';

CircleNameProblem? check(String name) {
  return checkCircleName(name, length: name.characters.length);
}

void main() {
  test('1 to 30 characters are a name', () {
    expect(check('a'), isNull);
    expect(check('a' * 30), isNull);
    expect(check(''), CircleNameProblem.missing);
    expect(check('a' * 31), CircleNameProblem.tooLong);
  });

  test('an emoji is one character, however it is built', () {
    for (final emoji in ['😀', '❤️', '👍🏽', '👨‍👩‍👧‍👦']) {
      expect(check(emoji * 30), isNull, reason: emoji);
      expect(check(emoji * 31), CircleNameProblem.tooLong, reason: emoji);
    }
  });

  test('marks piled on a few letters are too long to store', () {
    expect(check('a${'\u0301' * 400}'), CircleNameProblem.tooLong);
  });
}
