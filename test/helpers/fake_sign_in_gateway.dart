import 'dart:async';

import 'package:muon/domain/interfaces/sign_in_gateway.dart';

/// Test double for Welcome, routing and sign-in outcomes.
class FakeSignInGateway implements SignInGateway {
  FakeSignInGateway({
    this.signedIn = false,
    this.nextResult = SignInResult.success,
  });

  bool signedIn;
  SignInResult nextResult;
  int signInCalls = 0;
  int signOutCalls = 0;
  Completer<SignInResult>? hold;

  final StreamController<bool> _changes = StreamController<bool>.broadcast();

  @override
  bool get isSignedIn => signedIn;

  @override
  Stream<bool> get signedInChanges => _changes.stream;

  @override
  Future<SignInResult> signInWithGoogle() async {
    signInCalls++;
    final pending = hold;
    final result = pending == null ? nextResult : await pending.future;
    if (result == SignInResult.success) {
      signedIn = true;
      _changes.add(true);
    }
    return result;
  }

  @override
  Future<void> signOut() async {
    signOutCalls++;
    signedIn = false;
    _changes.add(false);
  }

  Future<void> close() => _changes.close();
}
