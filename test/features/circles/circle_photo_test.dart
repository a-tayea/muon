import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/design/avatar.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/design/tab_bar.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/starter_circles.dart';
import 'package:muon/features/circles/photo_crop_screen.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_phone.dart';
import '../../helpers/fake_sign_in_gateway.dart';
import '../../helpers/pump_muon_app.dart';

const _red = Color(0xffff0000);
const _green = Color(0xff00ff00);
const _blue = Color(0xff0000ff);

void main() {
  late FakePhone phone;

  setUp(() {
    phone = FakePhone()
      ..store.account = testAccount()
      ..circles.circles = [
        starterCircle(
          StarterCircle.family,
          id: 'family',
          name: 'Family',
          isMain: true,
        ),
      ];
  });

  /// A wide picture: a red left quarter, a green middle and a blue right one.
  Future<Uint8List> picture(WidgetTester tester) async {
    final bytes = await tester.runAsync(() async {
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      for (final (left, width, colour) in [
        (0.0, 50.0, _red),
        (50.0, 100.0, _green),
        (150.0, 50.0, _blue),
      ]) {
        canvas.drawRect(
          Rect.fromLTWH(left, 0, width, 100),
          Paint()..color = colour,
        );
      }
      final image = await recorder.endRecording().toImage(200, 100);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      return data!.buffer.asUint8List();
    });
    return bytes!;
  }

  /// The size of a PNG and the colours at its left, middle and right.
  Future<(int, int, List<Color>)> look(
    WidgetTester tester,
    Uint8List png,
  ) async {
    final result = await tester.runAsync(() async {
      final codec = await ui.instantiateImageCodec(png);
      final image = (await codec.getNextFrame()).image;
      final data = await image.toByteData();
      Color at(int x) {
        final i = (image.height ~/ 2 * image.width + x) * 4;
        return Color.fromARGB(
          data!.getUint8(i + 3),
          data.getUint8(i),
          data.getUint8(i + 1),
          data.getUint8(i + 2),
        );
      }

      return (
        image.width,
        image.height,
        [at(1), at(image.width ~/ 2), at(image.width - 2)],
      );
    });
    return result!;
  }

  /// Lets the engine read or write a picture, then shows what came of it.
  Future<void> work(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pumpAndSettle();
    }
  }

  Future<void> open(WidgetTester tester, {double textScale = 1}) async {
    tester.view.physicalSize = const Size(366, 792);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpMuonApp(
      tester,
      gateway: FakeSignInGateway(signedIn: true),
      phone: phone,
      textScale: textScale,
    );
    await tester.tap(
      find.descendant(
        of: find.byKey(tabBarKey),
        matching: find.text(Strings.circles),
      ),
    );
    await tester.pumpAndSettle();
    for (final text in ['Family', 'Your family profile']) {
      // Large text can push it below what has been built.
      await tester.scrollUntilVisible(
        find.text(text),
        100,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(text).last);
      await tester.pumpAndSettle();
    }
  }

  Future<void> choose(WidgetTester tester) async {
    await tester.tap(find.text(Strings.changePhoto));
    await tester.pumpAndSettle();
    await work(tester);
  }

  Future<void> use(WidgetTester tester) async {
    await tester.tap(find.text(Strings.usePhoto));
    await work(tester);
  }

  ImageProvider? shown(WidgetTester tester) {
    return tester.widget<MuonAvatar>(find.byType(MuonAvatar)).photo;
  }

  testWidgets('the middle square of the chosen picture is saved', (
    tester,
  ) async {
    phone.photoSource.picked = await picture(tester);
    await open(tester);
    expect(shown(tester), isNull);

    await choose(tester);
    await use(tester);

    final (width, height, colours) = await look(
      tester,
      phone.photoEncoder.given!,
    );
    expect((width, height), (100, 100));
    expect(colours, [_green, _green, _green]);
    expect(find.byType(PhotoCropScreen), findsNothing);
    final saved = phone.circles.circles.single;
    expect(phone.circleServer.photoOf['family'], saved.photoPath);
    expect(shown(tester), isNotNull);
  });

  testWidgets('dragging chooses another part', (tester) async {
    phone.photoSource.picked = await picture(tester);
    await open(tester);
    await choose(tester);

    await tester.drag(find.byType(InteractiveViewer), const Offset(1000, 0));
    await tester.pumpAndSettle();
    await use(tester);

    final (_, _, colours) = await look(tester, phone.photoEncoder.given!);
    expect(colours.first, _red);
  });

  testWidgets('back while the picture is cut closes only the crop screen', (
    tester,
  ) async {
    phone.photoSource.picked = await picture(tester);
    await open(tester);
    await choose(tester);

    await tester.tap(find.text(Strings.usePhoto));
    await tester.tap(find.byTooltip(Strings.back));
    await work(tester);

    expect(find.byType(PhotoCropScreen), findsNothing);
    expect(find.text(Strings.changePhoto), findsOneWidget);
    expect(phone.photoEncoder.given, isNull);
  });

  testWidgets('what is transparent becomes white', (tester) async {
    phone.photoSource.picked = await tester.runAsync(() async {
      final recorder = ui.PictureRecorder();
      Canvas(recorder);
      final image = await recorder.endRecording().toImage(100, 100);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      return data!.buffer.asUint8List();
    });
    await open(tester);
    await choose(tester);

    await use(tester);

    final (_, _, colours) = await look(tester, phone.photoEncoder.given!);
    expect(colours.toSet(), {const Color(0xffffffff)});
  });

  testWidgets('tapping again while the chooser opens does nothing', (
    tester,
  ) async {
    final closed = Completer<void>();
    phone.photoSource.open = closed.future;
    await open(tester);

    await tester.tap(find.text(Strings.changePhoto));
    await tester.tap(find.text(Strings.changePhoto));
    closed.complete();
    await tester.pumpAndSettle();

    expect(phone.photoSource.picks, 1);
  });

  testWidgets('the chosen part stays when the screen changes size', (
    tester,
  ) async {
    phone.photoSource.picked = await picture(tester);
    await open(tester);
    await choose(tester);
    await tester.drag(find.byType(InteractiveViewer), const Offset(1000, 0));
    await tester.pumpAndSettle();

    tester.view.physicalSize = const Size(366, 420);
    await tester.pumpAndSettle();
    await use(tester);

    final (_, _, colours) = await look(tester, phone.photoEncoder.given!);
    expect(colours.first, _red);
  });

  testWidgets('choosing nothing, or going back, changes nothing', (
    tester,
  ) async {
    await open(tester);
    await choose(tester);
    expect(find.byType(PhotoCropScreen), findsNothing);

    phone.photoSource.picked = await picture(tester);
    await choose(tester);
    await tester.tap(find.byTooltip(Strings.back));
    await tester.pumpAndSettle();

    expect(phone.photoEncoder.given, isNull);
    expect(phone.circleServer.photos, isEmpty);
  });

  testWidgets('without a connection it says so', (tester) async {
    phone.photoSource.picked = await picture(tester);
    phone.circleServer.failures['upload'] = const Offline();
    await open(tester);

    await choose(tester);
    await use(tester);

    expect(find.text(Strings.noConnection), findsOneWidget);
    expect(phone.circles.circles.single.photoPath, isNull);
    expect(shown(tester), isNull);
  });

  testWidgets('a file that is not a picture cannot be used', (tester) async {
    phone.photoSource.picked = Uint8List.fromList([1, 2, 3]);
    await open(tester);

    await choose(tester);

    expect(find.text(Strings.photoNotOpened), findsOneWidget);
    await use(tester);
    expect(phone.photoEncoder.given, isNull);
  });

  testWidgets('the crop screen fits at 200% text', (tester) async {
    phone.photoSource.picked = await picture(tester);
    await open(tester, textScale: 2);

    await choose(tester);

    expect(find.text(Strings.usePhoto), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
