import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';

/// A circle mode. Domain entities arrive in a later task.
enum MuonMode { available, quiet, catchUp, dontDisturb }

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

  final MuonMode mode;
  final Color colour;

  /// End time for Don't Disturb. Omitted when the mode has no end.
  final String? until;

  /// Next release time for Catch-up.
  final String? nextAt;
  final ModeLabelAxis axis;
  final double ringSize;

  static const gap = 8.0;

  String get words {
    switch (mode) {
      case MuonMode.available:
        return Strings.available;
      case MuonMode.quiet:
        return Strings.quiet;
      case MuonMode.catchUp:
        final time = nextAt?.trim() ?? '';
        if (time.isEmpty) {
          return Strings.catchUp;
        }
        return Strings.catchUpNextAt(time);
      case MuonMode.dontDisturb:
        final time = until?.trim() ?? '';
        if (time.isEmpty) {
          return Strings.dontDisturb;
        }
        return Strings.dontDisturbUntil(time);
    }
  }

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

class _ModeRing extends StatelessWidget {
  const _ModeRing({
    required this.mode,
    required this.colour,
    required this.size,
  });

  final MuonMode mode;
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

  final MuonMode mode;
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
      case MuonMode.available:
        stroke.strokeWidth = 2.2 * scale;
        canvas.drawCircle(center, ringRadius, stroke);
        canvas.drawCircle(
          center,
          4 * scale,
          Paint()..color = colour,
        );
      case MuonMode.quiet:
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
      case MuonMode.catchUp:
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
      case MuonMode.dontDisturb:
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
