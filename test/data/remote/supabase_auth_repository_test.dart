import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:muon/data/remote/supabase_auth_repository.dart';
import 'package:muon/domain/failures.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// The replies are the ones Supabase Auth sends, served on this computer.
void main() {
  final now = DateTime.utc(2027, 1, 1, 12);
  late HttpServer server;
  late GoTrueClient client;
  late SupabaseAuthRepository repository;
  late List<
    ({String path, Map<String, String> query, Map<String, dynamic> body})
  > requests;
  late int status;
  late Map<String, Object?> reply;

  setUp(() async {
    requests = [];
    status = 200;
    reply = {};
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      final body = await utf8.decodeStream(request);
      requests.add((
        path: request.uri.path,
        query: request.uri.queryParameters,
        body: body.isEmpty
            ? <String, dynamic>{}
            : jsonDecode(body) as Map<String, dynamic>,
      ));
      request.response
        ..statusCode = status
        ..headers.contentType = ContentType.json
        ..write(jsonEncode(reply));
      await request.response.close();
    });
    client = GoTrueClient(
      url: 'http://127.0.0.1:${server.port}',
      autoRefreshToken: false,
      asyncStorage: _MemoryStorage(),
    );
    repository = SupabaseAuthRepository(client, now: () => now);
  });

  tearDown(() async {
    client.dispose();
    await server.close(force: true);
  });

  void fail(int code, String errorCode, String message) {
    status = code;
    reply = {'code': code, 'error_code': errorCode, 'msg': message};
  }

  Future<void> send() => repository.sendEmailCode('person@example.com');

  Future<void> verify() {
    return repository.verifyEmailCode(
      email: 'person@example.com',
      code: '123456',
    );
  }

  test('sending asks for a code and allows a new account', () async {
    await send();

    expect(requests.single.path, '/otp');
    expect(requests.single.body['email'], 'person@example.com');
    expect(requests.single.body['create_user'], isTrue);
    expect(repository.isSignedIn, isFalse);
  });

  test('the right code signs in', () async {
    reply = {
      'access_token': _token(now),
      'token_type': 'bearer',
      'expires_in': 3600,
      'refresh_token': 'refresh',
      'user': {
        'id': '00000000-0000-0000-0000-000000000001',
        'aud': 'authenticated',
        'app_metadata': <String, Object?>{},
        'user_metadata': <String, Object?>{},
        'created_at': now.toIso8601String(),
      },
    };

    await verify();

    expect(requests.single.path, '/verify');
    expect(requests.single.body['email'], 'person@example.com');
    expect(requests.single.body['token'], '123456');
    expect(requests.single.body['type'], 'email');
    expect(repository.isSignedIn, isTrue);
  });

  test('a wrong or old code is not allowed', () async {
    fail(403, 'otp_expired', 'Token has expired or is invalid');

    await expectLater(verify(), throwsA(const NotAllowed()));
    expect(repository.isSignedIn, isFalse);
  });

  test('a reply without a session does not sign in', () async {
    await expectLater(verify(), throwsA(const Unknown()));
  });

  test('asking too soon gives the time the server names', () async {
    fail(
      429,
      'over_email_send_rate_limit',
      'For security purposes, you can only request this after 42 seconds.',
    );

    await expectLater(
      send(),
      throwsA(RateLimited(now.add(const Duration(seconds: 42)))),
    );
  });

  test('a limit without a time waits the usual minute', () async {
    fail(429, 'over_email_send_rate_limit', 'email rate limit exceeded');

    await expectLater(
      send(),
      throwsA(RateLimited(now.add(const Duration(seconds: 60)))),
    );
  });

  test('too many code tries are rate limited', () async {
    fail(429, 'over_request_rate_limit', 'Request rate limit reached');

    await expectLater(verify(), throwsA(isA<RateLimited>()));
  });

  test('an address the server refuses is not allowed', () async {
    for (final (code, errorCode) in [
      (400, 'email_address_not_authorized'),
      (400, 'email_address_invalid'),
      (400, 'validation_failed'),
      (422, 'signup_disabled'),
    ]) {
      fail(code, errorCode, 'refused');
      await expectLater(
        send(),
        throwsA(const NotAllowed()),
        reason: errorCode,
      );
    }
  });

  test('a server error is unknown, not offline', () async {
    fail(500, 'unexpected_failure', 'Error sending magic link email');

    await expectLater(send(), throwsA(const Unknown()));
  });

  Future<void> signIn() {
    reply = {
      'access_token': _token(DateTime.now()),
      'token_type': 'bearer',
      'expires_in': 3600,
      'refresh_token': 'refresh',
      'user': {
        'id': 'test',
        'aud': 'authenticated',
        'app_metadata': <String, Object?>{},
        'user_metadata': <String, Object?>{},
        'created_at': '2027-01-01T12:00:00Z',
      },
    };
    return verify();
  }

  test('signing out ends this phone\'s session only', () async {
    await signIn();
    status = 204;
    reply = {};

    await repository.signOut();

    expect(repository.isSignedIn, isFalse);
    expect(requests.last.path, '/logout');
    expect(requests.last.query, {'scope': 'local'});
  });

  test('signing out without a connection still signs out', () async {
    await signIn();
    await server.close(force: true);

    await repository.signOut();

    expect(repository.isSignedIn, isFalse);
  });

  test('a session the server no longer accepts signs out', () async {
    await signIn();
    final changes = <bool>[];
    final subscription = repository.signedInChanges.listen(changes.add);
    fail(400, 'refresh_token_not_found', 'Invalid Refresh Token');

    await expectLater(client.refreshSession(), throwsA(isA<AuthException>()));
    await pumpEventQueue();

    expect(repository.isSignedIn, isFalse);
    expect(changes.last, isFalse);
    await subscription.cancel();
  });

  test('an expired session without a connection stays signed in', () async {
    await signIn();
    final errors = <Object>[];
    final changes = <bool>[];
    final subscription = repository.signedInChanges.listen(
      changes.add,
      onError: errors.add,
    );
    await server.close(force: true);

    await expectLater(client.refreshSession(), throwsA(isA<AuthException>()));
    await pumpEventQueue();

    expect(repository.isSignedIn, isTrue);
    expect(changes, isNot(contains(false)));
    expect(errors, isEmpty);
    await subscription.cancel();
  });

  test('no connection is offline', () async {
    await server.close(force: true);

    await expectLater(send(), throwsA(const Offline()));
    await expectLater(verify(), throwsA(const Offline()));
  });
}

String _token(DateTime now) {
  String part(Map<String, Object> value) {
    return base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
  }

  final expires = now.millisecondsSinceEpoch ~/ 1000 + 3600;
  final header = part({'alg': 'HS256', 'typ': 'JWT'});
  final payload = part({'exp': expires, 'sub': 'test'});
  return '$header.$payload.signature';
}

class _MemoryStorage extends GotrueAsyncStorage {
  final Map<String, String> _values = {};

  @override
  Future<String?> getItem({required String key}) async => _values[key];

  @override
  Future<void> removeItem({required String key}) async => _values.remove(key);

  @override
  Future<void> setItem({required String key, required String value}) async {
    _values[key] = value;
  }
}
