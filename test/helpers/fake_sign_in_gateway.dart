import 'dart:async';

import 'package:muon/domain/failures.dart';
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

  /// Every address a code was asked for.
  final List<String> codeRequests = [];

  /// Every address and code that was tried.
  final List<({String email, String code})> codeTries = [];

  /// The only code that signs in.
  String correctCode = '123456';

  /// Thrown by the next calls while set.
  Failure? sendFailure;
  Failure? verifyFailure;
  Completer<void>? holdSend;
  Completer<void>? holdVerify;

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
  Future<void> sendEmailCode(String email) async {
    codeRequests.add(email);
    await holdSend?.future;
    final failure = sendFailure;
    if (failure != null) {
      throw failure;
    }
  }

  @override
  Future<void> verifyEmailCode({
    required String email,
    required String code,
  }) async {
    codeTries.add((email: email, code: code));
    await holdVerify?.future;
    final failure = verifyFailure;
    if (failure != null) {
      throw failure;
    }
    if (code != correctCode) {
      throw const NotAllowed();
    }
    signedIn = true;
    _changes.add(true);
  }

  @override
  Future<void> signOut() async {
    signOutCalls++;
    signedIn = false;
    _changes.add(false);
  }

  Future<void> close() => _changes.close();
}
