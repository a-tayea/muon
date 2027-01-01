import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/mode.dart';
import 'package:muon/domain/rules/allowed_message_types.dart';

/// The circles offered when an account is new (R-CIR-3), in the order they are
/// shown. Each has its own circle colour.
enum StarterCircle {
  family(DefaultMessageTypeAudience.family, 'ochre'),
  friends(DefaultMessageTypeAudience.friends, 'blue'),
  work(DefaultMessageTypeAudience.work, 'violet'),
  others(DefaultMessageTypeAudience.others, 'grey');

  const StarterCircle(this.audience, this.colour);

  final DefaultMessageTypeAudience audience;
  final String colour;
}

/// A new starter circle: the message types of R-TYPE-4, every visibility switch
/// off, and Available.
///
/// Its place in the order depends only on [kind], so that creating it again
/// after a lost answer sends exactly the same circle.
Circle starterCircle(
  StarterCircle kind, {
  required String id,
  required String name,
  bool isMain = false,
}) {
  final types = defaultMessageTypeFlags(kind.audience);
  return Circle(
    id: id,
    name: name,
    colour: kind.colour,
    icon: '',
    sortOrder: kind.index,
    isMain: isMain,
    photoPublic: false,
    showPhone: false,
    showLastSeen: false,
    showTyping: false,
    showReadReceipts: false,
    showHoldUntil: false,
    allowVoice: types.allowVoice,
    allowImage: types.allowImage,
    allowFile: types.allowFile,
    autoDownloadImages: false,
    autoDownloadFiles: false,
    mode: Mode.available,
  );
}
