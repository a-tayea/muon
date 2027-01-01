/// Outcome of tapping Google on the Welcome screen.
enum SignInResult {
  success,
  cancelled,
  failed,
}

/// Sign-in as the screens see it. Google and Supabase stay behind this.
abstract class SignInGateway {
  bool get isSignedIn;

  Stream<bool> get signedInChanges;

  Future<SignInResult> signInWithGoogle();

  /// Emails a six-digit code. Throws the failures named on
  /// `AuthRepository.sendEmailCode`.
  Future<void> sendEmailCode(String email);

  /// Signs in with an emailed code. Throws the failures named on
  /// `AuthRepository.verifyEmailCode`.
  Future<void> verifyEmailCode({
    required String email,
    required String code,
  });

  Future<void> signOut();
}
