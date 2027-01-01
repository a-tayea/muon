import 'package:muon/domain/interfaces/auth_repository.dart';
import 'package:muon/domain/interfaces/google_identity.dart';
import 'package:muon/domain/interfaces/sign_in_gateway.dart';
import 'package:muon/domain/use_cases/sign_in_with_google.dart';

/// [SignInGateway] that uses the Google and Auth interfaces.
class LayeredSignInGateway implements SignInGateway {
  LayeredSignInGateway({
    required GoogleIdentity googleIdentity,
    required this.authRepository,
  }) : _signInWithGoogle = SignInWithGoogle(
          googleIdentity: googleIdentity,
          authRepository: authRepository,
        ),
        _googleIdentity = googleIdentity;

  final AuthRepository authRepository;
  final GoogleIdentity _googleIdentity;
  final SignInWithGoogle _signInWithGoogle;

  @override
  bool get isSignedIn => authRepository.isSignedIn;

  @override
  Stream<bool> get signedInChanges => authRepository.signedInChanges;

  @override
  Future<SignInResult> signInWithGoogle() => _signInWithGoogle();

  @override
  Future<void> sendEmailCode(String email) {
    return authRepository.sendEmailCode(email);
  }

  @override
  Future<void> verifyEmailCode({
    required String email,
    required String code,
  }) {
    return authRepository.verifyEmailCode(email: email, code: code);
  }

  @override
  Future<void> signOut() async {
    try {
      await _googleIdentity.signOut();
    } catch (_) {
      // Google sign-out must not keep the Supabase session.
    }
    await authRepository.signOut();
  }
}
