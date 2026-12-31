import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/avatar.dart';
import 'package:muon/design/buttons.dart';
import 'package:muon/design/card.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/dot.dart';
import 'package:muon/design/icons.dart';
import 'package:muon/design/mode_label.dart';
import 'package:muon/design/row.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/switch.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/design/theme.dart';
import 'package:muon/domain/entities/mode.dart';

void main() {
  testWidgets('ModeLabel always draws the words with the ring', (tester) async {
    await tester.pumpWidget(
      _app(
        child: Column(
          children: [
            ModeLabel(mode: Mode.available, colour: MuonColours.light.ochre),
            ModeLabel(mode: Mode.quiet, colour: MuonColours.light.blue),
            ModeLabel(
              mode: Mode.catchUp,
              colour: MuonColours.light.grey,
              nextAt: '18:00',
            ),
            ModeLabel(
              mode: Mode.dontDisturb,
              colour: MuonColours.light.violet,
              until: '17:00',
            ),
            ModeLabel(
              mode: Mode.dontDisturb,
              colour: MuonColours.light.violet,
            ),
          ],
        ),
      ),
    );

    expect(find.text(Strings.available), findsOneWidget);
    expect(find.text(Strings.quiet), findsOneWidget);
    expect(find.text(Strings.catchUpNextAt('18:00')), findsOneWidget);
    expect(find.text(Strings.dontDisturbUntil('17:00')), findsOneWidget);
    expect(find.text(Strings.dontDisturb), findsOneWidget);
    expect(find.byType(CustomPaint), findsWidgets);
  });

  test('the mode ring is not a public widget', () {
    final source = File('lib/design/mode_label.dart').readAsStringSync();
    expect(source, contains('class _ModeRing'));
    expect(
      RegExp(r'^class (?!_)\w*Ring', multiLine: true).hasMatch(source),
      isFalse,
    );

    final designFiles = Directory('lib/design')
        .listSync()
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));
    for (final file in designFiles) {
      final text = file.readAsStringSync();
      expect(
        RegExp(r'^class (?!_)\w*Ring', multiLine: true).hasMatch(text),
        isFalse,
        reason: file.path,
      );
    }
  });

  testWidgets('a row grows at 200% text and keeps the title visible', (
    tester,
  ) async {
    const title = 'A long chat name that wraps when the text is doubled';
    Future<double> pump(double scale) async {
      await tester.pumpWidget(
        _app(
          textScale: scale,
          child: const SizedBox(
            width: 280,
            child: MuonRow(
              title: title,
              subtitle: 'A preview that may be cut off when it is long enough',
              preview: true,
              time: '10:12',
            ),
          ),
        ),
      );
      return tester.getSize(find.byType(MuonRow)).height;
    }

    final normal = await pump(1);
    final doubled = await pump(2);
    expect(doubled, greaterThan(normal));
    expect(tester.takeException(), isNull);

    final titleParagraph = tester.renderObject<RenderParagraph>(
      find.text(title),
    );
    expect(titleParagraph.didExceedMaxLines, isFalse);
    expect(find.text(title), findsOneWidget);
    expect(find.text('10:12'), findsOneWidget);
  });

  testWidgets('the switch reports its new value', (tester) async {
    var value = false;
    await tester.pumpWidget(
      _app(
        child: StatefulBuilder(
          builder: (context, setState) {
            return MuonSwitch(
              value: value,
              label: 'Images',
              onChanged: (next) => setState(() => value = next),
            );
          },
        ),
      ),
    );

    await tester.tap(find.byType(MuonSwitch));
    await tester.pump();
    expect(value, isTrue);
  });

  testWidgets('avatar initials use the pictured 15 medium style', (tester) async {
    await tester.pumpWidget(
      _app(
        child: MuonAvatar(colour: MuonColours.light.ochre, initials: 'M'),
      ),
    );

    final text = tester.widget<Text>(find.text('M'));
    expect(text.style?.fontSize, MuonTextStyles.avatarInitialSize);
    expect(text.style?.fontWeight, MuonTextStyles.medium);
    expect(
      text.style?.color,
      MuonColours.light.avatarInitial(MuonColours.light.ochre),
    );
  });

  testWidgets('tab icons paint the four pictured glyphs', (tester) async {
    await tester.pumpWidget(
      _app(
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            MuonTabIcon(kind: MuonTabIconKind.home, colour: Color(0xFF5F6A66)),
            MuonTabIcon(kind: MuonTabIconKind.circles, colour: Color(0xFF5F6A66)),
            MuonTabIcon(
              kind: MuonTabIconKind.assistant,
              colour: Color(0xFF5F6A66),
            ),
            MuonTabIcon(
              kind: MuonTabIconKind.settings,
              colour: Color(0xFF5F6A66),
            ),
          ],
        ),
      ),
    );

    expect(find.byType(MuonTabIcon), findsNWidgets(4));
    expect(
      find.descendant(
        of: find.byType(MuonTabIcon),
        matching: find.byType(CustomPaint),
      ),
      findsNWidgets(4),
    );
  });

  testWidgets('a blank avatar has no initials', (tester) async {
    await tester.pumpWidget(
      _app(
        child: MuonAvatar(colour: MuonColours.light.ochre),
      ),
    );

    expect(find.byType(Text), findsNothing);
    expect(find.byType(MuonAvatar), findsOneWidget);
  });

  testWidgets('a disabled main button uses dim text on the line fill', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        child: const SizedBox(
          width: 280,
          child: MuonMainButton(label: 'Continue'),
        ),
      ),
    );

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    final states = <WidgetState>{WidgetState.disabled};
    expect(
      button.style?.foregroundColor?.resolve(states),
      MuonColours.light.textDim,
    );
    expect(
      button.style?.backgroundColor?.resolve(states),
      MuonColours.light.line,
    );
  });

  testWidgets('the card, buttons and dot use the theme tokens', (tester) async {
    await tester.pumpWidget(
      _app(
        child: const Column(
          children: [
            MuonCard(child: SizedBox(height: 48, width: 200)),
            MuonMainButton(label: 'Continue'),
            MuonPlainButton(label: 'Use another email'),
            MuonDot(),
          ],
        ),
      ),
    );

    expect(find.byType(MuonCard), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
    expect(find.text('Use another email'), findsOneWidget);
    expect(find.byType(MuonDot), findsOneWidget);
    expect(tester.getSize(find.byType(MuonDot)), const Size(8, 8));
  });
}

Widget _app({required Widget child, double textScale = 1}) {
  return MaterialApp(
    theme: MuonTheme.light(),
    builder: (context, navigator) {
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(textScale),
        ),
        child: navigator!,
      );
    },
    home: Scaffold(
      body: Center(
        child: SingleChildScrollView(child: child),
      ),
    ),
  );
}
