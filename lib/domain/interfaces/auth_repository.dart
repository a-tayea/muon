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

  Future<void> signOut();
}
