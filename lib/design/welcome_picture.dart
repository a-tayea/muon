import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:muon/design/avatar.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/logo.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';

/// The picture on Welcome: three circles of people around the logo. They are
/// not mode rings and not the user's circles, and a screen reader skips all of
/// it. It stands still until M9-13.
///
/// It is drawn at the size in the pictures, then scaled with the width it is
/// given, so the screen looks like them on any phone. With little height it
/// shrinks to fit. The largest ring is wider than the picture.
class MuonWelcomePicture extends StatelessWidget {
  const MuonWelcomePicture({super.key});

  static const logoKey = Key('welcome-logo');

  /// The part of the picture that takes room, from the status bar down.
  static const size = Size(366, 468);

  /// The shared centre of the rings.
  static const _centre = Offset(183, 252);

  /// The border around each person.
  static const _gap = 4.0;

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    // Largest first, so the smaller ones are drawn over it.
    final rings = [
      _Ring(204, colours.violet, Strings.work, const [
        _Person('T', -58, 42),
        _Person('D', 48, 40),
      ]),
      _Ring(146, colours.blue, Strings.friends, const [
        _Person('S', -132, 46),
        _Person('Y', -8, 42),
        _Person('L', 137, 38),
      ]),
      _Ring(88, colours.ochre, Strings.family, const [
        _Person('M', -62, 44),
        _Person('H', 172, 38),
      ]),
    ];
    return ExcludeSemantics(
      // The names are part of the drawing, so large text does not grow them.
      child: MediaQuery.withNoTextScaling(
        child: FittedBox(
          fit: BoxFit.contain,
          alignment: Alignment.topCenter,
          child: SizedBox.fromSize(
            size: size,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _RingsPainter(rings, colours.background),
                  ),
                ),
                for (final ring in rings)
                  for (final person in ring.people)
                    _avatar(colours, ring, person),
                for (final ring in rings) _name(colours, ring),
                Positioned.fromRect(
                  rect: Rect.fromCircle(center: _centre, radius: 40),
                  child: const MuonLogoTile(key: logoKey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _avatar(MuonColours colours, _Ring ring, _Person person) {
    final angle = person.degrees * math.pi / 180;
    final centre = _centre + Offset.fromDirection(angle, ring.radius);
    return Positioned.fromRect(
      rect: Rect.fromCircle(center: centre, radius: person.size / 2 + _gap),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colours.background,
          shape: BoxShape.circle,
        ),
        child: Padding(
          padding: const EdgeInsets.all(_gap),
          child: MuonAvatar(
            colour: ring.colour,
            initials: person.initial,
            size: person.size,
          ),
        ),
      ),
    );
  }

  /// The ring's name, on the bottom of its ring.
  Widget _name(MuonColours colours, _Ring ring) {
    return Positioned(
      left: 0,
      right: 0,
      top: _centre.dy + ring.radius - 11,
      child: Center(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colours.background,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 11),
            child: Text(ring.name, style: MuonTextStyles.ringName(colours)),
          ),
        ),
      ),
    );
  }
}

class _Ring {
  const _Ring(this.radius, this.colour, this.name, this.people);

  final double radius;
  final Color colour;
  final String name;
  final List<_Person> people;
}

class _Person {
  const _Person(this.initial, this.degrees, this.size);

  /// A made-up initial, part of the drawing.
  final String initial;

  /// Clockwise from the right.
  final double degrees;
  final double size;
}

class _RingsPainter extends CustomPainter {
  const _RingsPainter(this.rings, this.background);

  final List<_Ring> rings;
  final Color background;

  @override
  void paint(Canvas canvas, Size size) {
    for (final ring in rings) {
      canvas.drawCircle(
        MuonWelcomePicture._centre,
        ring.radius,
        Paint()
          ..color = Color.alphaBlend(
            ring.colour.withValues(alpha: 0.09),
            background,
          ),
      );
      canvas.drawCircle(
        MuonWelcomePicture._centre,
        ring.radius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = ring.colour.withValues(alpha: 0.55),
      );
    }
  }

  @override
  bool shouldRepaint(_RingsPainter oldDelegate) {
    return oldDelegate.background != background;
  }
}
