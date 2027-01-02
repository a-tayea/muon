import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/strings.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/rules/starter_circles.dart';
import 'package:muon/features/home/home_screen.dart';
import 'package:muon/features/onboarding/not_supported_screen.dart';
import 'package:muon/features/onboarding/welcome_screen.dart';

import '../helpers/fake_account.dart';
import '../helpers/fake_phone.dart';
import '../helpers/fake_sign_in_gateway.dart';
import '../helpers/pump_muon_app.dart';

void main() {
  late FakePhone phone;

  setUp(() => phone = FakePhone());

  void setUpDone() {
    phone.store.account = testAccount();
    phone.circles.circles = [
      starterCircle(
        StarterCircle.friends,
        id: 'friends',
        name: 'Friends',
        isMain: true,
      ),
    ];
  }

  Future<FakeSignInGateway> open(WidgetTester tester, {double textScale = 1}) {
    return pumpMuonApp(
      tester,
      phone: phone,
      gateway: FakeSignInGateway(signedIn: true),
      textScale: textScale,
    );
  }

  testWidgets('a second phone says Not supported yet and changes nothing', (
    tester,
  ) async {
    phone.server.activeDeviceId = 'the-first-phone';

    final gateway = await open(tester);

    expect(find.byKey(NotSupportedScreen.screenKey), findsOneWidget);
    expect(find.text(Strings.notSupportedTitle), findsOneWidget);
    expect(phone.server.activeDeviceId, 'the-first-phone');
    expect(phone.server.createCalls, 0);
    expect(phone.server.published, isEmpty);
    expect(phone.keys.keySets, 0);
    expect(phone.store.account, isNull);

    await tester.tap(find.text(Strings.signOut));
    await tester.pumpAndSettle();

    expect(gateway.signOutCalls, 1);
    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
    expect(phone.server.activeDeviceId, 'the-first-phone');
  });

  testWidgets('a phone that stops being active during set-up has a way out', (
    tester,
  ) async {
    phone.store.account = testAccount();
    phone.server.activeDeviceId = 'another-phone';

    await open(tester);

    expect(find.byKey(NotSupportedScreen.screenKey), findsOneWidget);
    expect(find.text(Strings.signOut), findsOneWidget);
    expect(phone.store.account!.phoneState, PhoneState.signedOut);
  });

  testWidgets('the Not supported screen fits 200% text on a narrow phone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(366, 760);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    phone.server.activeDeviceId = 'the-first-phone';

    await open(tester, textScale: 2);

    expect(find.byKey(NotSupportedScreen.screenKey), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Sign out on Profile returns to Welcome and deletes nothing', (
    tester,
  ) async {
    setUpDone();
    final gateway = await open(tester);
    GoRouter.of(tester.element(find.byType(Navigator).first))
        .go(RoutePaths.profile);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text(Strings.signOut));
    await tester.pumpAndSettle();
    await tester.tap(find.text(Strings.signOut));
    await tester.pumpAndSettle();

    expect(gateway.signOutCalls, 1);
    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
    expect(phone.store.account, testAccount());
    expect(phone.circles.circles, hasLength(1));
  });

  testWidgets('an expired session returns to Welcome, and signing in again '
      'opens what was there', (tester) async {
    setUpDone();
    final gateway = await open(tester);

    await gateway.signOut(); // The server refused the session.
    await tester.pumpAndSettle();

    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
    expect(phone.store.account, testAccount());

    await tester.tap(find.text(Strings.continueWithGoogle));
    await tester.pumpAndSettle();

    expect(find.byKey(HomeScreen.screenKey), findsOneWidget);
  });
}
