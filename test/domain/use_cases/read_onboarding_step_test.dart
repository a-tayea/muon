import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/starter_circles.dart';
import 'package:muon/domain/use_cases/read_onboarding_step.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_circles.dart';

void main() {
  late FakeAccountRepository server;
  late FakeMyAccountRepository store;
  late FakeMyCirclesRepository circles;
  late ReadOnboardingStep read;

  setUp(() {
    server = FakeAccountRepository();
    store = FakeMyAccountRepository();
    circles = FakeMyCirclesRepository();
    read = ReadOnboardingStep(
      accounts: server,
      myAccount: store,
      myCircles: circles,
    );
  });

  test('without an account on the phone, the username comes first', () async {
    expect(await read(), OnboardingStep.username);
  });

  test('an account the server has not confirmed stays at the username',
      () async {
    store.account = testAccount(phoneState: PhoneState.waiting);

    expect(await read(), OnboardingStep.username);
  });

  test('with the account here, circles are next', () async {
    store.account = testAccount();

    expect(await read(), OnboardingStep.circles);
  });

  test('another user does not skip the username on an earlier account',
      () async {
    store.account = testAccount(id: 'someone-else');

    expect(await read(), OnboardingStep.username);
  });

  test('circles with no main one are not finished', () async {
    store.account = testAccount();
    circles.circles = [
      starterCircle(StarterCircle.family, id: 'c1', name: 'Family'),
    ];

    expect(await read(), OnboardingStep.circles);
  });

  test('a main circle on the phone means setting up is done', () async {
    store.account = testAccount();
    circles.circles = [
      starterCircle(
        StarterCircle.family,
        id: 'c1',
        name: 'Family',
        isMain: true,
      ),
    ];

    expect(await read(), OnboardingStep.done);
  });

  test('an account that is on another phone is not supported yet', () async {
    server.activeDeviceId = 'the-first-phone';

    expect(await read(), OnboardingStep.unsupported);
    expect(server.activeDeviceId, 'the-first-phone');
    expect(store.account, isNull);
  });

  test('an unfinished attempt that did reach the server is finished', () async {
    store.account = testAccount(phoneState: PhoneState.waiting);
    server.activeDeviceId = 'device-1';

    expect(await read(), OnboardingStep.username);
  });

  test('without a connection the username screen comes up', () async {
    server
      ..activeDeviceId = 'the-first-phone'
      ..statusFailure = const Offline();

    expect(await read(), OnboardingStep.username);
  });

  test('a phone the server no longer holds active is marked signed out, and '
      'keeps its account', () async {
    store.account = testAccount();
    server.activeDeviceId = 'another-phone';

    expect(await read(), OnboardingStep.unsupported);
    expect(store.account!.phoneState, PhoneState.signedOut);
    expect(store.account!.username, 'ahmed');
  });

  test('a signed out phone stays so without asking the server', () async {
    store.account = testAccount(phoneState: PhoneState.signedOut);
    server.statusFailure = const Offline();

    expect(await read(), OnboardingStep.unsupported);
  });

  test('a phone that finished setting up does not ask the server', () async {
    store.account = testAccount();
    server.activeDeviceId = 'another-phone';
    circles.circles = [
      starterCircle(
        StarterCircle.family,
        id: 'c1',
        name: 'Family',
        isMain: true,
      ),
    ];

    expect(await read(), OnboardingStep.done);
    expect(store.account!.phoneState, PhoneState.active);
  });
}
