import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Named colours for one theme. Hex values live only in this file.
@immutable
class MuonColours extends ThemeExtension<MuonColours> {
  const MuonColours({
    required this.background,
    required this.surface,
    required this.line,
    required this.text,
    required this.textDim,
    required this.accent,
    required this.onAccent,
    required this.soft,
    required this.ochre,
    required this.blue,
    required this.violet,
    required this.rose,
    required this.grey,
    required this.edge,
  });

  /// Google's own four colours, for its "G". Never used for anything else.
  static const googleRed = Color(0xFFEA4335);
  static const googleBlue = Color(0xFF4285F4);
  static const googleYellow = Color(0xFFFBBC05);
  static const googleGreen = Color(0xFF34A853);

  /// Mix used for avatar fills: 18% circle colour on [surface].
  static const avatarFillMix = 0.18;

  static const light = MuonColours(
    background: Color(0xFFF5F7F6),
    surface: Color(0xFFFFFFFF),
    line: Color(0xFFE3E8E6),
    text: Color(0xFF1D2422),
    textDim: Color(0xFF5F6A66),
    accent: Color(0xFF2C6658),
    onAccent: Color(0xFFFFFFFF),
    soft: Color(0xFFDDEAE5),
    ochre: Color(0xFF9A6B2F),
    blue: Color(0xFF3F6F94),
    violet: Color(0xFF66639A),
    rose: Color(0xFF965468),
    grey: Color(0xFF6C7672),
    edge: Color(0xFF747775),
  );

  static const dark = MuonColours(
    background: Color(0xFF111514),
    surface: Color(0xFF1A1F1E),
    line: Color(0xFF2A312F),
    text: Color(0xFFE5EAE8),
    textDim: Color(0xFF9AA5A1),
    accent: Color(0xFF8AC4B3),
    onAccent: Color(0xFF10201B),
    soft: Color(0xFF22342E),
    ochre: Color(0xFFD3A668),
    blue: Color(0xFF86B2D3),
    violet: Color(0xFFA9A6D8),
    rose: Color(0xFFD69AAE),
    grey: Color(0xFFA3ADA9),
    edge: Color(0xFF8E918F),
  );

  final Color background;
  final Color surface;
  final Color line;
  final Color text;
  final Color textDim;
  final Color accent;
  final Color onAccent;
  final Color soft;
  final Color ochre;
  final Color blue;
  final Color violet;
  final Color rose;
  final Color grey;

  /// The border of the Google button only.
  final Color edge;

  List<Color> get circleColours => [ochre, blue, violet, rose, grey];

  /// The colour a circle saved as [name]. Grey for one this version does not
  /// know.
  Color circleColour(String name) {
    return switch (name) {
      'ochre' => ochre,
      'blue' => blue,
      'violet' => violet,
      'rose' => rose,
      _ => grey,
    };
  }

  Color avatarFill(Color circle) {
    return Color.alphaBlend(
      circle.withValues(alpha: avatarFillMix),
      surface,
    );
  }

  /// Smallest contrast allowed for text on its background.
  static const minTextContrast = 4.5;

  /// The colour for initials on [avatarFill]. Rings keep the pictured circle
  /// colour. Initials are small text, so a circle colour that falls short is
  /// moved towards [text] in 5% steps until it reaches [minTextContrast].
  Color avatarInitial(Color circle) {
    final fill = avatarFill(circle);
    for (var step = 0; step < 20; step++) {
      final colour = Color.alphaBlend(
        text.withValues(alpha: step * 0.05),
        circle,
      );
      if (contrastRatio(colour, fill) >= minTextContrast) {
        return colour;
      }
    }
    return text;
  }

  /// WCAG contrast from the relative luminance of each colour.
  static double contrastRatio(Color a, Color b) {
    final first = a.computeLuminance();
    final second = b.computeLuminance();
    return (math.max(first, second) + 0.05) / (math.min(first, second) + 0.05);
  }

  static MuonColours of(BuildContext context) {
    final colours = Theme.of(context).extension<MuonColours>();
    assert(colours != null, 'MuonColours is missing from ThemeData');
    return colours!;
  }

  @override
  bool operator ==(Object other) {
    return other is MuonColours &&
        other.background == background &&
        other.surface == surface &&
        other.line == line &&
        other.text == text &&
        other.textDim == textDim &&
        other.accent == accent &&
        other.onAccent == onAccent &&
        other.soft == soft &&
        other.ochre == ochre &&
        other.blue == blue &&
        other.violet == violet &&
        other.rose == rose &&
        other.grey == grey &&
        other.edge == edge;
  }

  @override
  int get hashCode => Object.hash(
        background,
        surface,
        line,
        text,
        textDim,
        accent,
        onAccent,
        soft,
        ochre,
        blue,
        violet,
        rose,
        grey,
        edge,
      );

  @override
  MuonColours copyWith({
    Color? background,
    Color? surface,
    Color? line,
    Color? text,
    Color? textDim,
    Color? accent,
    Color? onAccent,
    Color? soft,
    Color? ochre,
    Color? blue,
    Color? violet,
    Color? rose,
    Color? grey,
    Color? edge,
  }) {
    return MuonColours(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      line: line ?? this.line,
      text: text ?? this.text,
      textDim: textDim ?? this.textDim,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      soft: soft ?? this.soft,
      ochre: ochre ?? this.ochre,
      blue: blue ?? this.blue,
      violet: violet ?? this.violet,
      rose: rose ?? this.rose,
      grey: grey ?? this.grey,
      edge: edge ?? this.edge,
    );
  }

  @override
  MuonColours lerp(ThemeExtension<MuonColours>? other, double t) {
    if (other is! MuonColours) {
      return this;
    }
    return MuonColours(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      line: Color.lerp(line, other.line, t)!,
      text: Color.lerp(text, other.text, t)!,
      textDim: Color.lerp(textDim, other.textDim, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      soft: Color.lerp(soft, other.soft, t)!,
      ochre: Color.lerp(ochre, other.ochre, t)!,
      blue: Color.lerp(blue, other.blue, t)!,
      violet: Color.lerp(violet, other.violet, t)!,
      rose: Color.lerp(rose, other.rose, t)!,
      grey: Color.lerp(grey, other.grey, t)!,
      edge: Color.lerp(edge, other.edge, t)!,
    );
  }
}

/// Behind a transparent picture that is saved as a JPEG. Not a theme colour.
const photoBackdrop = Color(0xFFFFFFFF);
