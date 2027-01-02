import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/starter_circles.dart';
import 'package:muon/domain/use_cases/sync_circles.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_circles.dart';

void main() {
  late FakeAccountRepository accounts;
  late FakeMyAccountRepository account;
  late FakeCircleRepository server;
  late FakeMyCirclesRepository phone;
  late SyncCircles sync;

  setUp(() {
    accounts = FakeAccountRepository();
    account = FakeMyAccountRepository()..account = testAccount();
    server = FakeCircleRepository();
    phone = FakeMyCirclesRepository();
    sync = SyncCircles(
      accounts: accounts,
      myAccount: account,
      circles: server,
      myCircles: phone,
    );
  });

  Circle family({String name = 'Family', bool isMain = true}) {
    return starterCircle(
      StarterCircle.family,
      id: 'f',
      name: name,
      isMain: isMain,
    );
  }

  Circle friends({String name = 'Friends', bool isMain = false}) {
    return starterCircle(
      StarterCircle.friends,
      id: 'r',
      name: name,
      isMain: isMain,
    );
  }

  test('sends what changed since the server last heard', () async {
    await server.createCircle('device-1', family());
    await server.createCircle('device-1', friends());
    phone.circles = [
      family(name: 'Home', isMain: false),
      friends(isMain: true),
    ];

    await sync();

    expect(server.names, ['Home', 'Friends']);
    expect(server.mainName, 'Friends');
  });

  test('a circle the server never got is created', () async {
    phone.circles = [family(), friends()];

    await sync();

    expect(server.saved.keys, ['f', 'r']);
    expect(server.mainName, 'Family');
  });

  test('an edit between a lost reply and the retry is not lost', () async {
    server.failures['update Family'] = const Offline();
    phone.circles = [family()];
    await expectLater(sync(), throwsA(const Offline()));

    server.failures.clear();
    phone.circles = [family(name: 'Home')];
    await sync();

    expect(server.names, ['Home']);
  });

  test('a second run waits for the first, and sends what it missed', () async {
    final gate = Completer<void>();
    var held = true;
    server.beforeAnswer = () async {
      if (held) {
        held = false;
        await gate.future;
      }
    };
    phone.circles = [family()];
    final first = sync();
    await pumpEventQueue();

    await phone.replaceAll([family(name: 'Home')]);
    final second = sync();
    final third = sync();
    await pumpEventQueue();

    expect(server.calls, ['create Family']);

    gate.complete();
    await Future.wait([first, second, third]);

    // Calls made while one run waits to start share that run.
    expect(server.calls, [
      'create Family',
      'update Family',
      'main Family',
      'create Home',
      'update Home',
      'main Home',
    ]);
    expect(server.names, ['Home']);
  });

  test('a failed run does not stop the next one', () async {
    server.failures['create Family'] = const Offline();
    phone.circles = [family()];
    await expectLater(sync(), throwsA(const Offline()));

    server.failures.clear();
    await sync();

    expect(server.names, ['Family']);
  });

  test('sends nothing before the starter circles are made', () async {
    phone.circles = [family(isMain: false)];

    await sync();

    expect(server.calls, isEmpty);
  });

  test('sends nothing without an active account', () async {
    phone.circles = [family()];
    for (final missing in [
      null,
      testAccount(phoneState: PhoneState.signedOut),
      testAccount(phoneState: PhoneState.waiting),
    ]) {
      account.account = missing;
      await sync();
    }

    expect(server.calls, isEmpty);
  });

  test('sends nothing while someone else is signed in', () async {
    phone.circles = [family()];
    accounts.signedIn = '00000000-0000-4000-8000-000000000002';

    await sync();

    expect(server.calls, isEmpty);
  });
}
