import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/domain/app_version.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/features/onboarding/starter_circles_screen.dart';
import 'package:muon/features/onboarding/username_screen.dart';
import 'package:muon/features/onboarding/welcome_screen.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_phone.dart';
import '../../helpers/fake_sign_in_gateway.dart';
import '../../helpers/pump_muon_app.dart';

void main() {
  late FakePhone phone;

  setUp(() => phone = FakePhone());

  Future<FakeSignInGateway> open(
    WidgetTester tester, {
    FakeSignInGateway? gateway,
    double textScale = 1,
  }) {
    return pumpMuonApp(
      tester,
      gateway: gateway ?? FakeSignInGateway(signedIn: true),
      phone: phone,
      textScale: textScale,
    );
  }

  Future<void> fill(
    WidgetTester tester, {
    String name = 'Ahmed',
    String username = 'ahmed',
  }) async {
    await tester.enterText(find.byKey(UsernameScreen.nameFieldKey), name);
    await tester.enterText(
      find.byKey(UsernameScreen.usernameFieldKey),
      username,
    );
    await tester.pump();
  }

  Future<void> continueOn(WidgetTester tester) async {
    await tester.ensureVisible(find.text(Strings.continueLabel));
    await tester.pumpAndSettle();
    await tester.tap(find.text(Strings.continueLabel));
    await tester.pumpAndSettle();
  }

  String textOf(WidgetTester tester, Key key) {
    return tester
        .widget<TextField>(
          find.descendant(
            of: find.byKey(key),
            matching: find.byType(TextField),
          ),
        )
        .controller!
        .text;
  }

  testWidgets('the screen says what the pictures say', (tester) async {
    await open(tester);

    expect(find.byKey(UsernameScreen.screenKey), findsOneWidget);
    for (final text in [
      'Choose your name and username',
      'People can only find you by your exact username.',
      'Your name',
      'Anyone who finds you sees this name.',
      'Username',
      '@',
      '3 to 24 characters: a to z, numbers and _. You can change it once '
          'every 90 days.',
      'Continue',
      'Sign out',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    expect(find.byType(MuonErrorLine), findsNothing);
    expect(find.byTooltip(Strings.back), findsNothing);
  });

  testWidgets('a new user reaches the circles step', (tester) async {
    await open(tester);
    await fill(tester, name: '  Ahmed ');

    await continueOn(tester);

    expect(find.byKey(StarterCirclesScreen.screenKey), findsOneWidget);
    expect(find.byKey(UsernameScreen.screenKey), findsNothing);
    expect(phone.server.asked, (
      username: 'ahmed',
      displayName: 'Ahmed',
      timeZone: 'Africa/Cairo',
      appVersion: appVersion,
    ));
    expect(phone.store.account!.phoneState, PhoneState.active);
    expect(phone.server.published.single.singleUse, hasLength(20));
  });

  testWidgets('a phone that reports an offset sends UTC', (tester) async {
    phone.timeZone.zone = 'GMT+02:00';
    await open(tester);
    await fill(tester);

    await continueOn(tester);

    expect(phone.server.asked!.timeZone, 'UTC');
  });

  for (final (kind, username) in [('taken', 'ahmed'), ('reserved', 'admin')]) {
    testWidgets('a $kind username shows its message', (tester) async {
      phone.server.takenNames.add(username);
      await open(tester);
      await fill(tester, username: username);

      await continueOn(tester);

      expect(find.byKey(UsernameScreen.screenKey), findsOneWidget);
      expect(
        find.widgetWithText(
          MuonErrorLine,
          "@$username isn't available. Try another one.",
        ),
        findsOneWidget,
      );
      // The error takes the help's place.
      expect(find.text(Strings.usernameHelp), findsNothing);
      expect(find.text(Strings.nameHelp), findsOneWidget);
      expect(phone.store.account, isNull);

      await tester.enterText(
        find.byKey(UsernameScreen.usernameFieldKey),
        'other',
      );
      await tester.pump();
      expect(find.byType(MuonErrorLine), findsNothing);
      expect(find.text(Strings.usernameHelp), findsOneWidget);

      await continueOn(tester);
      expect(find.byKey(StarterCirclesScreen.screenKey), findsOneWidget);
    });
  }

  for (final username in ['', 'ab', 'ahmed.t', 'a' * 25]) {
    testWidgets('a badly formed username "$username" shows its message', (
      tester,
    ) async {
      await open(tester);
      await fill(tester, username: username);

      await continueOn(tester);

      expect(
        find.widgetWithText(
          MuonErrorLine,
          'Use 3 to 24 characters: only a to z, numbers and _.',
        ),
        findsOneWidget,
      );
      expect(phone.server.createCalls, 0);
      expect(phone.keys.keySets, 0);
    });
  }

  testWidgets('the server may also call a username badly formed', (
    tester,
  ) async {
    phone.server.refusal = CreateAccountResult.usernameInvalid;
    await open(tester);
    await fill(tester);

    await continueOn(tester);

    expect(find.text(Strings.usernameInvalid), findsOneWidget);
  });

  testWidgets('names are checked only on Continue', (tester) async {
    phone.server.takenNames.add('ahmed');
    await open(tester);

    for (final typed in ['a', 'ab', 'ab.', 'ahmed']) {
      await fill(tester, name: '', username: typed);
      await tester.pump(const Duration(seconds: 2));
      expect(find.byType(MuonErrorLine), findsNothing, reason: typed);
    }
    // Leaving the name field for the username.
    await tester.showKeyboard(find.byKey(UsernameScreen.nameFieldKey));
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pumpAndSettle();

    expect(phone.server.createCalls, 0);
    expect(find.byType(MuonErrorLine), findsNothing);
  });

  testWidgets('the keyboard\'s done button is Continue', (tester) async {
    await open(tester);
    await fill(tester);

    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(find.byKey(StarterCirclesScreen.screenKey), findsOneWidget);
  });

  testWidgets('capitals turn lowercase while typing', (tester) async {
    await open(tester);

    await fill(tester, username: 'Ahmed_T');

    expect(textOf(tester, UsernameScreen.usernameFieldKey), 'ahmed_t');
    expect(textOf(tester, UsernameScreen.nameFieldKey), 'Ahmed');
  });

  for (final (name, message) in [
    ('', Strings.nameMissing),
    ('   ', Strings.nameMissing),
    ('a' * 51, Strings.nameTooLong),
  ]) {
    testWidgets('a name of ${name.length} characters is not sent', (
      tester,
    ) async {
      await open(tester);
      await fill(tester, name: name);

      await continueOn(tester);

      expect(find.widgetWithText(MuonErrorLine, message), findsOneWidget);
      expect(find.text(Strings.nameHelp), findsNothing);
      expect(phone.server.createCalls, 0);
    });
  }

  for (final (failure, message) in [
    (const Offline() as Failure, Strings.noConnection),
    (RateLimited(DateTime.utc(2027)), Strings.tooManyTries),
    (const Unknown(), Strings.accountNotCreated),
    (const NotAllowed(), Strings.accountNotCreated),
  ]) {
    testWidgets('creating can fail with $failure and be tried again', (
      tester,
    ) async {
      phone.server.createFailure = failure;
      await open(tester);
      await fill(tester);

      await continueOn(tester);

      expect(find.byKey(UsernameScreen.screenKey), findsOneWidget);
      expect(find.widgetWithText(MuonErrorLine, message), findsOneWidget);

      phone.server.createFailure = null;
      await continueOn(tester);
      expect(find.byKey(StarterCirclesScreen.screenKey), findsOneWidget);
    });
  }

  // The test clock stands at 2027-01-01 12:00 UTC.
  for (final (wait, message) in [
    (
      const Duration(minutes: 25),
      'Too many usernames tried. Try again in 25 minutes.',
    ),
    (
      const Duration(minutes: 24, seconds: 1),
      'Too many usernames tried. Try again in 25 minutes.',
    ),
    (
      const Duration(seconds: 20),
      'Too many usernames tried. Try again in 1 minute.',
    ),
    // The phone's clock is behind. The server's window is only an hour.
    (
      const Duration(hours: 5),
      'Too many usernames tried. Try again in 60 minutes.',
    ),
  ]) {
    testWidgets('a limit ${wait.inSeconds} s long says how long to wait', (
      tester,
    ) async {
      phone.server.createFailure = RateLimited(
        DateTime.utc(2027, 1, 1, 12).add(wait),
      );
      await open(tester);
      await fill(tester);

      await continueOn(tester);

      expect(find.byKey(UsernameScreen.screenKey), findsOneWidget);
      expect(find.widgetWithText(MuonErrorLine, message), findsOneWidget);
    });
  }

  testWidgets('an account that is on another phone is said so', (tester) async {
    await open(tester);
    // Made on another phone after this screen opened. One that is there
    // before shows the "Not supported yet" screen instead.
    phone.server.activeDeviceId = 'the-first-phone';
    await fill(tester);

    await continueOn(tester);

    expect(find.text(Strings.accountOnAnotherPhone), findsOneWidget);
    expect(phone.server.activeDeviceId, 'the-first-phone');
    expect(phone.store.account, isNull);
  });

  testWidgets('a phone that holds another account keeps it', (tester) async {
    final earlier = testAccount(id: 'someone-else', username: 'sara');
    phone.store.account = earlier;
    await open(tester);

    // Nothing of the other account is shown.
    expect(textOf(tester, UsernameScreen.usernameFieldKey), isEmpty);
    await fill(tester);
    await continueOn(tester);

    expect(find.text(Strings.otherAccountOnThisPhone), findsOneWidget);
    expect(phone.store.account, earlier);
    expect(phone.server.createCalls, 0);
  });

  testWidgets('Continue and Sign out wait while the account is made', (
    tester,
  ) async {
    final hold = Completer<void>();
    phone.server.duringCreate = () => hold.future;
    final gateway = await open(tester);
    await fill(tester);

    await tester.tap(find.text(Strings.continueLabel));
    await tester.pump();

    expect(
      tester.widget<MuonMainButton>(find.byType(MuonMainButton)).onPressed,
      isNull,
    );
    expect(
      tester.widget<MuonPlainButton>(find.byType(MuonPlainButton)).onPressed,
      isNull,
    );
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    hold.complete();
    await tester.pumpAndSettle();
    expect(phone.server.createCalls, 1);
    expect(gateway.signOutCalls, 0);
    expect(find.byKey(StarterCirclesScreen.screenKey), findsOneWidget);
  });

  testWidgets('Sign out returns to Welcome', (tester) async {
    final gateway = await open(tester);

    await tester.tap(find.text(Strings.signOut));
    await tester.pumpAndSettle();

    expect(gateway.signOutCalls, 1);
    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
    expect(find.byKey(UsernameScreen.screenKey), findsNothing);
  });

  testWidgets('opened again before Continue, it is the same step', (
    tester,
  ) async {
    final gateway = await open(tester);

    await open(tester, gateway: gateway);

    expect(find.byKey(UsernameScreen.screenKey), findsOneWidget);
  });

  testWidgets('opened again without an answer, the step and the names stay', (
    tester,
  ) async {
    phone.server.loseCreateAnswer = true;
    final gateway = await open(tester);
    await fill(tester, name: 'Ahmed T', username: 'ahmed_t');
    await continueOn(tester);
    expect(find.text(Strings.noConnection), findsOneWidget);

    await open(tester, gateway: gateway);

    expect(find.byKey(UsernameScreen.screenKey), findsOneWidget);
    expect(textOf(tester, UsernameScreen.nameFieldKey), 'Ahmed T');
    expect(textOf(tester, UsernameScreen.usernameFieldKey), 'ahmed_t');

    await continueOn(tester);
    expect(find.byKey(StarterCirclesScreen.screenKey), findsOneWidget);
    expect(phone.server.createCalls, 1);
  });

  testWidgets('opened again after Continue, it is the circles step', (
    tester,
  ) async {
    final gateway = await open(tester);
    await fill(tester);
    await continueOn(tester);

    await open(tester, gateway: gateway);

    expect(find.byKey(StarterCirclesScreen.screenKey), findsOneWidget);
    expect(find.byKey(UsernameScreen.screenKey), findsNothing);
  });

  testWidgets('signing in again on this phone goes to the circles step', (
    tester,
  ) async {
    phone.store.account = testAccount();
    await open(tester, gateway: FakeSignInGateway());

    await tester.tap(find.text(Strings.continueWithGoogle));
    await tester.pumpAndSettle();

    expect(find.byKey(StarterCirclesScreen.screenKey), findsOneWidget);
  });

  testWidgets('the screen stays usable at 200% text', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    phone.server.takenNames.add('a' * 24);
    await open(tester, textScale: 2);
    await fill(tester, username: 'a' * 24);

    await continueOn(tester);

    expect(tester.takeException(), isNull);
    expect(find.byType(MuonErrorLine), findsOneWidget);
    await tester.ensureVisible(find.text(Strings.signOut));
    await tester.pumpAndSettle();
    await tester.tap(find.text(Strings.signOut));
    await tester.pumpAndSettle();
    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
  });
}
