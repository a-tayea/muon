import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:muon/data/crypto/circle_data_cipher.dart';
import 'package:muon/data/remote/supabase_circle_repository.dart';
import 'package:muon/domain/entities/account_keys.dart';
import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/mode.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/circle_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helpers/fake_account.dart';

/// The replies are the ones the Data API sends, served on this computer.
void main() {
  const cipher = CircleDataCipher();
  const circleId = '01890000-0000-7000-8000-000000000001';
  const otherId = '01890000-0000-7000-8000-000000000002';
  final dataKey = Uint8List.fromList(List<int>.generate(32, (i) => 100 + i));

  late HttpServer server;
  late SupabaseClient client;
  late SupabaseCircleRepository repository;
  late FakeMyAccountRepository myAccount;
  late List<({String path, String text})> requests;
  late int status;
  late Object? reply;

  setUp(() async {
    requests = [];
    status = 200;
    reply = null;
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      final body = await utf8.decodeStream(request);
      requests.add((path: request.uri.path, text: body));
      request.response
        ..statusCode = status
        ..headers.contentType = ContentType.json
        // Storage answers a removal with the list of what it removed.
        ..write(jsonEncode(request.method == 'DELETE' ? <Object>[] : reply));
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
    myAccount = FakeMyAccountRepository()
      ..keys = AccountKeys(
        identityPrivateKey: [1],
        identityPublicKey: [2],
        circleDataKey: dataKey,
      );
    repository = SupabaseCircleRepository(
      () async => client,
      myAccount: myAccount,
    );
  });

  tearDown(() async {
    await client.dispose();
    await server.close(force: true);
  });

  void refuse(String message) {
    status = 400;
    reply = {'code': 'P0001', 'message': message};
  }

  Circle circle({
    String id = circleId,
    String name = 'Quiet Confidants',
    String? bio = 'At home',
  }) {
    return Circle(
      id: id,
      name: name,
      colour: 'violet',
      icon: 'moon',
      sortOrder: 7,
      isMain: true,
      bio: bio,
      photoPath: 'somebody-elses/photo',
      photoPublic: true,
      showPhone: false,
      showLastSeen: true,
      showTyping: false,
      showReadReceipts: true,
      showHoldUntil: false,
      allowVoice: false,
      allowImage: true,
      allowFile: false,
      autoDownloadImages: true,
      autoDownloadFiles: false,
      mode: Mode.quiet,
    );
  }

  Map<String, dynamic> onlyBody() {
    return jsonDecode(requests.single.text) as Map<String, dynamic>;
  }

  /// The name, as it is and as it would look encoded.
  void expectNoReadablePart(String text, String name) {
    final bytes = utf8.encode(name);
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    for (final form in [name, hex, base64.encode(bytes)]) {
      expect(text.toLowerCase(), isNot(contains(form.toLowerCase())));
    }
    for (final other in ['violet', 'moon', 'sort_order', 'auto_download']) {
      expect(text, isNot(contains(other)));
    }
  }

  Future<CircleData> open(Object? sealed, {String id = circleId}) {
    final hex = sealed! as String;
    expect(hex, startsWith(r'\x'));
    return cipher.open(
      key: dataKey,
      circleId: id,
      sealed: Uint8List.fromList([
        for (var i = 2; i < hex.length; i += 2)
          int.parse(hex.substring(i, i + 2), radix: 16),
      ]),
    );
  }

  const privatePart = CircleData(
    name: 'Quiet Confidants',
    colour: 'violet',
    icon: 'moon',
    sortOrder: 7,
    autoDownloadImages: true,
    autoDownloadFiles: false,
  );

  for (final (function, send) in [
    (
      'create_circle',
      (SupabaseCircleRepository r, Circle c) => r.createCircle('device', c),
    ),
    (
      'update_circle',
      (SupabaseCircleRepository r, Circle c) => r.updateCircle('device', c),
    ),
  ]) {
    test('$function sends the name only encrypted', () async {
      await send(repository, circle());

      expect(requests.single.path, '/rest/v1/rpc/$function');
      expectNoReadablePart(requests.single.text, 'Quiet Confidants');

      final body = onlyBody();
      expect(await open(body.remove('p_private_data')), privatePart);
      // Nothing else is sent: no photo path, main mark or mode.
      expect(body, {
        'p_device_id': 'device',
        'p_circle_id': circleId,
        'p_bio': 'At home',
        'p_photo_public': true,
        'p_show_phone': false,
        'p_show_last_seen': true,
        'p_show_typing': false,
        'p_show_read_receipts': true,
        'p_show_hold_until': false,
        'p_allow_voice': false,
        'p_allow_image': true,
        'p_allow_file': false,
      });
    });
  }

  test('reordering numbers the circles and sends them encrypted', () async {
    await repository.reorderCircles('device', [
      circle(id: otherId, name: 'Night Owls'),
      circle(),
    ]);

    expect(requests.single.path, '/rest/v1/rpc/reorder_circles');
    expectNoReadablePart(requests.single.text, 'Night Owls');
    expectNoReadablePart(requests.single.text, 'Quiet Confidants');

    final body = onlyBody();
    expect(body['p_device_id'], 'device');
    expect(body['p_circle_ids'], [otherId, circleId]);
    final sealed = body['p_private_data'] as List<dynamic>;
    final first = await open(sealed[0], id: otherId);
    final second = await open(sealed[1]);
    expect((first.name, first.sortOrder), ('Night Owls', 0));
    expect((second.name, second.sortOrder), ('Quiet Confidants', 1));
  });

  test('reordering nothing sends nothing', () async {
    await repository.reorderCircles('device', []);

    expect(requests, isEmpty);
  });

  test('without the circle key nothing is sent', () async {
    myAccount.keys = null;

    for (final call in [
      () => repository.createCircle('device', circle()),
      () => repository.updateCircle('device', circle()),
      () => repository.reorderCircles('device', [circle()]),
    ]) {
      await expectLater(call(), throwsA(const Unknown()));
    }
    expect(requests, isEmpty);
  });

  test('deleting sends the circle ID', () async {
    expect(
      await repository.deleteCircle('device', circleId),
      DeleteCircleResult.deleted,
    );

    expect(requests.single.path, '/rest/v1/rpc/delete_circle');
    expect(onlyBody(), {'p_device_id': 'device', 'p_circle_id': circleId});
  });

  test('deleting with a move also sends where to', () async {
    await repository.deleteCircle('device', circleId, moveTo: otherId);

    expect(onlyBody(), {
      'p_device_id': 'device',
      'p_circle_id': circleId,
      'p_move_to': otherId,
    });
  });

  for (final (refusal, result) in [
    ('circle_in_use', DeleteCircleResult.inUse),
    ('circle_is_main', DeleteCircleResult.isMain),
    // A retry after a lost reply, so the circle is gone.
    ('unknown_circle', DeleteCircleResult.deleted),
  ]) {
    test('a delete refused with $refusal is $result', () async {
      refuse(refusal);

      expect(await repository.deleteCircle('device', circleId), result);
    });
  }

  test('choosing the main circle sends the circle ID', () async {
    await repository.setMainCircle('device', circleId);

    expect(requests.single.path, '/rest/v1/rpc/set_main_circle');
    expect(onlyBody(), {'p_device_id': 'device', 'p_circle_id': circleId});
  });

  test('a phone that is not active is not allowed', () async {
    refuse('device_not_active');

    for (final call in [
      () => repository.createCircle('device', circle()),
      () => repository.updateCircle('device', circle()),
      () => repository.reorderCircles('device', [circle()]),
      () => repository.deleteCircle('device', circleId),
      () => repository.setMainCircle('device', circleId),
    ]) {
      await expectLater(call(), throwsA(const NotAllowed()));
    }
  });

  test('another refusal is an unknown failure without its text', () async {
    refuse('unknown_circle');

    await expectLater(
      repository.setMainCircle('device', circleId),
      throwsA(const Unknown()),
    );
  });

  test('an unreachable server is being offline', () async {
    await server.close(force: true);

    await expectLater(
      repository.createCircle('device', circle()),
      throwsA(const Offline()),
    );
  });

  group('photos', () {
    test('are uploaded to the private avatars bucket', () async {
      reply = {'Key': 'avatars/a.jpg'};

      await repository.uploadPhoto('a.jpg', Uint8List.fromList([9]));

      expect(requests.single.path, '/storage/v1/object/avatars/a.jpg');
    });

    test('get their name from the server', () async {
      reply = 'b.jpg';

      expect(await repository.newPhotoName('device-1'), 'b.jpg');

      expect(requests.single.path, '/rest/v1/rpc/new_circle_photo');
      expect(jsonDecode(requests.single.text), {'p_device_id': 'device-1'});
    });

    test('are set on a circle', () async {
      await repository.setPhoto('device-1', circleId, 'a.jpg');

      expect(requests.single.path, '/rest/v1/rpc/set_circle_photo');
      expect(jsonDecode(requests.single.text), {
        'p_device_id': 'device-1',
        'p_circle_id': circleId,
        'p_photo_path': 'a.jpg',
      });
    });

    test('that the server lists as unused are removed', () async {
      reply = <Object>['old.jpg'];

      await repository.removeUnusedPhotos('device-1');

      expect(requests.map((r) => r.path), [
        '/rest/v1/rpc/unused_circle_photos',
        '/storage/v1/object/avatars',
      ]);
      expect(jsonDecode(requests.last.text), {
        'prefixes': ['old.jpg'],
      });
    });

    test('are not removed when none are unused', () async {
      reply = <Object>[];

      await repository.removeUnusedPhotos('device-1');

      expect(requests, hasLength(1));
    });

    test('refused by storage give a failure without its text', () async {
      status = 403;
      reply = {'statusCode': '403', 'message': 'row-level security'};

      await expectLater(
        repository.uploadPhoto('a.jpg', Uint8List(1)),
        throwsA(const Unknown()),
      );
    });
  });
}
