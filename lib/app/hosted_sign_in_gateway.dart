import 'dart:async';

import 'package:muon/app/app_settings.dart';
import 'package:muon/data/remote/layered_sign_in_gateway.dart';
import 'package:muon/data/remote/start_supabase.dart';
import 'package:muon/data/remote/supabase_auth_repository.dart';
import 'package:muon/domain/interfaces/google_identity.dart';
import 'package:muon/domain/interfaces/sign_in_gateway.dart';

/// Hosted Google + Supabase sign-in. Retries initialize on the next tap.
class HostedSignInGateway implements SignInGateway {
  HostedSignInGateway({
    required this.settings,
    required this.googleIdentity,
  });

  final AppSettings settings;
  final GoogleIdentity googleIdentity;
  LayeredSignInGateway? _inner;
  StreamSubscription<bool>? _innerChanges;
  final StreamController<bool> _changes = StreamController<bool>.broadcast();

  @override
  bool get isSignedIn => _inner?.isSignedIn ?? false;

  @override
  Stream<bool> get signedInChanges => _changes.stream;

  Future<LayeredSignInGateway> _ready() async {
    final existing = _inner;
    if (existing != null) {
      return existing;
    }
    await googleIdentity.prepare();
    final auth = await startSupabase(
      url: settings.supabaseUrl,
      publishableKey: settings.supabaseAnonKey,
    );
    final gateway = LayeredSignInGateway(
      googleIdentity: googleIdentity,
      authRepository: SupabaseAuthRepository(auth),
    );
    _inner = gateway;
    await _innerChanges?.cancel();
    _innerChanges = gateway.signedInChanges.listen(_changes.add);
    _changes.add(gateway.isSignedIn);
    return gateway;
  }

  /// Restores a persisted session at start-up. Failure leaves Welcome open.
  Future<void> start() async {
    try {
      await _ready();
    } catch (_) {
      // Never log the error. It could contain a token or a key.
    }
  }

  @override
  Future<SignInResult> signInWithGoogle() async {
    try {
      final gateway = await _ready();
      return await gateway.signInWithGoogle();
    } catch (_) {
      return SignInResult.failed;
    }
  }

  @override
  Future<void> signOut() async {
    final gateway = _inner;
    if (gateway == null) {
      return;
    }
    await gateway.signOut();
  }
}
