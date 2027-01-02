import 'package:flutter/material.dart';

import 'package:muon/design/colours.dart';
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

/// The chevron at the end of a row that opens something. It points the other
/// way right to left.
class MuonChevronIcon extends StatelessWidget {
  const MuonChevronIcon({required this.colour, super.key});

  final Color colour;

  @override
  Widget build(BuildContext context) {
    return Transform.flip(
      flipX: Directionality.of(context) == TextDirection.rtl,
      child: SizedBox.square(
        dimension: MuonShapes.chevronSize,
        child: CustomPaint(painter: _ChevronIconPainter(colour)),
      ),
    );
  }
}

class _ChevronIconPainter extends CustomPainter {
  const _ChevronIconPainter(this.colour);

  final Color colour;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 24;
    canvas.save();
    canvas.scale(scale);
    canvas.drawPath(
      Path()
        ..moveTo(10, 6.5)
        ..lineTo(15.5, 12)
        ..lineTo(10, 17.5),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = colour,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ChevronIconPainter oldDelegate) {
    return oldDelegate.colour != colour;
  }
}

/// The tick in a chosen checkbox, from the mockups.
class MuonTickIcon extends StatelessWidget {
  const MuonTickIcon({required this.colour, super.key});

  final Color colour;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: MuonShapes.tickSize,
      child: CustomPaint(painter: _TickIconPainter(colour)),
    );
  }
}

class _TickIconPainter extends CustomPainter {
  const _TickIconPainter(this.colour);

  final Color colour;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 24;
    canvas.save();
    canvas.scale(scale);
    canvas.drawPath(
      Path()
        ..moveTo(5.5, 12.5)
        ..lineTo(10, 17)
        ..lineTo(18.5, 7),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = colour,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_TickIconPainter oldDelegate) {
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

/// The envelope on the email sign-in button.
class MuonMailIcon extends StatelessWidget {
  const MuonMailIcon({required this.colour, super.key});

  final Color colour;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: MuonShapes.mailIconSize,
      child: CustomPaint(painter: _MailIconPainter(colour)),
    );
  }
}

class _MailIconPainter extends CustomPainter {
  const _MailIconPainter(this.colour);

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
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(3.5, 5.5, 17, 13),
        const Radius.circular(2.5),
      ),
      stroke,
    );
    canvas.drawPath(
      Path()
        ..moveTo(4.5, 7.5)
        ..lineTo(12, 13)
        ..lineTo(19.5, 7.5),
      stroke,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MailIconPainter oldDelegate) {
    return oldDelegate.colour != colour;
  }
}

/// Google's "G", in Google's own colours. Never recoloured.
class MuonGoogleIcon extends StatelessWidget {
  const MuonGoogleIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.square(
      dimension: MuonShapes.googleIconSize,
      child: CustomPaint(painter: _GoogleIconPainter()),
    );
  }
}

class _GoogleIconPainter extends CustomPainter {
  const _GoogleIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 48;
    canvas.save();
    canvas.scale(scale);
    void part(Color colour, Path path) {
      canvas.drawPath(path, Paint()..color = colour);
    }

    part(
      MuonColours.googleRed,
      Path()
        ..moveTo(24, 9.5)
        ..cubicTo(27.54, 9.5, 30.71, 10.72, 33.21, 13.1)
        ..lineTo(40.06, 6.25)
        ..cubicTo(35.9, 2.38, 30.47, 0, 24, 0)
        ..cubicTo(14.62, 0, 6.51, 5.38, 2.56, 13.22)
        ..lineTo(10.54, 19.41)
        ..cubicTo(12.43, 13.72, 17.74, 9.5, 24, 9.5)
        ..close(),
    );
    part(
      MuonColours.googleBlue,
      Path()
        ..moveTo(46.98, 24.55)
        ..cubicTo(46.98, 22.98, 46.83, 21.46, 46.6, 20)
        ..lineTo(24, 20)
        ..lineTo(24, 29.02)
        ..lineTo(36.94, 29.02)
        ..cubicTo(36.36, 31.98, 34.68, 34.5, 32.16, 36.2)
        ..lineTo(39.89, 42.2)
        ..cubicTo(44.4, 38.02, 46.98, 31.84, 46.98, 24.55)
        ..close(),
    );
    part(
      MuonColours.googleYellow,
      Path()
        ..moveTo(10.53, 28.59)
        ..cubicTo(10.05, 27.14, 9.77, 25.6, 9.77, 24)
        ..cubicTo(9.77, 22.4, 10.04, 20.86, 10.53, 19.41)
        ..lineTo(2.55, 13.22)
        ..cubicTo(0.92, 16.46, 0, 20.12, 0, 24)
        ..cubicTo(0, 27.88, 0.92, 31.54, 2.56, 34.78)
        ..lineTo(10.53, 28.59)
        ..close(),
    );
    part(
      MuonColours.googleGreen,
      Path()
        ..moveTo(24, 48)
        ..cubicTo(30.48, 48, 35.93, 45.87, 39.89, 42.19)
        ..lineTo(32.16, 36.19)
        ..cubicTo(30.01, 37.64, 27.24, 38.49, 24, 38.49)
        ..cubicTo(17.74, 38.49, 12.43, 34.27, 10.53, 28.58)
        ..lineTo(2.55, 34.77)
        ..cubicTo(6.51, 42.62, 14.62, 48, 24, 48)
        ..close(),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_GoogleIconPainter oldDelegate) => false;
}

/// Three dots, for the actions of a screen.
class MuonMoreIcon extends StatelessWidget {
  const MuonMoreIcon({required this.colour, super.key});

  final Color colour;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: MuonShapes.moreIconSize,
      child: CustomPaint(painter: _MoreIconPainter(colour)),
    );
  }
}

class _MoreIconPainter extends CustomPainter {
  const _MoreIconPainter(this.colour);

  final Color colour;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 24;
    canvas.save();
    canvas.scale(scale);
    final dot = Paint()..color = colour;
    for (final y in [5.5, 12.0, 18.5]) {
      canvas.drawCircle(Offset(12, y), 1.6, dot);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MoreIconPainter oldDelegate) {
    return oldDelegate.colour != colour;
  }
}
