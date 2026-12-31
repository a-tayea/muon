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

  Future<void> signOut();
}
