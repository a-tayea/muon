import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/mode.dart';

/// The names of the circle colours, in the order they are offered.
const circleColourNames = ['ochre', 'blue', 'violet', 'rose', 'grey'];

/// The colour a new circle is offered: the first that no circle has, or the
/// first of all.
String firstUnusedCircleColour(Iterable<String> used) {
  return circleColourNames.firstWhere(
    (colour) => !used.contains(colour),
    orElse: () => circleColourNames.first,
  );
}

/// A circle the user makes: not main, every visibility switch off, and
/// Available. Its place in the order is given when it is saved.
Circle newCircle({
  required String id,
  required String name,
  required String colour,
  required bool allowImage,
  required bool allowFile,
  required bool allowVoice,
}) {
  return Circle(
    id: id,
    name: name,
    colour: colour,
    icon: '',
    sortOrder: 0,
    isMain: false,
    photoPublic: false,
    showPhone: false,
    showLastSeen: false,
    showTyping: false,
    showReadReceipts: false,
    showHoldUntil: false,
    allowVoice: allowVoice,
    allowImage: allowImage,
    allowFile: allowFile,
    autoDownloadImages: false,
    autoDownloadFiles: false,
    mode: Mode.available,
  );
}
