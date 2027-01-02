import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/mode.dart';
import 'package:muon/domain/rules/new_circle.dart';

void main() {
  test('the first colour no circle uses is offered', () {
    expect(firstUnusedCircleColour(const []), 'ochre');
    expect(firstUnusedCircleColour(const ['ochre', 'blue', 'violet']), 'rose');
    expect(firstUnusedCircleColour(const ['blue', 'grey']), 'ochre');
  });

  test('with every colour used, Ochre is offered', () {
    expect(firstUnusedCircleColour(circleColourNames), 'ochre');
  });

  test('a new circle is not main, shows nothing and starts on Available', () {
    final circle = newCircle(
      id: 'c',
      name: 'Study',
      colour: 'rose',
      allowImage: true,
      allowFile: false,
      allowVoice: true,
    );

    expect(
      (circle.id, circle.name, circle.colour),
      ('c', 'Study', 'rose'),
    );
    expect(circle.isMain, isFalse);
    expect(circle.mode, Mode.available);
    expect(
      (circle.allowImage, circle.allowFile, circle.allowVoice),
      (true, false, true),
    );
    expect([
      circle.photoPublic,
      circle.showPhone,
      circle.showLastSeen,
      circle.showTyping,
      circle.showReadReceipts,
      circle.showHoldUntil,
      circle.autoDownloadImages,
      circle.autoDownloadFiles,
    ], everyElement(isFalse));
  });
}
