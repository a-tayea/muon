import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/icons.dart';
import 'package:muon/design/shapes.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/domain/entities/mode.dart';

/// Where the mode's words sit relative to its ring.
enum ModeLabelAxis { beside, below }

/// Draws a mode ring and its words together. The ring is not a public widget.
class ModeLabel extends StatelessWidget {
  const ModeLabel({
    required this.mode,
    required this.colour,
    this.until,
    this.nextAt,
    this.axis = ModeLabelAxis.beside,
    this.ringSize = 20,
    super.key,
  });

  final Mode mode;
  final Color colour;

  /// End time for Don't Disturb. Omitted when the mode has no end.
  final String? until;

  /// Next release time for Catch-up.
  final String? nextAt;
  final ModeLabelAxis axis;
  final double ringSize;

  static const gap = 8.0;

  String get words => modeWords(mode, until: until, nextAt: nextAt);

  @override
  Widget build(BuildContext context) {
    final label = words;
    assert(label.isNotEmpty, 'a mode ring is never shown without its words');
    final ring = _ModeRing(mode: mode, colour: colour, size: ringSize);
    final text = Text(
      label,
      style: MuonTextStyles.secondary(MuonColours.of(context)),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final bounded = constraints.hasBoundedWidth;
        return switch (axis) {
          ModeLabelAxis.beside => Row(
              mainAxisSize: bounded ? MainAxisSize.max : MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ring,
                const SizedBox(width: gap),
                if (bounded) Expanded(child: text) else text,
              ],
            ),
          ModeLabelAxis.below => Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ring,
                const SizedBox(height: gap),
                text,
              ],
            ),
        };
      },
    );
  }
}

/// A circle's row in a list: its mode ring, its name, and under the name the
/// mode in words before the number of people.
class ModeRow extends StatelessWidget {
  const ModeRow({
    required this.title,
    required this.mode,
    required this.colour,
    required this.people,
    this.until,
    this.nextAt,
    this.divided = false,
    this.onTap,
    super.key,
  });

  final String title;
  final Mode mode;
  final Color colour;
  final int people;

  /// End time for Don't Disturb. Omitted when the mode has no end.
  final String? until;

