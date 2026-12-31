import 'package:google_sign_in/google_sign_in.dart' hide GoogleIdentity;
import 'package:muon/domain/interfaces/google_identity.dart';

const _googleScopes = ['email', 'profile', 'openid'];

/// Native Google account picker. Lives only in `platform`.
class NativeGoogleIdentity implements GoogleIdentity {
  NativeGoogleIdentity({
    required this.serverClientId,
    GoogleSignIn? googleSignIn,
  }) : _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  final String serverClientId;
  final GoogleSignIn _googleSignIn;
  Future<void>? _ready;

  @override
  Future<void> prepare() {
    return _ready ??= _initialize();
  }

  Future<void> _initialize() async {
    if (serverClientId.isEmpty) {
      return;
    }
    try {
      await _googleSignIn.initialize(serverClientId: serverClientId);
    } catch (_) {
      _ready = null;
      rethrow;
    }
  }

  @override
  Future<GoogleIdentityOutcome> pickAccount() async {
    try {
      await prepare();
      if (serverClientId.isEmpty) {
        return const GoogleIdentityFailed();
      }
      try {
        await _googleSignIn.signOut();
      } catch (_) {
        // A leftover Google session must not block the picker.
      }
      final account = await _googleSignIn.authenticate(
        scopeHint: _googleScopes,
      );
      final idToken = account.authentication.idToken;
      if (idToken == null || idToken.isEmpty) {
        await signOut();
        return const GoogleIdentityFailed();
      }
      final authorization =
          await account.authorizationClient.authorizationForScopes(
                _googleScopes,
              ) ??
              await account.authorizationClient.authorizeScopes(_googleScopes);
      return GoogleIdentityTokens(
        idToken: idToken,
        accessToken: authorization.accessToken,
      );
    } on GoogleSignInException catch (error) {
      if (_isQuietCancel(error.code)) {
        return const GoogleIdentityCancelled();
      }
      await signOut();
      return const GoogleIdentityFailed();
    } catch (_) {
      await signOut();
      return const GoogleIdentityFailed();
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await prepare();
      await _googleSignIn.signOut();
    } catch (_) {
      // Session sign-out still continues in the gateway.
    }
  }
}

bool googleSignInIsQuietCancel(GoogleSignInExceptionCode code) {
  return _isQuietCancel(code);
}

bool _isQuietCancel(GoogleSignInExceptionCode code) {
  return code == GoogleSignInExceptionCode.canceled;
}
