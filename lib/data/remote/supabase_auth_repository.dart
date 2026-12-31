import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase Auth. Lives only in `data/remote`. Never logs tokens.
class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client);

  final GoTrueClient _client;

  @override
  bool get isSignedIn => _client.currentSession != null;

  @override
  Stream<bool> get signedInChanges {
    return _client.onAuthStateChange.map((state) => state.session != null);
  }

  @override
  Future<void> signInWithGoogleTokens({
    required String idToken,
    String? accessToken,
  }) async {
    try {
      final response = await _client.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: accessToken,
      );
      if (response.session == null) {
        throw const Unknown();
      }
    } on Failure {
      rethrow;
    } catch (_) {
      throw const Unknown();
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _client.signOut();
    } catch (_) {
      throw const Unknown();
    }
  }
}
