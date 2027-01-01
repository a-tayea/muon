import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muon/data/local/app_database.dart';
import 'package:muon/data/repositories/drift_my_account_repository.dart';
import 'package:muon/domain/entities/account_keys.dart';
import 'package:muon/domain/entities/my_account.dart';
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
}
