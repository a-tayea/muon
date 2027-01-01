import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/features/onboarding/email_code_screen.dart';
import 'package:muon/features/onboarding/email_screen.dart';
import 'package:muon/features/onboarding/onboarding_next_screen.dart';
import 'package:muon/features/onboarding/welcome_screen.dart';

import '../../helpers/fake_clock.dart';
import '../../helpers/fake_sign_in_gateway.dart';
import '../../helpers/pump_muon_app.dart';

const _email = 'person@example.com';

void main() {
  Future<void> openEmailScreen(WidgetTester tester) async {
    await tester.tap(find.text(Strings.continueWithEmail));
    await tester.pumpAndSettle();
  }

  Future<void> askForCode(WidgetTester tester, [String email = _email]) async {
    await tester.enterText(find.byKey(EmailScreen.fieldKey), email);
    await tester.tap(find.text(Strings.sendCode));
    await tester.pumpAndSettle();
  }

  Future<void> submitCode(WidgetTester tester, String code) async {
    await tester.enterText(find.byKey(EmailCodeScreen.fieldKey), code);
    await tester.tap(find.text(Strings.continueLabel));
    await tester.pumpAndSettle();
  }

  /// Lets the countdown's timer run after the clock has moved.
  Future<void> wait(
    WidgetTester tester,
    FakeClock clock,
    Duration duration,
  ) async {
    clock.advance(duration);
    await tester.pump(const Duration(seconds: 1));
  }

  Future<FakeSignInGateway> openCodeScreen(
    WidgetTester tester, {
    FakeClock? clock,
    FakeSignInGateway? gateway,
  }) async {
    final fake = await pumpMuonApp(tester, clock: clock, gateway: gateway);
    await openEmailScreen(tester);
    await askForCode(tester);
    return fake;
  }

  testWidgets('the email screen says what the pictures say', (tester) async {
    await pumpMuonApp(tester);
    await openEmailScreen(tester);

    expect(find.text('What is your email?'), findsOneWidget);
    expect(
      find.text(
        "We'll send you a six-digit code. If you're new, this also creates "
        'your account.',
      ),
      findsOneWidget,
    );
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Send code'), findsOneWidget);
    expect(find.byType(MuonErrorLine), findsNothing);
  });

  testWidgets('asking for a code shows the code screen', (tester) async {
    final gateway = await openCodeScreen(tester);

    expect(gateway.codeRequests, [_email]);
    expect(find.byKey(EmailCodeScreen.screenKey), findsOneWidget);
    expect(find.text(Strings.codeTitle), findsOneWidget);
    expect(find.text(Strings.codeSentTo(_email)), findsOneWidget);
    expect(find.text(Strings.newCodeIn('1:00')), findsOneWidget);
    expect(find.text(Strings.sendNewCode), findsNothing);
  });

  testWidgets('spaces around the address are not sent', (tester) async {
    final gateway = await pumpMuonApp(tester);
    await openEmailScreen(tester);

    await askForCode(tester, '  $_email ');

    expect(gateway.codeRequests, [_email]);
  });

  testWidgets('an address that is not an email is not sent', (tester) async {
    final gateway = await pumpMuonApp(tester);
    await openEmailScreen(tester);

    await askForCode(tester, 'person');

    expect(gateway.codeRequests, isEmpty);
    expect(
      find.widgetWithText(MuonErrorLine, Strings.invalidEmail),
      findsOneWidget,
    );
    expect(find.byKey(EmailCodeScreen.screenKey), findsNothing);

    await tester.enterText(find.byKey(EmailScreen.fieldKey), 'person@');
    await tester.pumpAndSettle();
    expect(find.byType(MuonErrorLine), findsNothing);
  });

  testWidgets('the right code signs in', (tester) async {
    final gateway = await openCodeScreen(tester);

    await submitCode(tester, '123456');

    expect(gateway.codeTries, [(email: _email, code: '123456')]);
    expect(find.byKey(OnboardingNextScreen.screenKey), findsOneWidget);
    expect(find.byKey(EmailCodeScreen.screenKey), findsNothing);
  });

  testWidgets('a wrong or old code shows a clear message', (tester) async {
    await openCodeScreen(tester);

    await submitCode(tester, '000000');

    expect(find.byKey(EmailCodeScreen.screenKey), findsOneWidget);
    expect(
      find.widgetWithText(MuonErrorLine, Strings.wrongCode),
      findsOneWidget,
    );
    // The digits stay, so one of them can be corrected.
    expect(
      tester
          .widget<TextField>(
            find.descendant(
              of: find.byKey(EmailCodeScreen.fieldKey),
              matching: find.byType(TextField),
            ),
          )
          .controller!
          .text,
      '000000',
    );

    await tester.enterText(find.byKey(EmailCodeScreen.fieldKey), '00000');
    await tester.pumpAndSettle();
    expect(find.text(Strings.wrongCode), findsNothing);
  });

  testWidgets('fewer than six digits are not tried', (tester) async {
    final gateway = await openCodeScreen(tester);

    await submitCode(tester, '419');

    expect(gateway.codeTries, isEmpty);
    expect(find.text(Strings.incompleteCode), findsOneWidget);
  });

  testWidgets('the code field takes six digits only', (tester) async {
    final gateway = await openCodeScreen(tester);

    await submitCode(tester, '12a3 45-678');

    expect(gateway.codeTries, [(email: _email, code: '123456')]);
  });

  testWidgets('a new code can be asked for only after the wait', (
    tester,
  ) async {
    final clock = FakeClock();
    final gateway = await openCodeScreen(tester, clock: clock);

    await wait(tester, clock, const Duration(seconds: 18));
    expect(find.text(Strings.newCodeIn('0:42')), findsOneWidget);
    expect(find.text(Strings.sendNewCode), findsNothing);

    await wait(tester, clock, const Duration(seconds: 41));
    expect(find.text(Strings.newCodeIn('0:01')), findsOneWidget);
    expect(find.text(Strings.sendNewCode), findsNothing);

    await wait(tester, clock, const Duration(seconds: 1));
    expect(
      find.widgetWithText(MuonTextLink, Strings.sendNewCode),
      findsOneWidget,
    );
    expect(find.textContaining('You can ask'), findsNothing);
    expect(gateway.codeRequests, [_email]);

    await tester.enterText(find.byKey(EmailCodeScreen.fieldKey), '111');
    await tester.tap(find.text(Strings.sendNewCode));
    await tester.pumpAndSettle();

    expect(gateway.codeRequests, [_email, _email]);
    expect(find.text(Strings.newCodeIn('1:00')), findsOneWidget);
    expect(find.text(Strings.sendNewCode), findsNothing);
    final field = tester.widget<TextField>(
      find.descendant(
        of: find.byKey(EmailCodeScreen.fieldKey),
        matching: find.byType(TextField),
      ),
    );
    expect(field.controller!.text, isEmpty);
  });

  testWidgets('going back and asking again does not send within the wait', (
    tester,
  ) async {
    final clock = FakeClock();
    final gateway = await openCodeScreen(tester, clock: clock);

    await tester.tap(find.text(Strings.useAnotherEmail));
    await tester.pumpAndSettle();
    expect(find.byKey(EmailScreen.screenKey), findsOneWidget);
    expect(find.byKey(EmailCodeScreen.screenKey), findsNothing);

    await wait(tester, clock, const Duration(seconds: 30));
    await askForCode(tester, _email.toUpperCase());

    expect(gateway.codeRequests, [_email]);
    expect(find.byKey(EmailCodeScreen.screenKey), findsOneWidget);
    expect(find.text(Strings.newCodeIn('0:30')), findsOneWidget);
  });

  testWidgets('another address can be sent a code at once', (tester) async {
    final gateway = await openCodeScreen(tester);

    await tester.tap(find.text(Strings.useAnotherEmail));
    await tester.pumpAndSettle();
    await askForCode(tester, 'other@example.com');

    expect(gateway.codeRequests, [_email, 'other@example.com']);
    expect(find.text(Strings.codeSentTo('other@example.com')), findsOneWidget);
  });

  testWidgets('the server wait is shown when it refuses a new code', (
    tester,
  ) async {
    final clock = FakeClock();
    final gateway = await openCodeScreen(tester, clock: clock);
    await wait(tester, clock, const Duration(minutes: 1));
    gateway.sendFailure = RateLimited(
      clock.now().add(const Duration(seconds: 90)),
    );

    await tester.tap(find.text(Strings.sendNewCode));
    await tester.pumpAndSettle();

    expect(find.text(Strings.tooManyTries), findsOneWidget);
    expect(find.text(Strings.newCodeIn('1:30')), findsOneWidget);
    expect(find.text(Strings.sendNewCode), findsNothing);
  });

  testWidgets('a refused first code stays on the email screen', (tester) async {
    final clock = FakeClock();
    final gateway = FakeSignInGateway()
      ..sendFailure = RateLimited(clock.now().add(const Duration(minutes: 1)));
    await pumpMuonApp(tester, clock: clock, gateway: gateway);
    await openEmailScreen(tester);

    await askForCode(tester);

    expect(find.byKey(EmailCodeScreen.screenKey), findsNothing);
    expect(find.text(Strings.tooManyTries), findsOneWidget);
  });

  final sendFailures = <Failure, String>{
    const Offline(): Strings.noConnection,
    const NotAllowed(): Strings.emailNotUsable,
    const Unknown(): Strings.codeNotSent,
  };
  for (final MapEntry(key: failure, value: message) in sendFailures.entries) {
    testWidgets('sending a code can fail with $failure', (tester) async {
      final gateway = FakeSignInGateway()..sendFailure = failure;
      await pumpMuonApp(tester, gateway: gateway);
      await openEmailScreen(tester);

      await askForCode(tester);

      expect(find.byKey(EmailCodeScreen.screenKey), findsNothing);
      expect(find.text(message), findsOneWidget);

      gateway.sendFailure = null;
      await askForCode(tester);
      expect(find.byKey(EmailCodeScreen.screenKey), findsOneWidget);
    });
  }

  final verifyFailures = <Failure, String>{
    const Offline(): Strings.noConnection,
    RateLimited(DateTime.utc(2027)): Strings.tooManyTries,
    const Unknown(): Strings.signInFailed,
  };
  for (final MapEntry(key: failure, value: message) in verifyFailures.entries) {
    testWidgets('trying a code can fail with $failure', (tester) async {
      final gateway = await openCodeScreen(tester);
      gateway.verifyFailure = failure;

      await submitCode(tester, '123456');

      expect(find.byKey(EmailCodeScreen.screenKey), findsOneWidget);
      expect(find.text(message), findsOneWidget);
    });
  }

  testWidgets('a code error does not follow the user to the email screen', (
    tester,
  ) async {
    await openCodeScreen(tester);
    await submitCode(tester, '000000');

    await tester.tap(find.byTooltip(Strings.back));
    await tester.pumpAndSettle();

    expect(find.byKey(EmailScreen.screenKey), findsOneWidget);
    expect(find.text(Strings.wrongCode), findsNothing);
  });

  testWidgets('an old email error is gone when the screen is opened again', (
    tester,
  ) async {
    final gateway = FakeSignInGateway()..sendFailure = const Offline();
    await pumpMuonApp(tester, gateway: gateway);

    // The back button, then Android's own back.
    for (final goBack in <Future<void> Function()>[
      () => tester.tap(find.byTooltip(Strings.back)),
      () => tester.binding.handlePopRoute(),
    ]) {
      await openEmailScreen(tester);
      await askForCode(tester);
      expect(find.byType(MuonErrorLine), findsOneWidget);

      await goBack();
      await tester.pumpAndSettle();
      expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);

      await openEmailScreen(tester);
      expect(find.byKey(EmailScreen.screenKey), findsOneWidget);
      expect(find.byType(MuonErrorLine), findsNothing);

      await tester.tap(find.byTooltip(Strings.back));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('the back button returns to Welcome', (tester) async {
    await pumpMuonApp(tester);
    await openEmailScreen(tester);

    await tester.tap(find.byTooltip(Strings.back));
    await tester.pumpAndSettle();

    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
    expect(find.byKey(EmailScreen.screenKey), findsNothing);
  });

  testWidgets('only one code is asked for while the first is sending', (
    tester,
  ) async {
    final gateway = FakeSignInGateway()..holdSend = Completer<void>();
    await pumpMuonApp(tester, gateway: gateway);
    await openEmailScreen(tester);

    await tester.enterText(find.byKey(EmailScreen.fieldKey), _email);
    await tester.tap(find.text(Strings.sendCode));
    await tester.pump();
    await tester.tap(find.text(Strings.sendCode), warnIfMissed: false);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    expect(gateway.codeRequests, [_email]);

    gateway.holdSend!.complete();
    await tester.pumpAndSettle();
    expect(find.byKey(EmailCodeScreen.screenKey), findsOneWidget);
  });

  testWidgets('the email and code screens stay usable at 200% text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    Future<void> scrollToAndTap(String label) async {
      await tester.ensureVisible(find.text(label));
      await tester.pumpAndSettle();
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    await pumpMuonApp(tester, textScale: 2);
    expect(tester.takeException(), isNull);
    await scrollToAndTap(Strings.continueWithEmail);
    expect(tester.takeException(), isNull);
    await tester.enterText(find.byKey(EmailScreen.fieldKey), _email);
    await scrollToAndTap(Strings.sendCode);
    await tester.enterText(find.byKey(EmailCodeScreen.fieldKey), '000000');
    await scrollToAndTap(Strings.continueLabel);

    expect(tester.takeException(), isNull);
    expect(find.text(Strings.wrongCode), findsOneWidget);
    await scrollToAndTap(Strings.useAnotherEmail);
    expect(find.byKey(EmailScreen.screenKey), findsOneWidget);
  });
}
