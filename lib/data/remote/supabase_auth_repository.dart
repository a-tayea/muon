import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/auth_repository.dart';
import 'package:muon/domain/rules/email_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase Auth. Lives only in `data/remote`. Never logs tokens.
class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client, {this._now = DateTime.now});

  final GoTrueClient _client;
  final DateTime Function() _now;

  @override
  bool get isSignedIn => _client.currentSession != null;

  @override
  Stream<bool> get signedInChanges {
    // A refresh that could not reach the server arrives as an error. The
    // session is kept, so nothing changed.
    return _client.onAuthStateChange
        .handleError((Object _) {})
        .map((state) => state.session != null);
  }

  @override
  Future<void> signInWithGoogleTokens({
    required String idToken,
    String? accessToken,
  }) async {
    try {
      final response = await _client.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: accessToken,
      );
      if (response.session == null) {
        throw const Unknown();
      }
    } on Failure {
      rethrow;
    } catch (_) {
      throw const Unknown();
    }
  }

  @override
  Future<void> sendEmailCode(String email) async {
    try {
      await _client.signInWithOtp(email: email);
    } catch (error) {
      throw _emailFailure(error);
    }
  }

  @override
  Future<void> verifyEmailCode({
    required String email,
    required String code,
  }) async {
    try {
      final response = await _client.verifyOTP(
        email: email,
        token: code,
        type: OtpType.email,
      );
      if (response.session == null) {
        throw const Unknown();
      }
    } catch (error) {
      throw _emailFailure(error);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      // This phone's session only. Others stay signed in.
      await _client.signOut(scope: SignOutScope.local);
    } catch (_) {
      // The session is removed before the server is told, so without a
      // connection this phone is signed out all the same.
      if (_client.currentSession != null) {
        throw const Unknown();
      }
    }
  }

  /// The error's text is read for the waiting time only, and never kept: it can
  /// name the address.
  Failure _emailFailure(Object error) {
    if (error is Failure) {
      return error;
    }
    if (error is AuthRetryableFetchException) {
      // No status means the server was never reached.
      return error.statusCode == null ? const Offline() : const Unknown();
    }
    if (error is! AuthException) {
      return const Unknown();
    }
    if (error.statusCode == '429') {
      final seconds = _waitSeconds.firstMatch(error.message)?.group(1);
      return RateLimited(
        _now().add(
          seconds == null
              ? emailCodeWait
              : Duration(seconds: int.parse(seconds)),
        ),
      );
    }
    if (_refusedCodes.contains(error.code)) {
      return const NotAllowed();
    }
    return const Unknown();
  }
}

/// "For security purposes, you can only request this after 42 seconds."
final _waitSeconds = RegExp(r'after (\d{1,6}) seconds?');

/// Supabase answers `otp_expired` for a wrong code as well as an old one.
const _refusedCodes = {
  'otp_expired',
  'otp_disabled',
  'signup_disabled',
  'email_provider_disabled',
  'email_address_invalid',
  'email_address_not_authorized',
  'validation_failed',
};
