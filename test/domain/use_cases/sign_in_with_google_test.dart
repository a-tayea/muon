import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/auth_repository.dart';
import 'package:muon/domain/interfaces/google_identity.dart';
import 'package:muon/domain/interfaces/sign_in_gateway.dart';
import 'package:muon/domain/use_cases/sign_in_with_google.dart';

void main() {
  test('success exchanges the Google ID token', () async {
    final google = _FakeGoogleIdentity(
      outcome: const GoogleIdentityTokens(
        idToken: 'id-token',
        accessToken: 'access-token',
      ),
    );
    final auth = _FakeAuthRepository();
    final signIn = SignInWithGoogle(
      googleIdentity: google,
      authRepository: auth,
    );

    expect(await signIn(), SignInResult.success);
    expect(auth.idToken, 'id-token');
    expect(auth.accessToken, 'access-token');
  });

  test('a cancelled picker does not call Auth', () async {
    final google = _FakeGoogleIdentity(
      outcome: const GoogleIdentityCancelled(),
    );
    final auth = _FakeAuthRepository();
    final signIn = SignInWithGoogle(
      googleIdentity: google,
      authRepository: auth,
    );

    expect(await signIn(), SignInResult.cancelled);
    expect(auth.idToken, isNull);
  });

  test('a failed Google pick does not call Auth', () async {
    final google = _FakeGoogleIdentity(outcome: const GoogleIdentityFailed());
    final auth = _FakeAuthRepository();
    final signIn = SignInWithGoogle(
      googleIdentity: google,
      authRepository: auth,
    );

    expect(await signIn(), SignInResult.failed);
    expect(auth.idToken, isNull);
  });

  test('an Auth failure is a failed sign-in and hides the token', () async {
    final google = _FakeGoogleIdentity(
      outcome: const GoogleIdentityTokens(idToken: 'secret-id-token'),
    );
    final auth = _FakeAuthRepository()..fail = true;
    final signIn = SignInWithGoogle(
      googleIdentity: google,
      authRepository: auth,
    );

    expect(await signIn(), SignInResult.failed);
    expect(google.signOutCalls, 1);
    expect(
      const GoogleIdentityTokens(idToken: 'secret-id-token').toString(),
      isNot(contains('secret-id-token')),
    );
  });
}

class _FakeGoogleIdentity implements GoogleIdentity {
  _FakeGoogleIdentity({required this.outcome});

  final GoogleIdentityOutcome outcome;
  int signOutCalls = 0;

  @override
  Future<void> prepare() async {}

  @override
  Future<GoogleIdentityOutcome> pickAccount() async => outcome;

  @override
  Future<void> signOut() async {
    signOutCalls++;
  }
}

class _FakeAuthRepository implements AuthRepository {
  String? idToken;
  String? accessToken;
  bool fail = false;
  bool signedIn = false;

  @override
  bool get isSignedIn => signedIn;

  @override
  Stream<bool> get signedInChanges => const Stream.empty();

  @override
  Future<void> signInWithGoogleTokens({
    required String idToken,
    String? accessToken,
  }) async {
    if (fail) {
      throw const Unknown();
    }
    this.idToken = idToken;
    this.accessToken = accessToken;
    signedIn = true;
  }

  @override
  Future<void> sendEmailCode(String email) async {}

  @override
  Future<void> verifyEmailCode({
    required String email,
    required String code,
  }) async {}

  @override
  Future<void> signOut() async {
    signedIn = false;
  }
}
