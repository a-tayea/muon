import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/rules/account_names.dart';
import 'package:muon/domain/rules/account_time_zone.dart';

void main() {
  test('a username is 3 to 24 of a to z, numbers and _', () {
    for (final name in ['abc', 'a_1', '___', 'a' * 24]) {
      expect(isWellFormedUsername(name), isTrue, reason: name);
    }
    for (final name in [
      '',
      'ab',
      'a' * 25,
      'ahmed.t',
      'Ahmed',
      'ah med',
      ' ahmed',
      'ahmed\n',
      'éhmed',
    ]) {
      expect(isWellFormedUsername(name), isFalse, reason: '"$name"');
    }
  });

  test('a display name is 1 to 50 characters, counted as the server does', () {
    expect(checkDisplayName(''), DisplayNameProblem.missing);
    expect(checkDisplayName('A'), isNull);
    expect(checkDisplayName('a' * 50), isNull);
    expect(checkDisplayName('a' * 51), DisplayNameProblem.tooLong);
    // One code point each, two UTF-16 units each.
    expect(checkDisplayName('😀' * 50), isNull);
    expect(checkDisplayName('😀' * 51), DisplayNameProblem.tooLong);
  });

  test('a named zone is kept', () {
    for (final name in ['Africa/Cairo', 'America/Argentina/Salta', 'UTC']) {
      expect(accountTimeZone(name), name);
    }
  });

  test('a name the server refuses becomes UTC', () {
    for (final name in [
      '',
      'GMT+02:00',
      'GMT-05:00',
      'Etc/GMT+3',
      'GMT0',
      'Etc/GMT0',
      '+02:00',
      '-0500',
      // Also on the server's list of refused names.
      'EST',
      'MST',
      'HST',
      'Factory',
      'localtime',
      'posixrules',
      'posix/Africa/Cairo',
      'right/UTC',
    ]) {
      expect(accountTimeZone(name), 'UTC', reason: '"$name"');
    }
  });
}
