import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/use_cases/top_up_key_packages.dart';

import '../../helpers/fake_account.dart';

void main() {
  late FakeAccountRepository server;
  late FakeMyAccountRepository store;
  late FakeAccountKeyService keys;
  late TopUpKeyPackages topUp;

  setUp(() async {
    server = FakeAccountRepository()..activeDeviceId = 'device';
    keys = FakeAccountKeyService();
    store = FakeMyAccountRepository();
    await store.saveUnconfirmed(
      const MyAccount(
        accountId: accountId,
        deviceId: 'device',
        username: 'ahmed',
        displayName: 'Ahmed',
        openMessaging: false,
        timeZone: 'Africa/Cairo',
        theme: AccountTheme.system,
        assistantEnabled: false,
        phoneState: PhoneState.waiting,
      ),
      await keys.createAccountKeys(),
    );
    await store.confirm('device');
    topUp = TopUpKeyPackages(accounts: server, myAccount: store, keys: keys);
  });

  test('with 5 left nothing happens and the keys stay closed', () async {
    server
      ..singleUse = 5
      ..hasLastResort = true;

    await topUp();

    expect(server.published, isEmpty);
    expect(keys.opens, 0);
  });

  test('with fewer than 5 left it tops up to 20', () async {
    server
      ..singleUse = 4
      ..hasLastResort = true;

    await topUp();

    expect(server.published.single.singleUse, hasLength(16));
    expect(server.published.single.lastResort, isNull);
    expect(server.singleUse, 20);
    expect(keys.opens, 1);
  });

  test('a missing last resort is replaced on its own', () async {
    server.singleUse = 12;

    await topUp();

    expect(server.published.single.singleUse, isEmpty);
    expect(server.published.single.lastResort, isNotNull);
  });

  test('without an account on this phone nothing happens', () async {
    store.account = null;

    await topUp();

    expect(server.published, isEmpty);
  });

  test('an account that is not confirmed yet is not topped up', () async {
    store.account = null;
    await store.saveUnconfirmed(
      const MyAccount(
        accountId: accountId,
        deviceId: 'device',
        username: 'ahmed',
        displayName: 'Ahmed',
        openMessaging: false,
        timeZone: 'Africa/Cairo',
        theme: AccountTheme.system,
        assistantEnabled: false,
        phoneState: PhoneState.waiting,
      ),
      store.keys!,
    );

    await topUp();

    expect(server.published, isEmpty);
  });

  for (final signedIn in [null, '00000000-0000-4000-8000-000000000002']) {
    test('signed in as ${signedIn ?? 'nobody'} nothing is published', () async {
      server.signedIn = signedIn;

      await topUp();

      expect(server.published, isEmpty);
    });
  }
}
