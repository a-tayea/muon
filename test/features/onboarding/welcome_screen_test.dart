import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/avatar.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/sign_in_choice.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/welcome_picture.dart';
import 'package:muon/domain/interfaces/sign_in_gateway.dart';
import 'package:muon/features/onboarding/username_screen.dart';
import 'package:muon/features/onboarding/welcome_screen.dart';

import '../../design/roboto_fonts.dart';
import '../../helpers/fake_sign_in_gateway.dart';
import '../../helpers/pump_muon_app.dart';

void main() {
  // The real font, so lines wrap as on the phone.
  setUpAll(() async {
    final dir = materialFontsDirectory()!;
    final loader = FontLoader('Roboto');
    for (final name in robotoSdkFontFiles) {
      final bytes = await robotoSdkFontFile(dir, name).readAsBytes();
      loader.addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  });

  testWidgets('a signed-out app opens the Welcome screen', (tester) async {
    await pumpMuonApp(tester);

    expect(find.byKey(WelcomeScreen.screenKey), findsOneWidget);
    expect(find.text('muon'), findsOneWidget);
    expect(
      find.text('Private chats, in circles you choose.'),
      findsOneWidget,
    );
    expect(find.text(Strings.continueWithGoogle), findsOneWidget);
    expect(find.text(Strings.continueWithEmail), findsOneWidget);
    expect(find.byKey(UsernameScreen.screenKey), findsNothing);
  });

  testWidgets('a signed-in user skips Welcome', (tester) async {
    await pumpMuonApp(
      tester,
      gateway: FakeSignInGateway(signedIn: true),
    );

    expect(find.byKey(UsernameScreen.screenKey), findsOneWidget);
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
    expect(find.byKey(UsernameScreen.screenKey), findsOneWidget);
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
    final buttons = tester.widgetList<MuonSignInChoice>(
      find.byType(MuonSignInChoice),
    );
    expect(buttons, hasLength(2));
    for (final button in buttons) {
      expect(button.onPressed, isNotNull);
    }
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

  void screenSize(WidgetTester tester, Size size, {double statusBar = 0}) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = FakeViewPadding(top: statusBar);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPadding);
  }

  Rect logoRect(WidgetTester tester) {
    return tester.getRect(find.byKey(MuonWelcomePicture.logoKey));
  }

  /// The rings end with the name of the largest, above "muon".
  void expectRingsAboveWords(WidgetTester tester) {
    expect(
      tester.getRect(find.text(Strings.work)).bottom,
      lessThanOrEqualTo(tester.getRect(find.text(Strings.appName)).top),
    );
  }

  void expectOnScreen(WidgetTester tester, Size size) {
    final screen = Offset.zero & size;
    for (final element in find.byType(MuonSignInChoice).evaluate()) {
      final button = tester.getRect(find.byWidget(element.widget));
      expect(screen.contains(button.topLeft), isTrue, reason: '$button');
      expect(
        screen.contains(button.bottomRight - const Offset(0.1, 0.1)),
        isTrue,
        reason: '$button',
      );
    }
  }

  testWidgets('the rings are at full size on the pictured phone', (
    tester,
  ) async {
    screenSize(tester, const Size(366, 758));
    await pumpMuonApp(tester);

    final rings = tester.getRect(find.byType(MuonWelcomePicture));
    // The centre of the rings, 252 below the status bar.
    expect(
      tester.getCenter(find.byKey(MuonWelcomePicture.logoKey)),
      Offset(183, rings.top + 252),
    );
    expect(
      tester.getSize(find.byKey(MuonWelcomePicture.logoKey)),
      const Size(80, 80),
    );
    expectOnScreen(tester, const Size(366, 758));
  });

  // The pictures are 366 wide. The rings grow and shrink with the width, so
  // every phone looks like them.
  for (final size in [
    const Size(360, 800),
    const Size(366, 792),
    const Size(412, 915),
    const Size(523, 1047),
  ]) {
    testWidgets('the rings scale with the width at $size', (tester) async {
      screenSize(tester, size, statusBar: 34);
      await pumpMuonApp(tester);

      final scale = size.width / 366;
      // The centre of the rings, 252 below the status bar in the pictures.
      final centre = Offset(size.width / 2, 34 + 252 * scale);
      final logo = logoRect(tester);
      expect(logo.center, offsetMoreOrLessEquals(centre, epsilon: 0.01));
      expect(logo.width, moreOrLessEquals(80 * scale, epsilon: 0.01));
      // Each name is on the bottom of its ring.
      for (final (name, radius) in [
        (Strings.family, 88),
        (Strings.friends, 146),
        (Strings.work, 204),
      ]) {
        expect(
          tester.getCenter(find.text(name)).dy,
          moreOrLessEquals(centre.dy + radius * scale, epsilon: 0.01),
          reason: name,
        );
      }
      expect(
        tester.getRect(find.widgetWithText(MuonAvatar, 'S')).width,
        moreOrLessEquals(46 * scale, epsilon: 0.01),
      );
      expectRingsAboveWords(tester);
      expectOnScreen(tester, size);
    });
  }

  testWidgets('the words and buttons are where the pictures have them', (
    tester,
  ) async {
    screenSize(tester, const Size(366, 792), statusBar: 34);
    await pumpMuonApp(tester);

    // Measured on screens/welcome-light.png, which is drawn at 1.5 times.
    expect(
      tester.getCenter(find.text(Strings.appName)).dy,
      moreOrLessEquals(569, epsilon: 1.5),
    );
    expect(
      tester.getCenter(find.text(Strings.welcomeTagline)).dy,
      moreOrLessEquals(611, epsilon: 1.5),
    );
  });

  for (final (size, textScale) in [
    (const Size(523, 800), 1.0),
    (const Size(366, 792), 2.0),
  ]) {
    testWidgets('little height at $size, text $textScale, shrinks the rings', (
      tester,
    ) async {
      screenSize(tester, size, statusBar: 34);
      await pumpMuonApp(tester, textScale: textScale);

      expect(tester.takeException(), isNull);
      expect(logoRect(tester).width, lessThan(80 * size.width / 366));
      expectRingsAboveWords(tester);
      expectOnScreen(tester, size);
    });
  }

  for (final (size, scale) in [
    (const Size(360, 560), 1.0),
    (const Size(360, 640), 2.0),
    (const Size(320, 568), 2.0),
    (const Size(640, 360), 1.0),
    (const Size(640, 360), 2.0),
  ]) {
    testWidgets('the rings shrink first at $size, text $scale', (tester) async {
      screenSize(tester, size);
      final gateway = FakeSignInGateway(nextResult: SignInResult.failed);
      await pumpMuonApp(tester, gateway: gateway, textScale: scale);
      expect(tester.takeException(), isNull);
      expectOnScreen(tester, size);

      await tester.tap(find.text(Strings.continueWithGoogle));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.ensureVisible(find.text(Strings.continueWithEmail));
      await tester.pumpAndSettle();
      expectOnScreen(tester, size);
    });
  }

  testWidgets('a screen reader skips the ring picture', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpMuonApp(tester);

    for (final label in ['Family', 'Friends', 'Work', 'M']) {
      expect(find.text(label), findsOneWidget);
      expect(find.bySemanticsLabel(label), findsNothing, reason: label);
    }
    semantics.dispose();
  });

  testWidgets('the rings stand still', (tester) async {
    await pumpMuonApp(tester);

    expect(tester.binding.hasScheduledFrame, isFalse);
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
    expect(
      find.widgetWithText(MuonErrorLine, Strings.signInFailed),
      findsOneWidget,
    );
    // Above the buttons.
    expect(
      tester.getBottomLeft(find.byType(MuonErrorLine)).dy,
      lessThanOrEqualTo(
        tester.getTopLeft(find.byType(MuonSignInChoice).first).dy,
      ),
    );
    expect(find.textContaining(leaked), findsNothing);
    expect(find.textContaining('token'), findsNothing);
    expect(find.byType(SnackBar), findsNothing);
  });
}
