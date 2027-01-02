import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/circle_repository.dart';
import 'package:muon/domain/rules/starter_circles.dart';
import 'package:muon/domain/use_cases/delete_circle.dart';
import 'package:muon/domain/use_cases/sync_circles.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_circles.dart';
import '../../helpers/fake_photos.dart';

void main() {
  late FakeAccountRepository accounts;
  late FakeMyAccountRepository account;
  late FakeCircleRepository server;
  late FakeMyCirclesRepository phone;
  late SyncCircles sync;
  late DeleteCircle delete;
  late FakePhotoFiles files;

  setUp(() {
    accounts = FakeAccountRepository();
    account = FakeMyAccountRepository()..account = testAccount();
    server = FakeCircleRepository();
    phone = FakeMyCirclesRepository()
      ..circles = [
        starterCircle(
          StarterCircle.family,
          id: 'f',
          name: 'Family',
          isMain: true,
        ),
        starterCircle(StarterCircle.work, id: 'w', name: 'Work'),
      ];
    sync = SyncCircles(
      accounts: accounts,
      myAccount: account,
      circles: server,
      myCircles: phone,
    );
    files = FakePhotoFiles();
    delete = DeleteCircle(
      accounts: accounts,
      myAccount: account,
      circles: server,
      myCircles: phone,
      sync: sync,
      files: files,
    );
  });

  List<String> saved() => [for (final circle in phone.circles) circle.name];

  test('deletes on the server and the phone, and moves what it held', () async {
    phone.members['w'] = [(accountId: 'a', name: 'Hana', username: 'hana')];

    final result = await delete('w', moveTo: 'f');

    expect(result, DeleteCircleResult.deleted);
    expect(server.movedTo, 'f');
    expect(server.names, ['Family']);
    expect(saved(), ['Family']);
    expect(phone.members['f'], hasLength(1));
  });

  test('the photo of a deleted circle is deleted with it', () async {
    server
      ..photos['w.jpg'] = Uint8List(1)
      ..photoOf['w'] = 'w.jpg';
    files.saved['photos/w.jpg'] = Uint8List(1);
    phone.circles = [
      phone.circles.first,
      phone.circles.last.copyWith(
        photoPath: 'w.jpg',
        photoLocalPath: 'photos/w.jpg',
      ),
    ];

    await delete('w', moveTo: 'f');

    expect(files.saved, isEmpty);
    expect(server.photos, isEmpty);
  });

  test('a photo that cannot be removed yet does not undo the delete', () async {
    server.failures['remove unused'] = const Offline();
    phone.circles = [
      phone.circles.first,
      phone.circles.last.copyWith(photoPath: 'w.jpg'),
    ];

    expect(await delete('w'), DeleteCircleResult.deleted);
    expect(saved(), ['Family']);
  });

  test('without a connection the circle stays', () async {
    server.failures['delete Work'] = const Offline();

    await expectLater(delete('w'), throwsA(const Offline()));

    expect(saved(), ['Family', 'Work']);
  });

  test('a circle the server keeps stays on the phone', () async {
    final result = await delete('f');

    expect(result, DeleteCircleResult.isMain);
    expect(saved(), ['Family', 'Work']);
  });

  test(
    'waits for a run in progress, so that it cannot bring the circle back',
    () async {
      final gate = Completer<void>();
      var held = true;
      server.beforeAnswer = () async {
        if (held) {
          held = false;
          await gate.future;
        }
      };
      final running = sync();
      await pumpEventQueue();

      final deleting = delete('w');
      final after = sync();
      await pumpEventQueue();

      expect(server.calls, ['create Family']);

      gate.complete();
      await Future.wait([running, deleting, after]);

      expect(server.names, ['Family']);
      expect(saved(), ['Family']);
      expect(server.calls.sublist(server.calls.indexOf('delete Work') + 1), [
        'create Family',
        'update Family',
        'main Family',
      ]);
    },
  );

  test('is refused without an active account', () async {
    for (final missing in [
      null,
      testAccount(phoneState: PhoneState.signedOut),
    ]) {
      account.account = missing;
      await expectLater(delete('w'), throwsA(const NotAllowed()));
    }
    account.account = testAccount();
    accounts.signedIn = null;
    await expectLater(delete('w'), throwsA(const NotAllowed()));

    expect(server.calls, isEmpty);
    expect(saved(), ['Family', 'Work']);
  });
}
