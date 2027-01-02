import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/mode_label.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/swatch.dart';
import 'package:muon/design/switch.dart';
import 'package:muon/design/tab_bar.dart';
import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/starter_circles.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_phone.dart';
import '../../helpers/fake_sign_in_gateway.dart';
import '../../helpers/pump_muon_app.dart';

void main() {
  late FakePhone phone;

  Circle named(String name) {
    return phone.circles.circles.singleWhere((circle) => circle.name == name);
  }

  setUp(() {
    phone = FakePhone()
      ..store.account = testAccount()
      ..circles.circles = [
        starterCircle(
          StarterCircle.family,
          id: 'family',
          name: 'Family',
          isMain: true,
        ),
        starterCircle(StarterCircle.friends, id: 'friends', name: 'Friends'),
        starterCircle(StarterCircle.work, id: 'work', name: 'Work'),
      ];
  });

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(text).last);
    await tester.pumpAndSettle();
  }

  Future<void> open(
    WidgetTester tester, {
    double textScale = 1,
    double width = 366,
  }) async {
    tester.view.physicalSize = Size(width, 792);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await pumpMuonApp(
      tester,
      gateway: FakeSignInGateway(signedIn: true),
      phone: phone,
      textScale: textScale,
    );
    await tester.tap(
      find.descendant(
        of: find.byKey(tabBarKey),
        matching: find.text(Strings.circles),
      ),
    );
    await tester.pumpAndSettle();
  }

  /// muon comes back to the front, which sends what the server does not have.
  Future<void> leaveAndReturn(WidgetTester tester) async {
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pumpAndSettle();
  }

  Future<void> openNew(WidgetTester tester) async {
    await open(tester);
    await tap(tester, Strings.newCircle);
  }

  Future<void> openRename(WidgetTester tester, String name) async {
    await open(tester);
    await tap(tester, name);
    await tester.tap(find.byTooltip(Strings.moreOptions));
    await tester.pumpAndSettle();
    await tap(tester, Strings.nameAndColour);
  }

  Future<void> type(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.pumpAndSettle();
  }

  FilledButton mainButton(WidgetTester tester) {
    return tester.widget<FilledButton>(find.byType(FilledButton));
  }

  String chosenColour(WidgetTester tester) {
    return tester
        .widgetList<MuonSwatch>(find.byType(MuonSwatch))
        .singleWhere((swatch) => swatch.chosen)
        .name;
  }

  bool isOn(WidgetTester tester, String label) {
    return tester
        .widget<MuonSwitch>(
          find.byWidgetPredicate(
            (widget) => widget is MuonSwitch && widget.label == label,
          ),
        )
        .value;
  }

  testWidgets('the screen opens with the first free colour and R-TYPE-4', (
    tester,
  ) async {
    await openNew(tester);

    expect(find.byKey(tabBarKey), findsNothing);
    expect(find.text(Strings.onlyYouSeeName), findsOneWidget);
    expect(find.text(Strings.startsAvailable), findsOneWidget);
    expect(chosenColour(tester), 'Rose');
    expect(isOn(tester, Strings.images), isTrue);
    expect(isOn(tester, Strings.files), isTrue);
    expect(isOn(tester, Strings.voiceNotes), isFalse);
    expect(find.text(Strings.create), findsOneWidget);
    expect(mainButton(tester).onPressed, isNull);
  });

  testWidgets('a new circle shows last, and reaches the server', (
    tester,
  ) async {
    await openNew(tester);
    await type(tester, '  Study ');
    await tap(tester, 'Grey');
    await tap(tester, Strings.voiceNotes);

    await tap(tester, 'Create Study');

    final study = named('Study');
    expect(study.colour, 'grey');
    expect((study.allowImage, study.allowVoice), (true, true));
    expect(study.isMain, isFalse);
    expect(phone.circleServer.saved[study.id]!.name, 'Study');
    // Its own screen, where quiet hours will be set.
    expect(find.text('Your study profile'), findsOneWidget);
    await tester.tap(find.byTooltip(Strings.back));
    await tester.pumpAndSettle();
    expect(
      tester.widgetList<ModeRow>(find.byType(ModeRow)).last.title,
      'Study',
    );
  });

  testWidgets('made offline it shows at once and is sent later', (
    tester,
  ) async {
    phone.circleServer.beforeAnswer = () async => throw const Offline();
    await openNew(tester);
    await type(tester, 'Study');

    await tap(tester, 'Create Study');

    expect(named('Study').colour, 'rose');
    expect(find.text('Your study profile'), findsOneWidget);
    expect(phone.circleServer.saved, isEmpty);
    expect(tester.takeException(), isNull);

    // Closed and opened again before the server has heard.
    await open(tester);
    expect(find.text('Study'), findsOneWidget);
    expect(phone.circleServer.saved, isEmpty);

    phone.circleServer.beforeAnswer = null;
    await leaveAndReturn(tester);
    expect(phone.circleServer.names, contains('Study'));
  });

  testWidgets('no name and a name over 30 characters are refused', (
    tester,
  ) async {
    await openNew(tester);

    await type(tester, '   ');
    expect(mainButton(tester).onPressed, isNull);
    expect(find.text(Strings.circleNameTooLong), findsNothing);

    await type(tester, 'a' * 31);
    expect(mainButton(tester).onPressed, isNull);
    expect(find.text(Strings.circleNameTooLong), findsOneWidget);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(phone.circles.circles, hasLength(3));

    await type(tester, 'a' * 30);
    expect(find.text(Strings.circleNameTooLong), findsNothing);
    expect(mainButton(tester).onPressed, isNotNull);
  });

  testWidgets('a name of 30 emoji saves, and of 31 is refused', (
    tester,
  ) async {
    final name = '❤️' * 30;
    await openNew(tester);

    await type(tester, '❤️' * 31);
    expect(find.text('Use 30 characters or fewer.'), findsOneWidget);
    expect(mainButton(tester).onPressed, isNull);

    await type(tester, name);

    await tap(tester, Strings.createCircle(name));

    expect(named(name).colour, 'rose');
    expect(phone.circleServer.names, contains(name));
  });

  testWidgets('renaming changes only the name and colour', (tester) async {
    final before = named('Work');
    await openRename(tester, 'Work');

    expect(find.text(Strings.nameAndColour), findsOneWidget);
    expect(find.byType(MuonSwitch), findsNothing);
    expect(find.text(Strings.startsAvailable), findsNothing);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      'Work',
    );
    expect(chosenColour(tester), 'Violet');

    await type(tester, 'Office');
    await tap(tester, 'Blue');
    await tap(tester, Strings.save);

    expect(
      named('Office'),
      before.copyWith(name: 'Office', colour: 'blue'),
    );
    expect(phone.circleServer.saved['work']!.name, 'Office');
    expect(find.text('Your office profile'), findsOneWidget);
  });

  testWidgets('renaming offline shows at once and is sent later', (
    tester,
  ) async {
    phone.circleServer.beforeAnswer = () async => throw const Offline();
    await openRename(tester, 'Work');
    await type(tester, 'Office');

    await tap(tester, Strings.save);

    expect(find.text('Your office profile'), findsOneWidget);
    expect(phone.circleServer.saved, isEmpty);

    await open(tester);
    expect(find.text('Office'), findsOneWidget);
    expect(find.text('Work'), findsNothing);

    phone.circleServer.beforeAnswer = null;
    await leaveAndReturn(tester);
    expect(phone.circleServer.saved['work']!.name, 'Office');
  });

  testWidgets('a circle cannot be renamed to nothing', (tester) async {
    await openRename(tester, 'Work');

    await type(tester, '');

    expect(mainButton(tester).onPressed, isNull);
  });

  testWidgets('a screen reader hears which colour is chosen', (tester) async {
    final semantics = tester.ensureSemantics();
    await openNew(tester);

    expect(
      tester.getSemantics(find.bySemanticsLabel('Rose')),
      isSemantics(
        isChecked: true,
        isInMutuallyExclusiveGroup: true,
        hasTapAction: true,
      ),
    );
    semantics.dispose();
  });

  for (final width in [366.0, 523.0]) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('nothing is cut off at $width wide, text scale $scale', (
        tester,
      ) async {
        await open(tester, width: width, textScale: scale);
        await tester.scrollUntilVisible(
          find.text(Strings.newCircle),
          200,
          scrollable: find.byType(Scrollable).last,
        );
        await tap(tester, Strings.newCircle);
        await type(tester, 'A name that is much too long to fit');

        await tester.ensureVisible(find.byType(FilledButton));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        final button = tester.getRect(find.byType(FilledButton));
        expect((button.left, button.right), (12, width - 12));
        for (final swatch in find.byType(MuonSwatch).evaluate()) {
          final box = swatch.renderObject! as RenderBox;
          expect(box.size.width, greaterThanOrEqualTo(48));
        }
      });
    }
  }
}