  /// Next release time for Catch-up.
  final String? nextAt;
  final bool divided;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final words = modeWords(mode, until: until, nextAt: nextAt);
    // A Container, so the divider takes its own 1, as in the pictures.
    return Container(
      decoration: BoxDecoration(
        border: divided ? Border(top: BorderSide(color: colours.line)) : null,
      ),
      child: MergeSemantics(
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
              child: Row(
                children: [
                  SizedBox(
                    width: MuonShapes.listRingColumn,
                    child: Center(
                      child: _ModeRing(
                        mode: mode,
                        colour: colour,
                        size: MuonShapes.listRingSize,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: MuonTextStyles.choiceTitle(colours)),
                        const SizedBox(height: 3),
                        Text(
                          Strings.modeAndPeople(words, people),
                          style: MuonTextStyles.choiceDetail(colours),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  MuonChevronIcon(colour: colours.textDim),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The bar of one circle's screen: its mode ring, its name, and the mode in
/// words under the name.
class ModeTitle extends StatelessWidget {
  const ModeTitle({
    required this.title,
    required this.mode,
    required this.colour,
    this.until,
    this.nextAt,
    super.key,
  });

  final String title;
  final Mode mode;
  final Color colour;
  final String? until;
  final String? nextAt;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return MergeSemantics(
      child: Row(
        children: [
          _ModeRing(mode: mode, colour: colour, size: MuonShapes.barRingSize),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: MuonTextStyles.barTitle(colours)),
                const SizedBox(height: 1),
                Text(
                  modeWords(mode, until: until, nextAt: nextAt),
                  style: MuonTextStyles.supporting(colours),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The four modes, two by two, each with what it does. It only shows the
/// current one, dimmed: changing it comes with milestone 4.
class ModePicker extends StatelessWidget {
  const ModePicker({required this.selected, super.key});

  final Mode selected;

  static const gap = 8.0;

  @override
  Widget build(BuildContext context) {
    Widget row(Mode first, Mode second) {
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: _ModeTile(mode: first, selected: first == selected),
            ),
            const SizedBox(width: gap),
            Expanded(
              child: _ModeTile(mode: second, selected: second == selected),
            ),
          ],
        ),
      );
    }

    return Opacity(
      opacity: MuonShapes.dimmed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          row(Mode.available, Mode.quiet),
          const SizedBox(height: gap),
          row(Mode.catchUp, Mode.dontDisturb),
        ],
      ),
    );
  }
}

class _ModeTile extends StatelessWidget {
  const _ModeTile({required this.mode, required this.selected});

  final Mode mode;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final helper = switch (mode) {
      Mode.available => Strings.availableHelper,
      Mode.quiet => Strings.quietHelper,
      Mode.catchUp => Strings.catchUpHelper,
      Mode.dontDisturb => Strings.dontDisturbHelper,
    };
    return MergeSemantics(
      child: Semantics(
        selected: selected,
        enabled: false,
        child: Container(
          decoration: BoxDecoration(
            color: selected ? colours.soft : colours.surface,
            borderRadius: MuonShapes.modeTile,
            border: Border.all(
              color: selected ? colours.accent : colours.line,
              width: selected ? 2 : 1,
            ),
          ),
          // The Container adds the border's own width, so the words stay put.
          padding: selected
              ? const EdgeInsets.symmetric(horizontal: 13, vertical: 11)
              : const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ModeRing(
                mode: mode,
                colour: selected ? colours.accent : colours.textDim,
                size: MuonShapes.tileRingSize,
              ),
              const SizedBox(height: 8),
              Text(
                modeWords(mode),
                style: MuonTextStyles.setting(colours).copyWith(
                  fontSize: MuonTextStyles.modeNameSize,
                  fontWeight: selected
                      ? MuonTextStyles.medium
                      : MuonTextStyles.regular,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                helper,
                style: MuonTextStyles.small(colours).copyWith(
                  color: selected ? colours.text : colours.textDim,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A mode in words, as every ring has beside or below it.
String modeWords(Mode mode, {String? until, String? nextAt}) {
  switch (mode) {
    case Mode.available:
      return Strings.available;
    case Mode.quiet:
      return Strings.quiet;
    case Mode.catchUp:
      final time = nextAt?.trim() ?? '';
      if (time.isEmpty) {
        return Strings.catchUp;
      }
      return Strings.catchUpNextAt(time);
    case Mode.dontDisturb:
      final time = until?.trim() ?? '';
      if (time.isEmpty) {
        return Strings.dontDisturb;
      }
      return Strings.dontDisturbUntil(time);
  }
}

class _ModeRing extends StatelessWidget {
  const _ModeRing({
    required this.mode,
    required this.colour,
    required this.size,
  });

  final Mode mode;
  final Color colour;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _ModeRingPainter(mode: mode, colour: colour),
      ),
    );
  }
}

class _ModeRingPainter extends CustomPainter {
  const _ModeRingPainter({required this.mode, required this.colour});

  final Mode mode;
  final Color colour;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 24;
    final center = Offset(size.width / 2, size.height / 2);
    final ringRadius = 9 * scale;
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = colour;

    switch (mode) {
      case Mode.available:
        stroke.strokeWidth = 2.2 * scale;
        canvas.drawCircle(center, ringRadius, stroke);
        canvas.drawCircle(
          center,
          4 * scale,
          Paint()..color = colour,
        );
      case Mode.quiet:
        stroke.strokeWidth = 2.4 * scale;
        _drawDashedCircle(
          canvas,
          center,
          ringRadius,
          1.5 * scale,
          4.15 * scale,
          stroke,
        );
        canvas.drawCircle(
          center,
          4 * scale,
          Paint()..color = colour,
        );
      case Mode.catchUp:
        stroke.strokeWidth = 2.2 * scale;
        stroke.color = colour.withValues(alpha: 0.28);
        canvas.drawCircle(center, ringRadius, stroke);
        stroke
          ..color = colour
          ..strokeWidth = 2.4 * scale;
        canvas.drawArc(
          Rect.fromCircle(center: center, radius: ringRadius),
          -math.pi / 2,
          math.pi / 2,
          false,
          stroke,
        );
        stroke.strokeWidth = 2 * scale;
        final hands = Path()
          ..moveTo(center.dx, center.dy - 4.5 * scale)
          ..lineTo(center.dx, center.dy)
          ..lineTo(center.dx + 3 * scale, center.dy + 2 * scale);
        canvas.drawPath(hands, stroke);
      case Mode.dontDisturb:
        stroke.strokeWidth = 2.2 * scale;
        canvas.drawCircle(center, ringRadius, stroke);
        stroke.strokeWidth = 2.4 * scale;
        canvas.drawLine(
          Offset(center.dx - 4 * scale, center.dy),
          Offset(center.dx + 4 * scale, center.dy),
          stroke,
        );
    }
  }

  @override
  bool shouldRepaint(_ModeRingPainter oldDelegate) {
    return oldDelegate.mode != mode || oldDelegate.colour != colour;
  }
}

void _drawDashedCircle(
  Canvas canvas,
  Offset center,
  double radius,
  double dash,
  double gap,
  Paint paint,
) {
  final circumference = 2 * math.pi * radius;
  final period = dash + gap;
  var drawn = 0.0;
  while (drawn < circumference - 0.01) {
    final sweep = math.min(dash, circumference - drawn);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      (drawn / radius) - math.pi / 2,
      sweep / radius,
      false,
      paint,
    );
    drawn += period;
  }
}
