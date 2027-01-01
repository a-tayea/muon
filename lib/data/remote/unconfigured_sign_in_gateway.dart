import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/sign_in_gateway.dart';

/// Used when hosted settings are empty. Welcome still opens.
class UnconfiguredSignInGateway implements SignInGateway {
  const UnconfiguredSignInGateway();

  @override
  bool get isSignedIn => false;

  @override
  Stream<bool> get signedInChanges => const Stream.empty();

  @override
  Future<SignInResult> signInWithGoogle() async => SignInResult.failed;

  @override
  Future<void> sendEmailCode(String email) async => throw const Unknown();

  @override
  Future<void> verifyEmailCode({
    required String email,
    required String code,
  }) async {
    throw const Unknown();
  }

  @override
  Future<void> signOut() async {}
}
