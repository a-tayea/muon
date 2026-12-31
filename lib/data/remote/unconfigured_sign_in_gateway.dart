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
  Future<void> signOut() async {}
}
