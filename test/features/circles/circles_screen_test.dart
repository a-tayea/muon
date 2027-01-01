import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/mode_label.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/tab_bar.dart';
import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/mode.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/starter_circles.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_phone.dart';
import '../../helpers/fake_sign_in_gateway.dart';
import '../../helpers/pump_muon_app.dart';

/// A circle as the phone saves it. The first one is the main circle.
Circle _circle(
  String name, {
  int place = 0,
  Mode mode = Mode.available,
  Mode? overrideMode,
  DateTime? overrideEndsAt,
  DateTime? nextChangeAt,
}) {
  final plain = starterCircle(StarterCircle.family, id: name, name: name);
  return Circle(
    id: plain.id,
    name: plain.name,
    colour: StarterCircle.values[place % 4].colour,
    icon: plain.icon,
    sortOrder: place,
    isMain: place == 0,
    photoPublic: false,
    showPhone: false,
    showLastSeen: false,
    showTyping: false,
    showReadReceipts: false,
    showHoldUntil: false,
    allowVoice: true,
    allowImage: true,
    allowFile: true,
    autoDownloadImages: false,
    autoDownloadFiles: false,
    mode: mode,
    overrideMode: overrideMode,
    overrideEndsAt: overrideEndsAt,
    nextChangeAt: nextChangeAt,
  );
}

void main() {
  late FakePhone phone;

  setUp(() {
    phone = FakePhone()
      ..store.account = testAccount()
      ..circles.circles = [
        _circle('Family'),
        _circle('Friends', place: 1),
        _circle('Work', place: 2),
        _circle('Others', place: 3),
      ];
  });

  Future<void> openCircles(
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

  /// Each row's name and the line under it, from the top.
  List<(String, String)> rows(WidgetTester tester) {
    return [
      for (final row in find.byType(ModeRow).evaluate())
        () {
          final texts = tester
              .widgetList<Text>(
                find.descendant(
                  of: find.byWidget(row.widget),
                  matching: find.byType(Text),
                ),
              )
              .map((text) => text.data!)
              .toList();
          return (texts[0], texts[1]);
        }(),
    ];
  }

  testWidgets('saved circles show without a connection', (tester) async {
    phone.circleServer.beforeAnswer = () async => throw const Offline();
    phone.circles.people['Family'] = 1;
    phone.circles.people['Friends'] = 14;

    await openCircles(tester);

    expect(find.text(Strings.circlesIntro), findsOneWidget);
    expect(rows(tester), [
      ('Family', 'Available, 1 person'),
      ('Friends', 'Available, 14 people'),
      ('Work', 'Available, 0 people'),
      ('Others', 'Available, 0 people'),
    ]);
    expect(phone.circleServer.calls, isEmpty);
  });

  testWidgets('a change appears at once', (tester) async {
    await openCircles(tester);

    await phone.circles.replaceAll([
      _circle('Study', place: 1),
      _circle('Home', mode: Mode.quiet),
    ]);
    await tester.pumpAndSettle();

    expect(rows(tester), [
      ('Home', 'Quiet, 0 people'),
      ('Study', 'Available, 0 people'),
    ]);
    expect(find.text('Work'), findsNothing);
  });

  testWidgets('every ring has its mode in words', (tester) async {
    tester.platformDispatcher.alwaysUse24HourFormatTestValue = true;
    addTearDown(tester.platformDispatcher.clearAlwaysUse24HourTestValue);
    // Local times, as they are shown, saved in UTC.
    final five = DateTime(2027, 1, 1, 17).toUtc();
    final six = DateTime(2027, 1, 1, 18).toUtc();
    phone.circles.circles = [
      _circle('A'),
      _circle('B', place: 1, mode: Mode.quiet, nextChangeAt: five),
      _circle(
        'C',
        place: 2,
        mode: Mode.dontDisturb,
        overrideMode: Mode.dontDisturb,
        overrideEndsAt: five,
        nextChangeAt: six,
      ),
      // On until turned off, though something else changes later.
      _circle(
        'D',
        place: 3,
        mode: Mode.dontDisturb,
        overrideMode: Mode.dontDisturb,
        nextChangeAt: six,
      ),
      _circle('E', place: 4, mode: Mode.dontDisturb, nextChangeAt: five),
      _circle('F', place: 5, mode: Mode.catchUp, nextChangeAt: six),
      _circle('G', place: 6, mode: Mode.catchUp),
    ];

    await openCircles(tester);

    expect(rows(tester), [
      ('A', 'Available, 0 people'),
      ('B', 'Quiet, 0 people'),
      ('C', "Don't Disturb until 17:00, 0 people"),
      ('D', "Don't Disturb, 0 people"),
      ('E', "Don't Disturb until 17:00, 0 people"),
      ('F', 'Catch-up, next at 18:00, 0 people'),
      ('G', 'Catch-up, 0 people'),
    ]);
  });

  testWidgets('New circle is dimmed until it has a screen', (tester) async {
    await openCircles(tester);

    final button = tester.widget<OutlinedButton>(
      find.widgetWithText(OutlinedButton, Strings.newCircle),
    );
    expect(button.onPressed, isNull);
  });

  for (final width in [366.0, 523.0]) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('nothing is cut off at $width wide, text scale $scale', (
        tester,
      ) async {
        phone.circles.circles = [
          _circle('A circle with a very long name that has to wrap'),
          _circle(
            'Work',
            place: 1,
            mode: Mode.dontDisturb,
            nextChangeAt: DateTime(2027, 1, 1, 17).toUtc(),
          ),
        ];

        await openCircles(tester, width: width, textScale: scale);
        await tester.scrollUntilVisible(
          find.text(Strings.newCircle),
          200,
          scrollable: find.byType(Scrollable).last,
        );

        expect(tester.takeException(), isNull);
        final button = tester.getRect(find.byType(OutlinedButton));
        expect(button.left, 12);
        expect(button.right, width - 12);
      });
    }
  }
}
