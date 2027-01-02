import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'package:muon/design/buttons.dart';
import 'package:muon/design/colours.dart';
import 'package:muon/design/error_line.dart';
import 'package:muon/design/spacing.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/text_styles.dart';
import 'package:muon/design/top_bar.dart';

/// The longest side a chosen picture is read at. Larger ones are shrunk while
/// they are read, so that a large photo does not fill the memory.
const _readSide = 2048;

/// The largest side of the part that is kept.
const _keptSide = 512;

/// Moves and zooms a picture under a circle. Closes with the chosen square as a
/// PNG, which carries nothing from the file it came from, or with null.
class PhotoCropScreen extends StatefulWidget {
  const PhotoCropScreen({required this.picture, super.key});

  final Uint8List picture;

  @override
  State<PhotoCropScreen> createState() => _PhotoCropScreenState();
}

class _PhotoCropScreenState extends State<PhotoCropScreen> {
  final _view = TransformationController();
  ui.Image? _image;
  bool _failed = false;
  bool _cutting = false;
  bool _cutFailed = false;

  /// The side of the square on screen, and one picture pixel in it.
  double _side = 0;
  double _fit = 1;

  @override
  void initState() {
    super.initState();
    _read();
  }

  @override
  void dispose() {
    _image?.dispose();
    _view.dispose();
    super.dispose();
  }

  Future<void> _read() async {
    try {
      final buffer = await ui.ImmutableBuffer.fromUint8List(widget.picture);
      // Turned as the camera held it.
      final codec = await ui.instantiateImageCodecWithSize(
        buffer,
        getTargetSize: (width, height) {
          if (math.max(width, height) <= _readSide) {
            return const ui.TargetImageSize();
          }
          return width >= height
              ? const ui.TargetImageSize(width: _readSide)
              : const ui.TargetImageSize(height: _readSide);
        },
      );
      final image = (await codec.getNextFrame()).image;
      codec.dispose();
      if (mounted) {
        setState(() => _image = image);
      } else {
        image.dispose();
      }
    } catch (_) {
      if (mounted) {
        setState(() => _failed = true);
      }
    }
  }

  /// Sizes the picture to cover a square of [side]. It is centred at first. A
  /// later change of size keeps what was chosen.
  void _place(ui.Image image, double side) {
    if (side == _side) {
      return;
    }
    final before = _side;
    _side = side;
    _fit = side / math.min(image.width, image.height);
    if (before == 0) {
      _view.value = Matrix4.translationValues(
        (side - image.width * _fit) / 2,
        (side - image.height * _fit) / 2,
        0,
      );
    } else {
      // The picture grew or shrank with the square, so only the offset moves.
      final moved = _view.value.clone();
      moved[12] *= side / before;
      moved[13] *= side / before;
      _view.value = moved;
    }
  }

  Future<void> _use() async {
    final image = _image;
    if (image == null || _cutting) {
      return;
    }
    setState(() {
      _cutting = true;
      _cutFailed = false;
    });
    try {
      final png = await _cut(image);
      // Not if back was tapped meanwhile: a second pop would also close the
      // screen underneath.
      if (mounted && (ModalRoute.of(context)?.isCurrent ?? false)) {
        Navigator.of(context).pop(png);
      }
    } catch (_) {
      // Too little memory, for one.
      if (mounted) {
        setState(() {
          _cutting = false;
          _cutFailed = true;
        });
      }
    }
  }

  /// The part of [image] inside the square, as a PNG.
  Future<Uint8List> _cut(ui.Image image) async {
    final corner = _view.toScene(Offset.zero) / _fit;
    final length = _side / _view.value.getMaxScaleOnAxis() / _fit;
    final kept = math.max(1, math.min(_keptSide, length.round()));
    final recorder = ui.PictureRecorder();
    // A JPEG has no transparency: what shows through would turn black.
    Canvas(recorder)
      ..drawColor(photoBackdrop, BlendMode.src)
      ..drawImageRect(
        image,
        corner & Size.square(length),
        Offset.zero & Size.square(kept.toDouble()),
        Paint()..filterQuality = FilterQuality.medium,
      );
    final picture = recorder.endRecording();
    final cut = await picture.toImage(kept, kept);
    final data = await cut.toByteData(format: ui.ImageByteFormat.png);
    picture.dispose();
    cut.dispose();
    return data!.buffer.asUint8List();
  }

  @override
  Widget build(BuildContext context) {
    final colours = MuonColours.of(context);
    final image = _image;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MuonTopBar(
            onBack: () => Navigator.of(context).pop(),
            title: Strings.cropPhoto,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(MuonSpacing.stepEdge),
              child: _failed
                  ? Text(
                      Strings.photoNotOpened,
                      style: MuonTextStyles.supporting(colours),
                    )
                  : image == null
                  ? const SizedBox.shrink()
                  : LayoutBuilder(
                      builder: (context, space) {
                        final side = space.biggest.shortestSide;
                        _place(image, side);
                        return Center(
                          child: SizedBox.square(
                            dimension: side,
                            child: _picture(image, colours),
                          ),
                        );
                      },
                    ),
            ),
          ),
          if (_cutFailed)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: MuonSpacing.stepEdge),
              child: MuonErrorLine(Strings.photoNotChanged),
            ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(MuonSpacing.stepEdge),
              child: MuonMainButton(
                label: Strings.usePhoto,
                onPressed: image == null || _cutting ? null : _use,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _picture(ui.Image image, MuonColours colours) {
    return Semantics(
      image: true,
      label: Strings.cropHint,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRect(
            child: InteractiveViewer(
              transformationController: _view,
              constrained: false,
              minScale: 1,
              maxScale: 4,
              child: SizedBox(
                width: image.width * _fit,
                height: image.height * _fit,
                child: RawImage(image: image, fit: BoxFit.fill),
              ),
            ),
          ),
          // What falls outside the round photo is faded.
          IgnorePointer(
            child: CustomPaint(
              painter: _Outside(colours.background.withValues(alpha: 0.7)),
            ),
          ),
        ],
      ),
    );
  }
}

class _Outside extends CustomPainter {
  const _Outside(this.colour);

  final Color colour;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addOval(Offset.zero & size);
    canvas.drawPath(path, Paint()..color = colour);
  }

  @override
  bool shouldRepaint(_Outside old) => old.colour != colour;
}
