import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/auth_repository.dart';
import 'package:muon/domain/interfaces/google_identity.dart';
import 'package:muon/domain/interfaces/sign_in_gateway.dart';

/// Native Google picker, then a Supabase ID-token exchange.
class SignInWithGoogle {
  const SignInWithGoogle({
    required this.googleIdentity,
    required this.authRepository,
  });

  final GoogleIdentity googleIdentity;
  final AuthRepository authRepository;

  Future<SignInResult> call() async {
    final outcome = await googleIdentity.pickAccount();
    switch (outcome) {
      case GoogleIdentityCancelled():
        return SignInResult.cancelled;
      case GoogleIdentityFailed():
        return SignInResult.failed;
      case GoogleIdentityTokens(:final idToken, :final accessToken):
        if (idToken.isEmpty) {
          await _clearGoogle();
          return SignInResult.failed;
        }
        try {
          await authRepository.signInWithGoogleTokens(
            idToken: idToken,
            accessToken: accessToken,
          );
          return SignInResult.success;
        } on Failure {
          await _clearGoogle();
          return SignInResult.failed;
        } catch (_) {
          await _clearGoogle();
          return SignInResult.failed;
        }
    }
  }

  Future<void> _clearGoogle() async {
    try {
      await googleIdentity.signOut();
    } catch (_) {
      // The next tap signs Google out again before the picker.
    }
  }
}
