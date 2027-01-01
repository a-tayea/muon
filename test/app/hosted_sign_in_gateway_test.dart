import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/app/app_settings.dart';
import 'package:muon/app/hosted_sign_in_gateway.dart';
import 'package:muon/domain/interfaces/google_identity.dart';

/// The real gateway and the real Supabase start-up, which the screen tests
/// replace. The server runs on this computer.
void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();

  test('the first start reaches the server, and so does a second', () async {
    // The test binding refuses real requests until this is cleared.
    HttpOverrides.global = null;
    // Supabase keeps its session in Android's preferences.
    const preferences = MethodChannel('plugins.flutter.io/shared_preferences');
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      preferences,
      (call) async => call.method == 'getAll' ? <String, Object>{} : true,
    );
    addTearDown(
      () => binding.defaultBinaryMessenger.setMockMethodCallHandler(
        preferences,
        null,
      ),
    );
    final paths = <String>[];
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    server.listen((request) async {
      await utf8.decodeStream(request);
      paths.add(request.uri.path);
      request.response
        ..headers.contentType = ContentType.json
        ..write('{}');
      await request.response.close();
    });
    final settings = AppSettings(
      supabaseUrl: 'http://127.0.0.1:${server.port}',
      supabaseAnonKey: 'sb_publishable_test',
      googleWebClientId: '',
      googleAndroidClientId: '',
    );

    // Start-up, as `wiring` does it.
    final gateway = HostedSignInGateway(
      settings: settings,
      googleIdentity: _NoGoogle(),
    );
    await gateway.start();
    await gateway.sendEmailCode('person@example.com');

    // A retry from the background handler or the "Try again" screen.
    final again = HostedSignInGateway(
      settings: settings,
      googleIdentity: _NoGoogle(),
    );
    await again.sendEmailCode('person@example.com');

    expect(paths, ['/auth/v1/otp', '/auth/v1/otp']);
  });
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
