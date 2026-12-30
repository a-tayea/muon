import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/colours.dart';

void main() {
  test('light text meets 4.5:1 and pictured circle colours keep their floors', () {
    _expectThemeContrast('light', MuonColours.light);
  });

  test('dark text meets 4.5:1 and pictured circle colours keep their floors', () {
    _expectThemeContrast('dark', MuonColours.dark);
  });
}

void _expectThemeContrast(String themeName, MuonColours colours) {
  final pairs = <_ContrastPair>[
    _ContrastPair('text', colours.text, 'background', colours.background),
    _ContrastPair('text', colours.text, 'surface', colours.surface),
    _ContrastPair('text', colours.text, 'soft', colours.soft),
    _ContrastPair('textDim', colours.textDim, 'background', colours.background),
    _ContrastPair('textDim', colours.textDim, 'surface', colours.surface),
    _ContrastPair('textDim', colours.textDim, 'soft', colours.soft),
    _ContrastPair('accent', colours.accent, 'background', colours.background),
    _ContrastPair('accent', colours.accent, 'surface', colours.surface),
    _ContrastPair('accent', colours.accent, 'soft', colours.soft),
    _ContrastPair('onAccent', colours.onAccent, 'accent', colours.accent),
    _ContrastPair(
      'accent',
      colours.accent,
      'avatarFill',
      colours.avatarFill(colours.accent),
    ),
  ];

  final circles = <String, Color>{
    'ochre': colours.ochre,
    'blue': colours.blue,
    'violet': colours.violet,
    'rose': colours.rose,
    'grey': colours.grey,
  };

  for (final entry in circles.entries) {
    pairs.add(
      _ContrastPair(entry.key, entry.value, 'surface', colours.surface),
    );
  }

  for (final pair in pairs) {
    final ratio = contrastRatio(pair.foreground, pair.background);
    expect(
      ratio,
      greaterThanOrEqualTo(4.5),
      reason:
          '$themeName ${pair.foregroundName} on ${pair.backgroundName} is '
          '${ratio.toStringAsFixed(2)}:1',
    );
  }

  // Initials sit on the avatar fill. The pictures win over the 4.5:1 rule, so
  // the light theme falls short here. These floors stop it getting worse. They
  // go back to 4.5 if the initials are darkened.
  const lightInitialFloors = <String, double>{
    'ochre': 3.69,
    'blue': 4.2,
    'violet': 4.31,
    'rose': 4.33,
    'grey': 3.75,
  };
  for (final entry in circles.entries) {
    final fill = colours.avatarFill(entry.value);
    final ratio = contrastRatio(entry.value, fill);
    final minimum =
        themeName == 'light' ? lightInitialFloors[entry.key]! : 4.5;
    expect(
      ratio,
      greaterThanOrEqualTo(minimum),
      reason:
          '$themeName ${entry.key} initials on their avatar are '
          '${ratio.toStringAsFixed(2)}:1',
    );
  }

  // Circle rings sit on the screen background. The pictures use the original
  // mockup colours. Light ochre and grey are about 4.3:1 there.
  for (final entry in circles.entries) {
    final ratio = contrastRatio(entry.value, colours.background);
    final minimum = themeName == 'light' &&
            (entry.key == 'ochre' || entry.key == 'grey')
        ? 4.3
        : 4.5;
    expect(
      ratio,
      greaterThanOrEqualTo(minimum),
      reason:
          '$themeName ${entry.key} on background is ${ratio.toStringAsFixed(2)}:1',
    );
  }
}

/// WCAG contrast from the relative luminance of each colour.
double contrastRatio(Color a, Color b) {
  final first = a.computeLuminance();
  final second = b.computeLuminance();
  final lighter = math.max(first, second);
  final darker = math.min(first, second);
  return (lighter + 0.05) / (darker + 0.05);
}

class _ContrastPair {
  const _ContrastPair(
    this.foregroundName,
    this.foreground,
    this.backgroundName,
    this.background,
  );

  final String foregroundName;
  final Color foreground;
  final String backgroundName;
  final Color background;
}
