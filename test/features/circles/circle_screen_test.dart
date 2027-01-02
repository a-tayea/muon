import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/choice_row.dart';
import 'package:muon/design/mode_label.dart';
import 'package:muon/design/strings.dart';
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

  Circle saved(String id) {
    return phone.circles.circles.singleWhere((circle) => circle.id == id);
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

  Future<void> tap(WidgetTester tester, String text) async {
    // The last one is on the screen in front.
    await tester.ensureVisible(find.text(text).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(text).last);
    await tester.pumpAndSettle();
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

  Future<void> openDelete(WidgetTester tester, String name) async {
    await tap(tester, name);
    await tester.tap(find.byTooltip(Strings.moreOptions));
    await tester.pumpAndSettle();
    await tap(tester, Strings.deleteCircle);
  }

  Future<void> back(WidgetTester tester) async {
    await tester.tap(find.byTooltip(Strings.back));
    await tester.pumpAndSettle();
  }

  testWidgets('a row opens its circle, without the tab bar', (tester) async {
    phone.circles.people['work'] = 9;
    await open(tester);

    await tap(tester, 'Work');

    expect(find.byKey(tabBarKey), findsNothing);
    expect(find.text(Strings.available), findsNWidgets(2));
    expect(find.text('Your work profile'), findsOneWidget);
    expect(find.text('9'), findsOneWidget);
    await back(tester);
    expect(find.byKey(tabBarKey), findsOneWidget);
  });

  testWidgets('the mode picker is dimmed and does nothing', (tester) async {
    await open(tester);
    await tap(tester, 'Work');

    final picker = find.byType(ModePicker);
    expect(
      tester
          .widget<Opacity>(
            find.descendant(of: picker, matching: find.byType(Opacity)),
          )
          .opacity,
      lessThan(1),
    );
    expect(
      find.descendant(of: picker, matching: find.byType(InkWell)),
      findsNothing,
    );
    expect(find.text(Strings.quietHelper), findsOneWidget);
  });

  for (final (label, read) in <(String, bool Function(Circle))>[
    (Strings.images, (c) => c.allowImage),
    (Strings.files, (c) => c.allowFile),
    (Strings.voiceNotes, (c) => c.allowVoice),
  ]) {
    testWidgets('$label is saved, sent and survives a restart', (tester) async {
      await open(tester);
      await tap(tester, 'Work');
      final before = read(saved('work'));

      await tap(tester, label);

      expect(read(saved('work')), !before);
      expect(isOn(tester, label), !before);
      expect(read(phone.circleServer.saved['work']!), !before);

      await open(tester);
      await tap(tester, 'Work');
      expect(isOn(tester, label), !before);
    });
  }

  for (final (label, read) in <(String, bool Function(Circle))>[
    (Strings.phoneNumber, (c) => c.showPhone),
    (Strings.lastSeen, (c) => c.showLastSeen),
    (Strings.whenTyping, (c) => c.showTyping),
    (Strings.whenRead, (c) => c.showReadReceipts),
    (Strings.whenDontDisturbEnds, (c) => c.showHoldUntil),
  ]) {
    testWidgets('$label is saved, sent and survives a restart', (tester) async {
      await open(tester);
      await tap(tester, 'Work');
      await tap(tester, 'Your work profile');
      expect(isOn(tester, label), isFalse);

      await tap(tester, label);

      expect(read(saved('work')), isTrue);
      expect(read(phone.circleServer.saved['work']!), isTrue);

      await open(tester);
      await tap(tester, 'Work');
      await tap(tester, 'Your work profile');
      expect(isOn(tester, label), isTrue);
    });
  }

  testWidgets('a switch is saved without a connection', (tester) async {
    phone.circleServer.beforeAnswer = () async => throw const Offline();
    await open(tester);
    await tap(tester, 'Work');

    await tap(tester, Strings.voiceNotes);

    expect(saved('work').allowVoice, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the bio is saved as it is typed, and sent after a pause', (
    tester,
  ) async {
    await open(tester);
    await tap(tester, 'Work');
    await tap(tester, 'Your work profile');

    await tester.enterText(find.byType(TextField), 'Mornings are best.');
    await tester.pump();

    expect(saved('work').bio, 'Mornings are best.');
    expect(phone.circleServer.calls, isEmpty);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(phone.circleServer.saved['work']!.bio, 'Mornings are best.');

    await open(tester);
    await tap(tester, 'Work');
    await tap(tester, 'Your work profile');
    expect(find.text('Mornings are best.'), findsOneWidget);
  });

  testWidgets('leaving sends the bio at once, at most 200 long', (
    tester,
  ) async {
    await open(tester);
    await tap(tester, 'Work');
    await tap(tester, 'Your work profile');

    await tester.enterText(find.byType(TextField), 'a' * 250);
    await tester.pump();
    await back(tester);

    expect(saved('work').bio, 'a' * 200);
    expect(phone.circleServer.saved['work']!.bio, 'a' * 200);
  });

  testWidgets('people and groups of a circle', (tester) async {
    phone.circles.members['work'] = [
      (accountId: 'h', name: 'Hana', username: 'hana_s'),
    ];
    phone.circles.groups['work'] = [
      (chatId: 'd', name: 'Design team', members: 6),
    ];
    await open(tester);
    await tap(tester, 'Work');

    await tap(tester, Strings.people);

    expect(find.text('People in Work'), findsOneWidget);
    expect(find.text('Hana'), findsOneWidget);
    expect(find.text('@hana_s'), findsOneWidget);
    expect(find.text(Strings.groups), findsOneWidget);
    expect(find.text('6 members'), findsOneWidget);
    expect(find.text(Strings.nobodyHere), findsNothing);
  });

  testWidgets('an empty circle says so', (tester) async {
    await open(tester);
    await tap(tester, 'Work');

    await tap(tester, Strings.people);

    expect(find.text(Strings.nobodyHere), findsOneWidget);
    expect(find.text(Strings.groups), findsNothing);
    // Dimmed until milestone 3.
    expect(
      tester
          .widget<OutlinedButton>(
            find.widgetWithText(OutlinedButton, Strings.addSomeone),
          )
          .onPressed,
      isNull,
    );
  });

  testWidgets('an empty circle is deleted without choosing', (tester) async {
    await open(tester);
    await openDelete(tester, 'Work');

    expect(find.text('Delete Work?'), findsOneWidget);
    expect(find.byType(MuonRadioRow), findsNothing);

    await tap(tester, 'Delete Work');

    expect(phone.circles.circles.map((c) => c.id), ['family', 'friends']);
    expect(phone.circleServer.saved.keys, ['family', 'friends']);
    expect(find.byKey(tabBarKey), findsOneWidget);
    expect(find.byType(ModeRow), findsNWidgets(2));
  });

  testWidgets('what a circle holds moves to the chosen one', (tester) async {
    phone.circles.members['work'] = [
      for (var i = 0; i < 5; i++)
        (accountId: '$i', name: 'P$i', username: 'p$i'),
    ];
    phone.circles.groups['work'] = [(chatId: 'g', name: 'G', members: 3)];
    await open(tester);
    await openDelete(tester, 'Work');

    expect(
      find.text(
        "First choose where its 5 people and 1 group go. They aren't told.",
      ),
      findsOneWidget,
    );
    expect(find.byType(MuonRadioRow), findsNWidgets(2));
    expect(find.text('Move to Family and delete'), findsOneWidget);

    await tap(tester, 'Friends');
    await tap(tester, 'Move to Friends and delete');

    expect(phone.circleServer.movedTo, 'friends');
    expect(phone.circles.members['friends'], hasLength(5));
    expect(phone.circles.groups['friends'], hasLength(1));
    expect(find.byType(ModeRow), findsNWidgets(2));
    expect(find.text('Available, 5 people'), findsOneWidget);
  });

  testWidgets('keeping a circle deletes nothing', (tester) async {
    await open(tester);
    await openDelete(tester, 'Work');

    await tap(tester, 'Keep Work');

    expect(find.text('Your work profile'), findsOneWidget);
    expect(phone.circles.circles, hasLength(3));
    expect(phone.circleServer.calls, isEmpty);
  });

  testWidgets('without a connection nothing is deleted', (tester) async {
    phone.circleServer.beforeAnswer = () async => throw const Offline();
    await open(tester);
    await openDelete(tester, 'Work');

    await tap(tester, 'Delete Work');

    expect(find.text(Strings.noConnection), findsOneWidget);
    expect(phone.circles.circles, hasLength(3));

    phone.circleServer.beforeAnswer = null;
    await tap(tester, 'Delete Work');
    expect(phone.circles.circles, hasLength(2));
  });

  testWidgets('the main circle cannot be deleted', (tester) async {
    await open(tester);
    await openDelete(tester, 'Family');

    expect(find.text(Strings.mainCircleStays('Family')), findsOneWidget);
    expect(find.byType(FilledButton), findsNothing);
    expect(find.text('Keep Family'), findsOneWidget);
  });

  for (final width in [366.0, 523.0]) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('nothing is cut off at $width wide, text scale $scale', (
        tester,
      ) async {
        const name = 'A circle with a very long name that has to wrap';
        phone.circles.circles = [
          ...phone.circles.circles,
          starterCircle(StarterCircle.others, id: 'long', name: name),
        ];
        phone.circles.members['long'] = [
          (accountId: 'h', name: 'Hana ' * 12, username: 'hana_s'),
        ];
        phone.circles.groups['long'] = [
          (chatId: 'd', name: 'Design ' * 12, members: 6),
        ];
        await open(tester, width: width, textScale: scale);
        await tester.scrollUntilVisible(
          find.text(name),
          100,
          scrollable: find.byType(Scrollable).first,
        );
        await tap(tester, name);
        Future<void> toEnd(String text) async {
          await tester.scrollUntilVisible(
            find.text(text),
            200,
            scrollable: find.byType(Scrollable).first,
          );
          expect(tester.takeException(), isNull);
        }

        await toEnd(Strings.people);
        await tap(tester, Strings.people);
        await toEnd(Strings.addSomeone);
        await back(tester);

        await tester.scrollUntilVisible(
          find.text('Your ${name.toLowerCase()} profile'),
          -100,
          scrollable: find.byType(Scrollable).first,
        );
        await tap(tester, 'Your ${name.toLowerCase()} profile');
        await toEnd(Strings.otherCirclesSeeNothing);
        await back(tester);

        await tester.tap(find.byTooltip(Strings.moreOptions));
        await tester.pumpAndSettle();
        await tap(tester, Strings.deleteCircle);
        await toEnd('Keep $name');
      });
    }
  }
}
