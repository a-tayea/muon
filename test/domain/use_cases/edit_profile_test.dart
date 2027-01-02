import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/username_change.dart';
import 'package:muon/domain/use_cases/edit_profile.dart';

import '../../helpers/fake_account.dart';

void main() {
  late FakeAccountRepository server;
  late FakeMyAccountRepository store;
  late EditProfile editProfile;

  setUp(() {
    server = FakeAccountRepository();
    store = FakeMyAccountRepository()..account = testAccount();
    editProfile = EditProfile(accounts: server, myAccount: store);
  });

  test('the phone saves only what the server accepted', () async {
    await editProfile.update(openMessaging: true);
    expect(store.account!.openMessaging, isTrue);

    server.profileFailure = const Offline();
    await expectLater(
      editProfile.update(openMessaging: false),
      throwsA(const Offline()),
    );
    expect(store.account!.openMessaging, isTrue);
  });

  test('a refresh after a lost answer catches the phone up', () async {
    server.loseProfileAnswer = true;
    await expectLater(
      editProfile.changeUsername('new_name'),
      throwsA(const Offline()),
    );
    expect(store.account!.username, 'ahmed');

    await editProfile.refresh();
    expect(store.account!.username, 'new_name');
  });

  test('nothing is asked for a phone that is not signed in as its '
      'account', () async {
    for (final prepare in <void Function()>[
      () => server.signedIn = null,
      () => server.signedIn = 'someone-else',
      () => store.account = testAccount(phoneState: PhoneState.signedOut),
    ]) {
      server.signedIn = accountId;
      store.account = testAccount();
      prepare();
      await expectLater(
        editProfile.update(displayName: 'Other'),
        throwsA(const NotAllowed()),
      );
    }
    expect(server.profile.displayName, 'Ahmed');
  });

  test('the username can change 90 days after the last change', () {
    final changed = DateTime.utc(2027, 1, 2, 12);
    final next = DateTime.utc(2027, 4, 2, 12);

    expect(nextUsernameChange(null, changed), isNull);
    expect(nextUsernameChange(changed, changed), next);
    expect(nextUsernameChange(changed, next), isNull);
  });

  test('the day named is one on which the change is allowed all day', () {
    expect(firstDayFrom(DateTime(2027, 4, 2)), DateTime(2027, 4, 2));
    expect(firstDayFrom(DateTime(2027, 4, 2, 18)), DateTime(2027, 4, 3));
    expect(firstDayFrom(DateTime(2027, 3, 31, 0, 1)), DateTime(2027, 4, 1));
  });
}
