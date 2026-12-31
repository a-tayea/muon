/// Result of the native Google account picker.
sealed class GoogleIdentityOutcome {
  const GoogleIdentityOutcome();
}

/// Google returned tokens. [toString] never includes them.
final class GoogleIdentityTokens extends GoogleIdentityOutcome {
  const GoogleIdentityTokens({
    required this.idToken,
    this.accessToken,
  });

  final String idToken;
  final String? accessToken;

  @override
  String toString() => 'GoogleIdentityTokens';
}

/// The user closed the account picker. Not an error.
final class GoogleIdentityCancelled extends GoogleIdentityOutcome {
  const GoogleIdentityCancelled();

  @override
  String toString() => 'GoogleIdentityCancelled';
}

/// Google sign-in failed. The reason stays out of logs and the UI.
final class GoogleIdentityFailed extends GoogleIdentityOutcome {
  const GoogleIdentityFailed();

  @override
  String toString() => 'GoogleIdentityFailed';
}

/// Native Google account picker. Implemented in `platform`.
abstract class GoogleIdentity {
  Future<void> prepare();

  Future<GoogleIdentityOutcome> pickAccount();

  Future<void> signOut();
}
