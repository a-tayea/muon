import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/rules/email_sign_in.dart';

void main() {
  test('a code has six digits and a new one waits a minute', () {
    expect(emailCodeLength, 6);
    expect(emailCodeWait, const Duration(seconds: 60));
  });

  test('plausible addresses are accepted', () {
    for (final email in [
      'a@b.co',
      'first.last+tag@sub.example.org',
      'Person@Example.COM',
    ]) {
      expect(isPlausibleEmail(email), isTrue, reason: email);
    }
  });

  test('text that cannot be an address is refused', () {
    for (final email in [
      '',
      'person',
      'person@',
      '@example.com',
      'person@example',
      'per son@example.com',
      'a@@example.com',
    ]) {
      expect(isPlausibleEmail(email), isFalse, reason: email);
    }
  });
}
