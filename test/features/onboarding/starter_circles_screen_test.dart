import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/card.dart';
import 'package:muon/design/choice_row.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/features/home/home_screen.dart';
import 'package:muon/features/onboarding/main_circle_screen.dart';
import 'package:muon/features/onboarding/starter_circles_screen.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_phone.dart';
import '../../helpers/fake_sign_in_gateway.dart';
import '../../helpers/pump_muon_app.dart';

void main() {
  late FakePhone phone;

  setUp(() => phone = FakePhone()..store.account = testAccount());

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

  void screenSize(WidgetTester tester, Size size) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text));
    await tester.pumpAndSettle();
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  bool enabled(WidgetTester tester, String label) {
    return tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, label))
            .onPressed !=
        null;
  }

  List<String> radioRows(WidgetTester tester) {
    return [
      for (final row in tester.widgetList<MuonRadioRow>(
        find.byType(MuonRadioRow),
      ))
        row.title,
    ];
  }

  testWidgets('the screen says what the picture says', (tester) async {
    await open(tester);

    expect(find.byKey(StarterCirclesScreen.screenKey), findsOneWidget);
    for (final text in [
      'Start with a few circles',
      'Each circle has its own rules and quiet hours. Nobody sees which '
          'circle they are in.',
      'Family',
      'Can send text, images, files and voice',
      'Friends',
      'Work',
      'Others',
      'Can send text only',
      'You can rename, add or delete circles later.',
      'Continue with 3 circles',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    expect(find.text('Can send text, images and files'), findsNWidgets(2));
    expect(find.byTooltip(Strings.back), findsNothing);
    expect(
      [
        for (final row in tester.widgetList<MuonCheckRow>(
          find.byType(MuonCheckRow),
        ))
          row.checked,
      ],
      [true, true, true, false],
    );
  });

  testWidgets('a row is read with its choice', (tester) async {
    final handle = tester.ensureSemantics();
    await open(tester);

    expect(
      tester.getSemantics(find.text('Family')),
      isSemantics(hasCheckedState: true, isChecked: true),
    );
    expect(
      tester.getSemantics(find.text('Others')),
      isSemantics(hasCheckedState: true, isChecked: false),
    );
    handle.dispose();
  });

  testWidgets('with no circle, finishing is not possible', (tester) async {
    await open(tester);
    for (final name in ['Family', 'Friends', 'Work']) {
      await tap(tester, name);
    }

    expect(enabled(tester, 'Continue with 0 circles'), isFalse);
    await tester.tap(find.text('Continue with 0 circles'));
    await tester.pumpAndSettle();

    expect(find.byKey(StarterCirclesScreen.screenKey), findsOneWidget);
    expect(phone.circleServer.calls, isEmpty);
  });

  testWidgets('with one circle, it is made main and Home opens', (
    tester,
  ) async {
    final gateway = await open(tester);
    await tap(tester, 'Family');
    await tap(tester, 'Friends');

    await tap(tester, 'Continue with 1 circle');

    expect(find.byKey(HomeScreen.screenKey), findsOneWidget);
    expect(find.byKey(MainCircleScreen.screenKey), findsNothing);
    expect(phone.circleServer.names, ['Work']);
    expect(phone.circleServer.mainName, 'Work');

    await open(tester, gateway: gateway);
    expect(find.byKey(HomeScreen.screenKey), findsOneWidget);
    expect(find.byKey(StarterCirclesScreen.screenKey), findsNothing);
  });

  testWidgets('with several, the main one is chosen from them', (tester) async {
    await open(tester);

    await tap(tester, 'Continue with 3 circles');

    expect(find.byKey(MainCircleScreen.screenKey), findsOneWidget);
    for (final text in [
      'Which is your main circle?',
      "People you haven't added see your name and username. They see this "
          "circle's photo only if you make it public.",
      'You can change this later.',
      'Make Friends the main circle',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    expect(radioRows(tester), ['Family', 'Friends', 'Work']);
    // Nothing is made until the last step.
    expect(phone.circleServer.calls, isEmpty);

    await tap(tester, 'Work');
    await tap(tester, 'Make Work the main circle');

    expect(find.byKey(HomeScreen.screenKey), findsOneWidget);
    expect(phone.circleServer.names, ['Family', 'Friends', 'Work']);
    expect(phone.circleServer.mainName, 'Work');
  });

  testWidgets('back keeps the choices, and the main one follows them', (
    tester,
  ) async {
    await open(tester);
    await tap(tester, 'Others');
    await tap(tester, 'Continue with 4 circles');
    expect(radioRows(tester), ['Family', 'Friends', 'Work', 'Others']);

    await tester.tap(find.byTooltip(Strings.back));
    await tester.pumpAndSettle();
    await tap(tester, 'Friends');
    await tap(tester, 'Continue with 3 circles');

    expect(radioRows(tester), ['Family', 'Work', 'Others']);
    expect(find.text('Make Family the main circle'), findsOneWidget);
  });

  testWidgets("the system's back returns to the circles", (tester) async {
    await open(tester);
    await tap(tester, 'Continue with 3 circles');

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byKey(StarterCirclesScreen.screenKey), findsOneWidget);
    expect(find.byKey(MainCircleScreen.screenKey), findsNothing);
  });

  testWidgets('offline, it says so and trying again finishes', (tester) async {
    phone.circleServer.failures['create Family'] = const Offline();
    final gateway = await open(tester);
    await tap(tester, 'Continue with 3 circles');
    await tap(tester, 'Make Friends the main circle');

    expect(find.byKey(MainCircleScreen.screenKey), findsOneWidget);
    expect(find.text(Strings.noConnection), findsOneWidget);

    // Closed midway, it is still the circles step.
    await open(tester, gateway: gateway);
    expect(find.byKey(StarterCirclesScreen.screenKey), findsOneWidget);
    expect(find.byType(MuonErrorLine), findsNothing);

    phone.circleServer.failures.clear();
    await tap(tester, 'Continue with 3 circles');
    await tap(tester, 'Make Friends the main circle');

    expect(find.byKey(HomeScreen.screenKey), findsOneWidget);
    expect(phone.circleServer.names, ['Family', 'Friends', 'Work']);
  });

  testWidgets('any other failure says the circles were not made', (
    tester,
  ) async {
    phone.circleServer.failures['create Family'] = const Unknown();
    await open(tester);
    await tap(tester, 'Friends');
    await tap(tester, 'Work');

    await tap(tester, 'Continue with 1 circle');

    expect(find.text(Strings.circlesNotMade), findsOneWidget);
    expect(enabled(tester, 'Continue with 1 circle'), isTrue);
  });

  testWidgets('while the circles are made, nothing can be changed', (
    tester,
  ) async {
    final answer = Completer<void>();
    phone.circleServer.beforeAnswer = () => answer.future;
    await open(tester);
    await tap(tester, 'Continue with 3 circles');
    await tap(tester, 'Make Friends the main circle');

    expect(enabled(tester, 'Make Friends the main circle'), isFalse);
    await tester.tap(find.text('Work'));
    await tester.tap(find.byTooltip(Strings.back));
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byKey(MainCircleScreen.screenKey), findsOneWidget);
    expect(find.text('Make Friends the main circle'), findsOneWidget);

    answer.complete();
    await tester.pumpAndSettle();

    expect(find.byKey(HomeScreen.screenKey), findsOneWidget);
    expect(phone.circleServer.mainName, 'Friends');
  });

  for (final width in [366.0, 523.0]) {
    testWidgets('at $width wide, both steps fit the screen', (tester) async {
      screenSize(tester, Size(width, 792));
      await open(tester);
      await tap(tester, 'Others');

      // The card sits 24 from both edges, and the button under it.
      final card = tester.getRect(find.byType(MuonCard));
      expect((card.left, card.right), (24, width - 24));
      final button = tester.getRect(find.byType(FilledButton));
      expect((button.left, button.right), (24, width - 24));
      expect(button.bottom, 792 - 28);

      await tap(tester, 'Continue with 4 circles');
      expect(tester.getRect(find.byType(MuonCard)).right, width - 24);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('both steps stay usable at 200% text', (tester) async {
    screenSize(tester, const Size(360, 640));
    await open(tester, textScale: 2);
    await tap(tester, 'Others');

    await tap(tester, 'Continue with 4 circles');
    await tap(tester, 'Others');
    await tap(tester, 'Make Others the main circle');

    expect(tester.takeException(), isNull);
    expect(find.byKey(HomeScreen.screenKey), findsOneWidget);
    expect(phone.circleServer.mainName, 'Others');
  });
}
