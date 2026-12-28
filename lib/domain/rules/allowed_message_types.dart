import 'package:meta/meta.dart';

import 'package:muon/domain/entities/message.dart';

/// Voice, image and file flags. Text has no flag because it is always allowed.
@immutable
class MessageTypeFlags {
  const MessageTypeFlags({
    required this.allowVoice,
    required this.allowImage,
    required this.allowFile,
  });

  final bool allowVoice;
  final bool allowImage;
  final bool allowFile;

  @override
  bool operator ==(Object other) {
    return other is MessageTypeFlags &&
        other.allowVoice == allowVoice &&
        other.allowImage == allowImage &&
        other.allowFile == allowFile;
  }

  @override
  int get hashCode => Object.hash(allowVoice, allowImage, allowFile);
}

/// Starter circles and strangers from R-TYPE-4. Names can change later.
enum DefaultMessageTypeAudience { family, friends, work, others, strangers }

/// R-TYPE-4 defaults used when a starter circle is created, and for strangers.
MessageTypeFlags defaultMessageTypeFlags(DefaultMessageTypeAudience audience) {
  return switch (audience) {
    DefaultMessageTypeAudience.family => const MessageTypeFlags(
      allowVoice: true,
      allowImage: true,
      allowFile: true,
    ),
    DefaultMessageTypeAudience.friends ||
    DefaultMessageTypeAudience.work => const MessageTypeFlags(
      allowVoice: false,
      allowImage: true,
      allowFile: true,
    ),
    DefaultMessageTypeAudience.others ||
    DefaultMessageTypeAudience.strangers => const MessageTypeFlags(
      allowVoice: false,
      allowImage: false,
      allowFile: false,
    ),
  };
}

/// Whether [label] may be sent with the given settings flags.
///
/// Text is always allowed (R-TYPE-1). Voice, image and file follow the flags.
/// System labels are not a sendable type.
bool isMessageTypeAllowed({
  required MessageLabel label,
  required bool allowVoice,
  required bool allowImage,
  required bool allowFile,
}) {
  return switch (label) {
    MessageLabel.text => true,
    MessageLabel.voice => allowVoice,
    MessageLabel.image => allowImage,
    MessageLabel.file => allowFile,
    MessageLabel.system => false,
  };
}
