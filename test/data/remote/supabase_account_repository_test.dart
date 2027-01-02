import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:muon/data/remote/supabase_account_repository.dart';
import 'package:muon/domain/entities/key_packages.dart';
import 'package:muon/domain/entities/my_profile.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// The replies are the ones the Data API sends, served on this computer.
void main() {
  const userId = '00000000-0000-4000-8000-000000000001';
  late HttpServer server;
  late SupabaseClient client;
  late SupabaseAccountRepository repository;
  late List<({String path, Map<String, dynamic> body})> requests;
  late int status;
  late Object? reply;

  /// While set, the server answers nothing.
  Completer<void>? stall;

  setUp(() async {
    requests = [];
    stall = null;
    status = 200;
    reply = null;
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      final body = await utf8.decodeStream(request);
      final signingIn = request.uri.path == '/auth/v1/verify';
      if (!signingIn) {
        requests.add((
          path: request.uri.path,
          body: jsonDecode(body) as Map<String, dynamic>,
        ));
      }
      await stall?.future;
      request.response
        ..statusCode = signingIn ? 200 : status
        ..headers.contentType = ContentType.json
        ..write(jsonEncode(signingIn ? _session(userId) : reply));
      await request.response.close();
    });
    client = SupabaseClient(
      'http://127.0.0.1:${server.port}',
      'publishable',
      authOptions: const AuthClientOptions(
        autoRefreshToken: false,
        authFlowType: AuthFlowType.implicit,
      ),
    );
    repository = SupabaseAccountRepository(() async => client);
  });

  tearDown(() async {
    await client.dispose();
    await server.close(force: true);
  });

  void refuse(String message, {String? details}) {
    status = 400;
    reply = {'code': 'P0001', 'message': message, 'details': details};
  }

  Future<CreateAccountResult> create() {
    return repository.createAccount(
      username: 'ahmed',
      displayName: 'Ahmed',
      timeZone: 'Africa/Cairo',
      identityPublicKey: Uint8List.fromList([0, 15, 255]),
      deviceId: 'device',
      appVersion: '1.0.0',
    );
  }

  test('the signed-in account is the session user', () async {
    expect(await repository.signedInAccountId(), isNull);

    await client.auth.verifyOTP(
      email: 'person@example.com',
      token: '123456',
      type: OtpType.email,
    );

    expect(await repository.signedInAccountId(), userId);
  });

  test('the phone asks how it stands', () async {
    for (final (answer, standing) in [
      ('no_account', PhoneStanding.noAccount),
      ('active', PhoneStanding.active),
      ('not_active', PhoneStanding.notActive),
    ]) {
      reply = answer;

      expect(await repository.phoneStanding('device'), standing);
    }
    expect(requests.last.path, '/rest/v1/rpc/phone_status');
    expect(requests.last.body, {'p_device_id': 'device'});

    reply = 'something else';
    await expectLater(
      repository.phoneStanding(null),
      throwsA(const Unknown()),
    );
  });

  test('creating an account sends the public key as bytes', () async {
    reply = userId;

    expect(await create(), CreateAccountResult.created);

    expect(requests.single.path, '/rest/v1/rpc/create_account');
    expect(requests.single.body, {
      'p_username': 'ahmed',
      'p_display_name': 'Ahmed',
      'p_time_zone': 'Africa/Cairo',
      'p_identity_key': r'\x000fff',
      'p_device_id': 'device',
      'p_app_version': '1.0.0',
      'p_phone': null,
    });
  });

  for (final (message, result) in [
    ('username_taken', CreateAccountResult.usernameTaken),
    ('invalid_username', CreateAccountResult.usernameInvalid),
    ('account_exists', CreateAccountResult.accountExists),
  ]) {
    test('$message is an answer, not a failure', () async {
      refuse(message);

      expect(await create(), result);
    });
  }

  test('a phone that is not active is not allowed', () async {
    refuse('device_not_active');

    await expectLater(
      repository.keyPackageStatus('device'),
      throwsA(const NotAllowed()),
    );
  });

  // The server checks the phone before the account, so this phone is the
  // account's own. Reading it as "another phone" would discard its keys.
  test('a suspended account is not mistaken for another phone', () async {
    refuse('account_not_active');

    await expectLater(
      repository.keyPackageStatus('device'),
      throwsA(const Unknown()),
    );
  });

  test('a rate limit carries the time to try again', () async {
    refuse('rate_limited', details: '2027-01-01T13:00:00Z');

    await expectLater(
      repository.keyPackageStatus('device'),
      throwsA(RateLimited(DateTime.utc(2027, 1, 1, 13))),
    );
  });

  test('too many username tries carry the time to try again', () async {
    refuse('rate_limited', details: '2027-01-01T13:00:00Z');

    await expectLater(
      create(),
      throwsA(RateLimited(DateTime.utc(2027, 1, 1, 13))),
    );
  });

  test('any other refusal is unknown', () async {
    refuse('invalid_time_zone');

    await expectLater(create(), throwsA(const Unknown()));
  });

  test('a server that cannot be reached means offline', () async {
    await server.close(force: true);

    await expectLater(create(), throwsA(const Offline()));
  });

  test('a request that never returns ends as offline', () async {
    final hold = stall = Completer<void>();
    addTearDown(hold.complete);
    final impatient = SupabaseAccountRepository(
      () async => client,
      timeLimit: const Duration(milliseconds: 200),
    );

    await expectLater(
      impatient.keyPackageStatus('device'),
      throwsA(const Offline()),
    );
  });

  test('a connection that never starts ends too', () async {
    final impatient = SupabaseAccountRepository(
      () => Completer<SupabaseClient>().future,
      timeLimit: const Duration(milliseconds: 50),
    );

    await expectLater(
      impatient.keyPackageStatus('device'),
      throwsA(const Offline()),
    );
    await expectLater(
      impatient.signedInAccountId(),
      throwsA(const Unknown()),
    );
  });

  test('the key package status is read', () async {
    reply = {'single_use': 7, 'has_last_resort': true};

    final read = await repository.keyPackageStatus('device');

    expect(read.singleUse, 7);
    expect(read.hasLastResort, isTrue);
    expect(requests.single.path, '/rest/v1/rpc/key_package_status');
    expect(requests.single.body, {'p_device_id': 'device'});
  });

  test('publishing sends every package as bytes', () async {
    await repository.publishKeyPackages(
      'device',
      NewKeyPackages(
        singleUse: [
          Uint8List.fromList([1]),
          Uint8List.fromList([2]),
        ],
        lastResort: Uint8List.fromList([3]),
      ),
    );

    expect(requests.single.path, '/rest/v1/rpc/publish_key_packages');
    expect(requests.single.body, {
      'p_device_id': 'device',
      'p_packages': [r'\x01', r'\x02'],
      'p_last_resort': r'\x03',
    });
  });

  const profileReply = {
    'username': 'ahmed',
    'username_changed_at': '2027-01-02T12:00:00+00:00',
    'display_name': 'Ahmed',
    'phone': null,
    'open_messaging': true,
  };

  test('only what is changed is sent, and the profile is read', () async {
    reply = profileReply;

    final profile = await repository.updateProfile(
      'device',
      openMessaging: true,
    );

    expect(requests.single.path, '/rest/v1/rpc/update_profile');
    expect(requests.single.body, {
      'p_device_id': 'device',
      'p_open_messaging': true,
    });
    expect(
      profile,
      MyProfile(
        username: 'ahmed',
        usernameChangedAt: DateTime.utc(2027, 1, 2, 12),
        displayName: 'Ahmed',
        openMessaging: true,
      ),
    );
  });

  test('a username change reads each answer', () async {
    reply = profileReply;
    expect(
      await repository.changeUsername('device', 'ahmed'),
      isA<UsernameChanged>(),
    );
    expect(requests.single.body, {
      'p_device_id': 'device',
      'p_username': 'ahmed',
    });

    refuse('username_taken');
    expect(
      await repository.changeUsername('device', 'x'),
      isA<UsernameTaken>(),
    );
    refuse('invalid_username');
    expect(
      await repository.changeUsername('device', 'x'),
      isA<UsernameNotValid>(),
    );
    refuse('username_change_too_soon', details: '2027-04-02T12:00:00Z');
    final tooSoon = await repository.changeUsername('device', 'x');
    expect((tooSoon as UsernameTooSoon).nextAt, DateTime.utc(2027, 4, 2, 12));
    refuse('rate_limited', details: '2027-01-02T13:00:00Z');
    await expectLater(
      repository.changeUsername('device', 'x'),
      throwsA(RateLimited(DateTime.utc(2027, 1, 2, 13))),
    );
  });
}

Map<String, Object?> _session(String userId) {
  String part(Map<String, Object?> json) {
    return base64Url.encode(utf8.encode(jsonEncode(json))).replaceAll('=', '');
  }

  final expires = DateTime.now().add(const Duration(hours: 1));
  return {
    'access_token': [
      part({'alg': 'HS256', 'typ': 'JWT'}),
      part({'sub': userId, 'exp': expires.millisecondsSinceEpoch ~/ 1000}),
      'signature',
    ].join('.'),
    'token_type': 'bearer',
    'expires_in': 3600,
    'refresh_token': 'refresh',
    'user': {
      'id': userId,
      'aud': 'authenticated',
      'app_metadata': <String, Object?>{},
      'user_metadata': <String, Object?>{},
      'created_at': DateTime.now().toIso8601String(),
    },
  };
}
