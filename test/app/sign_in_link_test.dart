import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/app/app_settings.dart';
import 'package:muon/app/hosted_sign_in_gateway.dart';
import 'package:muon/domain/interfaces/google_identity.dart';

/// Any app on the phone can start muon's activity with a link of its choosing.
/// muon signs in with an emailed code or a Google token, never from a link.
///
/// In its own file, because Supabase reads the opening link once per run.
void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();

  test('a link carrying session tokens does not sign in', () async {
    HttpOverrides.global = null;
    final requests = <String>[];
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    server.listen((request) async {
      await utf8.decodeStream(request);
      requests.add(request.uri.path);
      // What the server answers for someone else's valid token.
      request.response
        ..headers.contentType = ContentType.json
        ..write(
          jsonEncode({
            'id': '00000000-0000-0000-0000-000000000002',
            'aud': 'authenticated',
            'app_metadata': <String, Object?>{},
            'user_metadata': <String, Object?>{},
            'created_at': '2027-01-01T12:00:00Z',
          }),
        );
      await request.response.close();
    });

    final link = 'muon://open#access_token=${_token()}'
        '&refresh_token=theirs&expires_in=3600&token_type=bearer';
    final messenger = binding.defaultBinaryMessenger;
    const preferences = MethodChannel('plugins.flutter.io/shared_preferences');
    const links = MethodChannel('com.llfbandit.app_links/messages');
    const laterLinks = EventChannel('com.llfbandit.app_links/events');
    messenger.setMockMethodCallHandler(
      preferences,
      (call) async => call.method == 'getAll' ? <String, Object>{} : true,
    );
    // The link the app was opened with, then the same one while it runs.
    messenger.setMockMethodCallHandler(links, (call) async => link);
    messenger.setMockStreamHandler(
      laterLinks,
      MockStreamHandler.inline(onListen: (_, events) => events.success(link)),
    );
    addTearDown(() {
      messenger.setMockMethodCallHandler(preferences, null);
      messenger.setMockMethodCallHandler(links, null);
      messenger.setMockStreamHandler(laterLinks, null);
    });

    final gateway = HostedSignInGateway(
      settings: AppSettings(
        supabaseUrl: 'http://127.0.0.1:${server.port}',
        supabaseAnonKey: 'sb_publishable_test',
        googleWebClientId: '',
        googleAndroidClientId: '',
      ),
      googleIdentity: _NoGoogle(),
    );
    await gateway.start();
    await Future<void>.delayed(const Duration(seconds: 2));

    expect(gateway.isSignedIn, isFalse);
    expect(requests, isEmpty);
  });
}

/// A token that has not expired.
String _token() {
  String part(Map<String, Object> value) {
    return base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
  }

  final expires = DateTime.now().millisecondsSinceEpoch ~/ 1000 + 3600;
  final header = part({'alg': 'HS256', 'typ': 'JWT'});
  return '$header.${part({'exp': expires, 'sub': 'theirs'})}.signature';
}

class _NoGoogle implements GoogleIdentity {
  @override
  Future<void> prepare() async {}

  @override
  Future<GoogleIdentityOutcome> pickAccount() async {
    return const GoogleIdentityFailed();
  }

  @override
  Future<void> signOut() async {}
}
