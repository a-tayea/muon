import 'package:flutter/material.dart';

import 'package:muon/design/shapes.dart';

/// Tab icons drawn from the mockup SVGs. Do not substitute Material icons.
enum MuonTabIconKind { home, circles, assistant, settings }

class MuonTabIcon extends StatelessWidget {
  const MuonTabIcon({
    required this.kind,
    required this.colour,
    this.size = MuonShapes.tabIconSize,
    super.key,
  });

  final MuonTabIconKind kind;
  final Color colour;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _TabIconPainter(kind: kind, colour: colour),
      ),
    );
  }
}

class _TabIconPainter extends CustomPainter {
  const _TabIconPainter({required this.kind, required this.colour});

  final MuonTabIconKind kind;
  final Color colour;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 24;
    canvas.save();
    canvas.scale(scale);
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = colour;

    switch (kind) {
      case MuonTabIconKind.home:
        canvas.drawPath(_homePath(), stroke);
      case MuonTabIconKind.circles:
        canvas.drawCircle(const Offset(9, 10), 5.5, stroke);
        canvas.drawCircle(const Offset(15.5, 14.5), 5, stroke);
      case MuonTabIconKind.assistant:
        canvas.drawPath(_assistantPath(), stroke);
      case MuonTabIconKind.settings:
        canvas.drawPath(_settingsPath(), stroke);
        canvas.drawCircle(const Offset(15, 8), 2.5, stroke);
        canvas.drawCircle(const Offset(9, 16), 2.5, stroke);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_TabIconPainter oldDelegate) {
    return oldDelegate.kind != kind || oldDelegate.colour != colour;
  }
}

Path _homePath() {
  return Path()
    ..moveTo(4, 6.5)
    ..arcToPoint(
      const Offset(6.5, 4),
      radius: const Radius.circular(2.5),
    )
    ..lineTo(17.5, 4)
    ..arcToPoint(
      const Offset(20, 6.5),
      radius: const Radius.circular(2.5),
    )
    ..lineTo(20, 13.5)
    ..arcToPoint(
      const Offset(17.5, 16),
      radius: const Radius.circular(2.5),
    )
    ..lineTo(11, 16)
    ..lineTo(6.5, 20)
    ..lineTo(6.5, 16)
    ..arcToPoint(
      const Offset(4, 13.5),
      radius: const Radius.circular(2.5),
    )
    ..close();
}

Path _assistantPath() {
  return Path()
    ..moveTo(12, 4)
    ..cubicTo(12.8, 8.6, 15.4, 11.2, 20, 12)
    ..cubicTo(15.4, 12.8, 12.8, 15.4, 12, 20)
    ..cubicTo(11.2, 15.4, 8.6, 12.8, 4, 12)
    ..cubicTo(8.6, 11.2, 11.2, 8.6, 12, 4)
    ..close();
}

Path _settingsPath() {
  return Path()
    ..moveTo(4, 8)
    ..lineTo(12, 8)
    ..moveTo(18, 8)
    ..lineTo(20, 8)
    ..moveTo(4, 16)
    ..lineTo(6, 16)
    ..moveTo(12, 16)
    ..lineTo(20, 16);
}

/// The back chevron from the mockups. It points the other way right to left.
class MuonBackIcon extends StatelessWidget {
  const MuonBackIcon({required this.colour, super.key});

  final Color colour;

  @override
  Widget build(BuildContext context) {
    return Transform.flip(
      flipX: Directionality.of(context) == TextDirection.rtl,
      child: SizedBox.square(
        dimension: MuonShapes.backIconSize,
        child: CustomPaint(painter: _BackIconPainter(colour)),
      ),
    );
  }
}

class _BackIconPainter extends CustomPainter {
  const _BackIconPainter(this.colour);

  final Color colour;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 24;
    canvas.save();
    canvas.scale(scale);
    canvas.drawPath(
      Path()
        ..moveTo(14.5, 5.5)
        ..lineTo(8, 12)
        ..lineTo(14.5, 18.5),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = colour,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_BackIconPainter oldDelegate) {
    return oldDelegate.colour != colour;
  }
}

/// The note beside an error or a warning, from the mockups.
class MuonNoteIcon extends StatelessWidget {
  const MuonNoteIcon({required this.colour, super.key});

  final Color colour;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: MuonShapes.noteIconSize,
      child: CustomPaint(painter: _NoteIconPainter(colour)),
    );
  }
}

class _NoteIconPainter extends CustomPainter {
  const _NoteIconPainter(this.colour);

  final Color colour;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 24;
    canvas.save();
    canvas.scale(scale);
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..color = colour;
    canvas.drawCircle(const Offset(12, 12), 8.5, stroke);
    canvas.drawLine(const Offset(12, 7.8), const Offset(12, 12.8), stroke);
    canvas.drawLine(const Offset(12, 16), const Offset(12, 16.1), stroke);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_NoteIconPainter oldDelegate) {
    return oldDelegate.colour != colour;
  }
}
