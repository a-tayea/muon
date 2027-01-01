/// Supabase Auth session. Implemented in `data/remote`.
abstract class AuthRepository {
  bool get isSignedIn;

  Stream<bool> get signedInChanges;

  /// Exchanges a Google ID token for a Supabase session.
  ///
  /// Throws a [Failure] on error. Never includes tokens in the failure.
  Future<void> signInWithGoogleTokens({
    required String idToken,
    String? accessToken,
  });

  /// Emails a six-digit code to [email]. A new address gets a new user.
  ///
  /// Throws [RateLimited] while the server's waiting time runs, [NotAllowed]
  /// for an address it refuses, [Offline], or [Unknown].
  Future<void> sendEmailCode(String email);

  /// Signs in with the code sent to [email].
  ///
  /// Throws [NotAllowed] for a wrong, old or used code, [RateLimited],
  /// [Offline], or [Unknown]. Never includes the address or the code.
  Future<void> verifyEmailCode({
    required String email,
    required String code,
  });

  Future<void> signOut();
}
