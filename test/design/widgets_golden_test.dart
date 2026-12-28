import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/avatar.dart';
import 'package:muon/design/buttons.dart';
import 'package:muon/design/card.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/dot.dart';
import 'package:muon/design/mode_label.dart';
import 'package:muon/design/row.dart';
import 'package:muon/design/switch.dart';
import 'package:muon/design/theme.dart';
import 'package:muon/domain/entities/mode.dart';

void main() {
  setUpAll(_loadRoboto);

  const cases = <_GoldenCase>[
    _GoldenCase('light', Brightness.light, 1),
    _GoldenCase('dark', Brightness.dark, 1),
    _GoldenCase('text_200', Brightness.light, 2),
  ];

  for (final golden in cases) {
    testWidgets('card ${golden.suffix}', (tester) async {
      await _pumpGolden(
        tester,
        golden,
        const MuonCard(
          child: MuonRow(title: 'Family', subtitle: 'Available'),
        ),
      );
      await _expectGolden(tester, 'card_${golden.suffix}');
    });

    testWidgets('row ${golden.suffix}', (tester) async {
      await _pumpGolden(
        tester,
        golden,
        MuonCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MuonRow(
                leading: MuonAvatar(
                  colour: _colours(golden).ochre,
                  initials: 'M',
                ),
                title: 'Mama',
                subtitle: 'Lunch is at two on Friday',
                preview: true,
                time: '10:12',
                unread: true,
                trailing: const MuonDot(),
              ),
              MuonRow(
                leading: MuonAvatar(
                  colour: _colours(golden).ochre,
                  initials: 'H',
                ),
                title: 'A long chat name that must wrap at large text',
                subtitle:
                    'A long preview that is allowed to end in an ellipsis when it does not fit',
                preview: true,
                time: 'Yesterday',
                divided: true,
              ),
            ],
          ),
        ),
      );
      await _expectGolden(tester, 'row_${golden.suffix}');
    });

    testWidgets('main button ${golden.suffix}', (tester) async {
      await _pumpGolden(
        tester,
        golden,
        MuonMainButton(label: 'Continue', onPressed: () {}),
      );
      await _expectGolden(tester, 'main_button_${golden.suffix}');
    });

    testWidgets('plain button ${golden.suffix}', (tester) async {
      await _pumpGolden(
        tester,
        golden,
        MuonPlainButton(label: 'Use another email', onPressed: () {}),
      );
      await _expectGolden(tester, 'plain_button_${golden.suffix}');
    });

    testWidgets('switch ${golden.suffix}', (tester) async {
      await _pumpGolden(
        tester,
        golden,
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            MuonSwitch(value: false, label: 'Voice notes', onChanged: (_) {}),
            const SizedBox(width: 16),
            MuonSwitch(value: true, label: 'Images', onChanged: (_) {}),
          ],
        ),
      );
      await _expectGolden(tester, 'switch_${golden.suffix}');
    });

    testWidgets('avatar ${golden.suffix}', (tester) async {
      final colours = _colours(golden);
      await _pumpGolden(
        tester,
        golden,
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            MuonAvatar(colour: colours.ochre, initials: 'M'),
            const SizedBox(width: 12),
            MuonAvatar(colour: colours.blue, initials: 'S'),
            const SizedBox(width: 12),
            MuonAvatar(colour: colours.grey),
          ],
        ),
      );
      await _expectGolden(tester, 'avatar_${golden.suffix}');
    });

    testWidgets('dot ${golden.suffix}', (tester) async {
      await _pumpGolden(tester, golden, const MuonDot());
      await _expectGolden(tester, 'dot_${golden.suffix}');
    });

    testWidgets('mode label ${golden.suffix}', (tester) async {
      final colours = _colours(golden);
      await _pumpGolden(
        tester,
        golden,
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ModeLabel(mode: Mode.available, colour: colours.ochre),
            const SizedBox(height: 12),
            ModeLabel(mode: Mode.quiet, colour: colours.blue),
            const SizedBox(height: 12),
            ModeLabel(
              mode: Mode.catchUp,
              colour: colours.grey,
              nextAt: '18:00',
            ),
            const SizedBox(height: 12),
            ModeLabel(
              mode: Mode.dontDisturb,
              colour: colours.violet,
              until: '17:00',
            ),
            const SizedBox(height: 12),
            ModeLabel(
              mode: Mode.available,
              colour: colours.rose,
              axis: ModeLabelAxis.below,
            ),
          ],
        ),
      );
      await _expectGolden(tester, 'mode_label_${golden.suffix}');
    });
  }
}

class _GoldenCase {
  const _GoldenCase(this.suffix, this.brightness, this.textScale);

  final String suffix;
  final Brightness brightness;
  final double textScale;
}

MuonColours _colours(_GoldenCase golden) {
  return golden.brightness == Brightness.dark
      ? MuonColours.dark
      : MuonColours.light;
}

Future<void> _pumpGolden(
  WidgetTester tester,
  _GoldenCase golden,
  Widget child,
) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(360, 800);
  addTearDown(tester.view.reset);

  final theme = golden.brightness == Brightness.dark
      ? MuonTheme.dark()
      : MuonTheme.light();
  final colours = _colours(golden);

  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: MediaQuery(
        data: MediaQueryData(
          size: const Size(360, 800),
          textScaler: TextScaler.linear(golden.textScale),
        ),
        child: Scaffold(
          backgroundColor: colours.background,
          body: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: RepaintBoundary(
                  key: const ValueKey('golden'),
                  child: ColoredBox(
                    color: colours.background,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: child,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _expectGolden(WidgetTester tester, String name) {
  return expectLater(
    find.byKey(const ValueKey('golden')),
    matchesGoldenFile('goldens/$name.png'),
  );
}

Future<void> _loadRoboto() async {
  final dir = _materialFonts();
  expect(dir, isNotNull, reason: 'Roboto ships with the Flutter SDK');
  final loader = FontLoader('Roboto');
  for (final weight in const ['regular', 'medium', 'bold']) {
    final bytes = await File('${dir!.path}/roboto-$weight.ttf').readAsBytes();
    loader.addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

Directory? _materialFonts() {
  final env = Platform.environment['FLUTTER_ROOT'];
  if (env != null) {
    final fromEnv = Directory('$env/bin/cache/artifacts/material_fonts');
    if (fromEnv.existsSync()) {
      return fromEnv;
    }
  }

  var dir = File(Platform.resolvedExecutable).parent;
  for (var i = 0; i < 8; i++) {
    final fromBin = Directory('${dir.path}/bin/cache/artifacts/material_fonts');
    if (fromBin.existsSync()) {
      return fromBin;
    }
    final fromCache = Directory('${dir.path}/cache/artifacts/material_fonts');
    if (fromCache.existsSync()) {
      return fromCache;
    }
    dir = dir.parent;
  }
  return null;
}
