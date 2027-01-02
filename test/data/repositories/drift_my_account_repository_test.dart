import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muon/data/local/app_database.dart';
import 'package:muon/data/repositories/drift_my_account_repository.dart';
import 'package:muon/domain/entities/account_keys.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/entities/my_profile.dart';
import 'package:muon/domain/failures.dart';

void main() {
  late AppDatabase database;
  late DriftMyAccountRepository repository;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    repository = DriftMyAccountRepository(database);
  });

  tearDown(() => database.close());

  MyAccount account({String id = 'first', String username = 'ahmed'}) {
    return MyAccount(
      accountId: id,
      deviceId: 'device-$id',
      username: username,
      displayName: 'Ahmed',
      phone: '+201000000000',
      openMessaging: false,
      timeZone: 'Africa/Cairo',
      theme: AccountTheme.system,
      assistantEnabled: false,
      phoneState: PhoneState.waiting,
    );
  }

  AccountKeys keys(String from) {
    return AccountKeys(
      identityPrivateKey: utf8.encode('$from private'),
      identityPublicKey: utf8.encode('$from public'),
      circleDataKey: utf8.encode('$from circle'),
    );
  }

  test('nothing is read before an account is saved', () async {
    expect(await repository.read(), isNull);
    expect(await repository.readKeys(), isNull);
  });

  test('an account and its keys are read back', () async {
    await repository.saveUnconfirmed(account(), keys('a'));

    expect(await repository.read(), account());
    expect(await repository.readKeys(), keys('a'));
    expect((await repository.read())!.isUnconfirmed, isTrue);
  });

  test('confirming makes the phone active', () async {
    await repository.saveUnconfirmed(account(), keys('a'));

    await repository.confirm('device-first');

    final read = (await repository.read())!;
    expect(read.phoneState, PhoneState.active);
    expect(read.isUnconfirmed, isFalse);
    expect(await repository.readKeys(), keys('a'));
  });

  test('confirming another phone\'s row fails and changes nothing', () async {
    await repository.saveUnconfirmed(account(), keys('a'));

    await expectLater(
      repository.confirm('device-second'),
      throwsA(const Unknown()),
    );

    expect((await repository.read())!.isUnconfirmed, isTrue);
  });

  test('confirming with nothing unconfirmed fails', () async {
    await expectLater(
      repository.confirm('device-first'),
      throwsA(const Unknown()),
    );
  });

  test('an unconfirmed account is replaced', () async {
    await repository.saveUnconfirmed(account(), keys('a'));

    await repository.saveUnconfirmed(account(id: 'second'), keys('b'));

    expect((await repository.read())!.accountId, 'second');
    expect(await repository.readKeys(), keys('b'));
  });

  test('a confirmed account is never replaced or discarded', () async {
    await repository.saveUnconfirmed(account(), keys('a'));
    await repository.confirm('device-first');

    await expectLater(
      repository.saveUnconfirmed(account(id: 'second'), keys('b')),
      throwsA(anything),
    );
    await repository.discardUnconfirmed();

    expect((await repository.read())!.accountId, 'first');
    expect(await repository.readKeys(), keys('a'));
  });

  test('an unconfirmed account can be discarded', () async {
    await repository.saveUnconfirmed(account(), keys('a'));

    await repository.discardUnconfirmed();

    expect(await repository.read(), isNull);
  });

  test('the server profile and the theme are saved, and watched', () async {
    await repository.saveUnconfirmed(account(), keys('a'));
    final seen = <MyAccount?>[];
    final subscription = repository.watch().listen(seen.add);
    addTearDown(subscription.cancel);
    final changed = DateTime.utc(2027, 1, 2, 12);

    await repository.saveProfile(
      'first',
      MyProfile(
        username: 'new_name',
        usernameChangedAt: changed,
        displayName: 'New',
        openMessaging: true,
      ),
    );
    await repository.setTheme(AccountTheme.dark);
    await pumpEventQueue();

    final read = (await repository.read())!;
    expect(read.username, 'new_name');
    expect(read.usernameChangedAt, changed);
    expect(read.displayName, 'New');
    expect(read.phone, isNull);
    expect(read.openMessaging, isTrue);
    expect(read.theme, AccountTheme.dark);
    expect(seen.last, read);
    expect(await repository.readKeys(), keys('a'));
  });

  test('another account\'s profile is not saved', () async {
    await repository.saveUnconfirmed(account(), keys('a'));

    await repository.saveProfile(
      'someone-else',
      const MyProfile(
        username: 'other',
        displayName: 'Other',
        openMessaging: true,
      ),
    );

    expect(await repository.read(), account());
  });

  test('marking signed out keeps the account and its keys', () async {
    await repository.saveUnconfirmed(account(), keys('a'));
    await repository.confirm('device-first');

    await repository.markSignedOut('first');

    final read = (await repository.read())!;
    expect(read.phoneState, PhoneState.signedOut);
    expect(read.username, 'ahmed');
    expect(await repository.readKeys(), keys('a'));
  });

  test('only this account, once confirmed, is marked signed out', () async {
    await repository.saveUnconfirmed(account(), keys('a'));

    await repository.markSignedOut('first');
    expect((await repository.read())!.phoneState, PhoneState.waiting);

    await repository.confirm('device-first');
    await repository.markSignedOut('someone-else');
    expect((await repository.read())!.phoneState, PhoneState.active);
  });
}
