import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/domain/use_cases/create_account.dart';
import 'package:muon/domain/use_cases/top_up_key_packages.dart';

import '../../helpers/fake_account.dart';

void main() {
  late FakeAccountRepository server;
  late FakeMyAccountRepository store;
  late FakeAccountKeyService keys;
  late CreateAccount createAccount;
  late int devices;

  setUp(() {
    server = FakeAccountRepository();
    store = FakeMyAccountRepository();
    keys = FakeAccountKeyService();
    devices = 0;
    createAccount = CreateAccount(
      accounts: server,
      myAccount: store,
      keys: keys,
      topUpKeyPackages: TopUpKeyPackages(
        accounts: server,
        myAccount: store,
        keys: keys,
      ),
      newDeviceId: () => 'device-${++devices}',
    );
  });

  Future<CreateAccountResult> create({String username = 'ahmed'}) {
    return createAccount(
      username: username,
      displayName: 'Ahmed',
      timeZone: 'Africa/Cairo',
      appVersion: '1.0.0',
    );
  }

  test('a new account gets an identity key, a circle data key and 20 key '
      'packages with a last resort', () async {
    expect(await create(), CreateAccountResult.created);

    final account = store.account!;
    expect(account.accountId, accountId);
    expect(account.deviceId, 'device-1');
    expect(account.username, 'ahmed');
    expect(account.phoneState, PhoneState.active);
    expect(store.keys!.identityPrivateKey, isNotEmpty);
    expect(store.keys!.circleDataKey, isNotEmpty);
    expect(server.identityPublicKey, store.keys!.identityPublicKey);
    expect(server.published.single.singleUse, hasLength(20));
    expect(server.published.single.lastResort, isNotNull);
  });

  test('the keys are on the phone before the server is asked', () async {
    server.duringCreate = () async {
      expect(store.keys, isNotNull);
      expect(store.account!.isUnconfirmed, isTrue);
    };

    await create();

    expect(server.createCalls, 1);
  });

  for (final refusal in [
    CreateAccountResult.usernameTaken,
    CreateAccountResult.usernameInvalid,
  ]) {
    test('${refusal.name} keeps nothing and publishes nothing', () async {
      server.refusal = refusal;

      expect(await create(), refusal);

      expect(store.account, isNull);
      expect(store.keys, isNull);
      expect(server.published, isEmpty);
    });
  }

  test('an account that belongs to another phone is left alone', () async {
    server.activeDeviceId = 'the-first-phone';

    expect(await create(), CreateAccountResult.accountExists);

    expect(store.account, isNull);
    expect(server.activeDeviceId, 'the-first-phone');
    expect(server.published, isEmpty);
  });

  test('trying again while offline keeps the same keys and phone', () async {
    server.createFailure = const Offline();
    await expectLater(create(), throwsA(const Offline()));
    final firstKeys = store.keys;
    expect(store.account!.isUnconfirmed, isTrue);

    server.createFailure = null;
    expect(await create(username: 'other'), CreateAccountResult.created);

    expect(store.keys, firstKeys);
    expect(keys.keySets, 1);
    expect(store.account!.deviceId, 'device-1');
    expect(store.account!.username, 'other');
    expect(server.identityPublicKey, firstKeys!.identityPublicKey);
  });

  test('a lost answer is confirmed, not created a second time', () async {
    server.loseCreateAnswer = true;
    await expectLater(create(), throwsA(const Offline()));

    expect(await create(username: 'other'), CreateAccountResult.created);

    expect(server.createCalls, 1);
    expect(store.account!.username, 'ahmed');
    expect(store.account!.phoneState, PhoneState.active);
    expect(server.identityPublicKey, store.keys!.identityPublicKey);
    expect(server.published.single.singleUse, hasLength(20));
  });

  test('failing to publish does not undo the account', () async {
    server.publishFailure = const Offline();

    expect(await create(), CreateAccountResult.created);

    expect(store.account!.phoneState, PhoneState.active);
    expect(server.published, isEmpty);
  });

  test('calling again for an account already here changes nothing', () async {
    await create();

    expect(await create(username: 'other'), CreateAccountResult.created);

    expect(server.createCalls, 1);
    expect(keys.keySets, 1);
    expect(store.account!.username, 'ahmed');
    expect(server.published, hasLength(1));
  });

  void expectPhoneMatchesServer() {
    expect(store.account!.phoneState, PhoneState.active);
    expect(store.account!.deviceId, server.activeDeviceId);
    expect(store.account!.username, server.username);
    expect(store.keys!.identityPublicKey, server.identityPublicKey);
  }

  test('a second call while the first runs does not make other keys', () async {
    server.duringCreate = () => Future<void>.delayed(Duration.zero);

    final results = await Future.wait([create(), create()]);

    expect(results, [CreateAccountResult.created, CreateAccountResult.created]);
    expect(server.createCalls, 1);
    expect(keys.keySets, 1);
    expectPhoneMatchesServer();
  });

  test('an overlapping call with another name gets its own answer', () async {
    server
      ..takenNames.add('taken')
      ..duringCreate = () => Future<void>.delayed(Duration.zero);

    final results = await Future.wait([create(username: 'taken'), create()]);

    expect(results, [
      CreateAccountResult.usernameTaken,
      CreateAccountResult.created,
    ]);
    expect(store.account!.username, 'ahmed');
    expectPhoneMatchesServer();
  });

  for (final refusal in [
    CreateAccountResult.usernameTaken,
    CreateAccountResult.usernameInvalid,
    CreateAccountResult.accountExists,
  ]) {
    test('an earlier request landing late survives ${refusal.name}', () async {
      server.createFailure = const Offline();
      await expectLater(create(), throwsA(const Offline()));
      server
        ..createFailure = null
        ..refusal = refusal
        ..duringCreate = () async {
          server
            ..activeDeviceId = 'device-1'
            ..username = 'ahmed'
            ..identityPublicKey = store.keys!.identityPublicKey;
        };

      expect(await create(username: 'other'), CreateAccountResult.created);

      // The name the server took, not the one it has just refused.
      expect(store.account!.username, 'ahmed');
      expectPhoneMatchesServer();
    });
  }

  test('nobody signed in is refused', () async {
    server.signedIn = null;

    await expectLater(create(), throwsA(const NotAllowed()));

    expect(store.account, isNull);
    expect(server.createCalls, 0);
  });

  test('another account already on this phone is never replaced', () async {
    await create();
    final kept = store.account;
    server.signedIn = '00000000-0000-4000-8000-000000000002';

    await expectLater(create(), throwsA(const NotAllowed()));

    expect(store.account, kept);
    expect(server.createCalls, 1);
  });

  test('an unconfirmed attempt by someone else is replaced', () async {
    server.createFailure = const Offline();
    await expectLater(create(), throwsA(const Offline()));
    server.createFailure = null;
    const other = '00000000-0000-4000-8000-000000000002';
    server.signedIn = other;

    expect(await create(), CreateAccountResult.created);

    expect(store.account!.accountId, other);
    expect(keys.keySets, 2);
    expect(store.account!.deviceId, 'device-2');
  });
}
