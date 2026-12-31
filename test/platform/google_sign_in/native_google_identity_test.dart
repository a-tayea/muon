import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:muon/platform/google_sign_in/native_google_identity.dart';

void main() {
  test('only a user cancel returns quietly', () {
    expect(
      googleSignInIsQuietCancel(GoogleSignInExceptionCode.canceled),
      isTrue,
    );
    expect(
      googleSignInIsQuietCancel(GoogleSignInExceptionCode.interrupted),
      isFalse,
    );
    expect(
      googleSignInIsQuietCancel(GoogleSignInExceptionCode.unknownError),
      isFalse,
    );
  });
}
