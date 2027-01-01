import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
import 'package:muon/design/shapes.dart';

/// The muon logo: the letter mu in a rounded square of the accent colour.
class MuonLogoTile extends StatelessWidget {
  const MuonLogoTile({this.size = MuonShapes.logoTileSize, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colours.accent,
        borderRadius: BorderRadius.circular(size * MuonShapes.logoTileCorner),
      ),
      child: SizedBox.square(
        dimension: (size * MuonShapes.logoMarkShare).roundToDouble(),
        child: CustomPaint(painter: _MarkPainter(colours.onAccent)),
      ),
    );
  }
}

/// `design/logo/muon-mark.svg`, drawn as a shape, never typed in a font.
class _MarkPainter extends CustomPainter {
  const _MarkPainter(this.colour);

  final Color colour;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 100;
    canvas.save();
    canvas.scale(scale);
    canvas.translate(50, 50);
    canvas.scale(1.38);
    canvas.translate(-49.7, -52);
    canvas.translate(9.5, 0);
    canvas.skew(math.tan(-11 * math.pi / 180), 0);
    canvas.drawPath(
      Path()
        ..moveTo(37, 33)
        ..lineTo(37, 72)
        ..moveTo(37, 49)
        ..arcToPoint(
          const Offset(61, 49),
          radius: const Radius.circular(12),
          clockwise: false,
        )
        ..moveTo(61, 33)
        ..lineTo(61, 53)
        ..quadraticBezierTo(61, 60.5, 69.5, 60),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = colour,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MarkPainter oldDelegate) {
    return oldDelegate.colour != colour;
  }
}
