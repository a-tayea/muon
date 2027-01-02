import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/rules/circle_bio.dart';

void main() {
  test('a bio is at most 200 characters as the server counts them', () {
    expect(limitBio('a' * 200), 'a' * 200);
    expect(limitBio('a' * 201), 'a' * 200);
    // One family is five code points, and the server counts each.
    const family = '\u{1F468}\u200D\u{1F469}\u200D\u{1F467}';
    expect(limitBio(family * 50).runes.length, 200);
  });
}
