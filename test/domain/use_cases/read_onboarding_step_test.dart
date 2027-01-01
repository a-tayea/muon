import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/use_cases/read_onboarding_step.dart';

import '../../helpers/fake_account.dart';

void main() {
  late FakeAccountRepository server;
  late FakeMyAccountRepository store;
  late ReadOnboardingStep read;

  setUp(() {
    server = FakeAccountRepository();
    store = FakeMyAccountRepository();
    read = ReadOnboardingStep(accounts: server, myAccount: store);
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
}
