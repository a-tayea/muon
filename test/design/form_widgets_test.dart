import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/code_field.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/form_field.dart';
import 'package:muon/design/icons.dart';
import 'package:muon/design/theme.dart';

void main() {
  const colours = MuonColours.light;

  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    double textScale = 1,
  }) {
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    return tester.pumpWidget(
      MaterialApp(
        theme: MuonTheme.light(),
        home: Scaffold(
          body: Align(alignment: Alignment.topCenter, child: child),
        ),
      ),
    );
  }

  BorderSide side(InputBorder? border) => (border! as OutlineInputBorder).borderSide;

  InputDecoration decoration(WidgetTester tester) {
    return tester.widget<TextField>(find.byType(TextField)).decoration!;
  }

  testWidgets('a field has its label above and is 56 high', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await pump(tester, MuonFormField(label: 'Email', controller: controller));

    final label = tester.getRect(find.text('Email'));
    final field = tester.getRect(find.byType(TextField));
    expect(field.height, 56);
    expect(field.top - label.bottom, 8);
    expect(label.left - field.left, 4);
    // The 1 border and 16 of padding in the pictures.
    expect(tester.getRect(find.byType(EditableText)).left - field.left, 17);
    expect(find.bySemanticsLabel('Email'), findsOneWidget);
    expect(side(decoration(tester).enabledBorder).color, colours.line);
    expect(side(decoration(tester).enabledBorder).width, 1);
    expect(side(decoration(tester).focusedBorder).color, colours.accent);
    expect(side(decoration(tester).focusedBorder).width, 2);
    expect(find.byType(MuonErrorLine), findsNothing);
  });

  testWidgets('a field in error has a text border, not a red one', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await pump(
      tester,
      MuonFormField(
        label: 'Email',
        controller: controller,
        error: 'Enter a valid email address.',
      ),
    );

    for (final border in [
      decoration(tester).enabledBorder,
      decoration(tester).focusedBorder,
    ]) {
      expect(side(border).color, colours.text);
      expect(side(border).width, 2);
    }
    final field = tester.getRect(find.byType(TextField));
    final icon = tester.getRect(find.byType(MuonNoteIcon));
    final words = tester.getRect(find.text('Enter a valid email address.'));
    expect(icon.size, const Size(18, 18));
    expect(words.left - icon.right, 8);
    expect(words.top - field.bottom, 12);
  });

  testWidgets('a field grows at 200% text', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await pump(
      tester,
      MuonFormField(label: 'Email', controller: controller),
      textScale: 2,
    );

    expect(tester.getSize(find.byType(TextField)).height, greaterThan(56));
    expect(tester.takeException(), isNull);
  });

  testWidgets('a full code has no current box', (tester) async {
    final controller = TextEditingController(text: '419');
    addTearDown(controller.dispose);
    await pump(
      tester,
      MuonCodeField(controller: controller, length: 6, label: 'Code'),
    );

    List<double> borderWidths() {
      return tester
          .widgetList<Container>(
            find.descendant(
              of: find.byType(MuonCodeField),
              matching: find.byType(Container),
            ),
          )
          .map((box) => box.decoration)
          .whereType<BoxDecoration>()
          .map((box) => (box.border! as Border).top.width)
          .toList();
    }

    expect(borderWidths(), [1, 1, 1, 2, 1, 1]);

    controller.text = '419206';
    await tester.pump();

    expect(borderWidths(), [1, 1, 1, 1, 1, 1]);
  });

  testWidgets('a text link is 14, accent, and at least 48 to touch', (
    tester,
  ) async {
    var taps = 0;
    await pump(tester, MuonTextLink(label: 'Show', onPressed: () => taps++));

    final size = tester.getSize(find.byType(TextButton));
    expect(size.width, greaterThanOrEqualTo(48));
    expect(size.height, greaterThanOrEqualTo(48));
    final text = DefaultTextStyle.of(tester.element(find.text('Show'))).style;
    expect(text.fontSize, 14);
    expect(text.fontWeight, FontWeight.w500);
    expect(text.color, colours.accent);
    expect(text.decoration, isNot(TextDecoration.underline));

    await tester.tap(find.text('Show'));
    expect(taps, 1);
  });

  testWidgets('a field shows its help until there is an error', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    Future<void> build(String? error) {
      return pump(
        tester,
        MuonFormField(
          label: 'Username',
          help: 'Help',
          prefix: '@',
          error: error,
          controller: controller,
        ),
      );
    }

    await build(null);
    final field = tester.getRect(find.byType(TextField));
    expect(tester.getRect(find.text('Help')).top - field.bottom, 8);
    expect(tester.getRect(find.text('Help')).left - field.left, 4);
    // The dim "@" is in front of the text, even while it is empty.
    final at = tester.widget<Text>(find.text('@'));
    expect(at.style!.color, colours.textDim);
    expect(tester.getRect(find.text('@')).left - field.left, 17);
    // Shown without focus, 1 before what is typed.
    expect(
      tester.getRect(find.byType(EditableText)).left -
          tester.getRect(find.text('@')).right,
      moreOrLessEquals(1),
    );
    final opacity = tester.widget<AnimatedOpacity>(
      find.ancestor(
        of: find.text('@'),
        matching: find.byType(AnimatedOpacity),
      ),
    );
    expect(opacity.opacity, 1);
    expect(controller.text, isEmpty);

    await build('Not that one');
    expect(find.text('Help'), findsNothing);
    expect(find.text('Not that one'), findsOneWidget);
  });
}
