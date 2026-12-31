import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/strings.dart';
import 'package:muon/domain/interfaces/sign_in_gateway.dart';
import 'package:muon/features/onboarding/onboarding_next_screen.dart';
import 'package:muon/features/onboarding/welcome_screen.dart';

import '../../helpers/fake_sign_in_gateway.dart';
import '../../helpers/pump_muon_app.dart';

void main() {
  testWidgets('a signed-out app opens the Welcome screen', (tester) async {
    await pumpMuonApp(tester);

    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
    expect(find.text(Strings.welcomeTitle), findsOneWidget);
    expect(find.text(Strings.continueWithGoogle), findsOneWidget);
    expect(find.byKey(OnboardingNextScreen.screenKey), findsNothing);
  });

  testWidgets('a signed-in user skips Welcome', (tester) async {
    await pumpMuonApp(
      tester,
      gateway: FakeSignInGateway(signedIn: true),
    );

    expect(find.byKey(OnboardingNextScreen.screenKey), findsOneWidget);
    expect(find.byKey(WelcomeScreen.screenKey), findsNothing);
  });

  testWidgets('successful Google sign-in lands on the next onboarding step', (
    tester,
  ) async {
    final gateway = FakeSignInGateway();
    await pumpMuonApp(tester, gateway: gateway);

    await tester.tap(find.text(Strings.continueWithGoogle));
    await tester.pumpAndSettle();

    expect(gateway.signInCalls, 1);
    expect(find.byKey(OnboardingNextScreen.screenKey), findsOneWidget);
    expect(find.byKey(WelcomeScreen.screenKey), findsNothing);
    expect(find.text(Strings.signInFailed), findsNothing);
  });

  testWidgets('cancelling the picker returns quietly to Welcome', (tester) async {
    final gateway = FakeSignInGateway(nextResult: SignInResult.cancelled);
    await pumpMuonApp(tester, gateway: gateway);

    await tester.tap(find.text(Strings.continueWithGoogle));
    await tester.pumpAndSettle();

    expect(gateway.signInCalls, 1);
    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
    expect(find.byKey(WelcomeScreen.errorKey), findsNothing);
    expect(find.text(Strings.signInFailed), findsNothing);
    expect(find.byType(SnackBar), findsNothing);
    expect(find.byType(Dialog), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNotNull);
  });

  testWidgets('Welcome stays usable at 200% text', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await pumpMuonApp(tester, textScale: 2);

    expect(tester.takeException(), isNull);
    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
    expect(find.text(Strings.continueWithGoogle), findsOneWidget);
    final button = tester.getRect(find.text(Strings.continueWithGoogle));
    final screen = tester.getRect(find.byType(MaterialApp));
    expect(screen.contains(button.topLeft), isTrue);
    expect(
      screen.contains(button.bottomRight - const Offset(0.1, 0.1)),
      isTrue,
    );
  });

  testWidgets('a failed sign-in shows a clear message without tokens', (
    tester,
  ) async {
    const leaked = 'ya29.secret-token-value';
    final gateway = FakeSignInGateway(nextResult: SignInResult.failed);
    await pumpMuonApp(tester, gateway: gateway);

    await tester.tap(find.text(Strings.continueWithGoogle));
    await tester.pumpAndSettle();

    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
    expect(find.text(Strings.signInFailed), findsOneWidget);
    expect(find.textContaining(leaked), findsNothing);
    expect(find.textContaining('token'), findsNothing);
    expect(find.byType(SnackBar), findsNothing);
  });
}
