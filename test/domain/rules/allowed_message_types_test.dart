import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/message.dart';
import 'package:muon/domain/rules/allowed_message_types.dart';

void main() {
  test('text is always allowed, even when every media flag is off', () {
    expect(
      isMessageTypeAllowed(
        label: MessageLabel.text,
        allowVoice: false,
        allowImage: false,
        allowFile: false,
      ),
      isTrue,
    );
  });

  test('voice, image and file follow their flags', () {
    expect(
      isMessageTypeAllowed(
        label: MessageLabel.voice,
        allowVoice: true,
        allowImage: false,
        allowFile: false,
      ),
      isTrue,
    );
    expect(
      isMessageTypeAllowed(
        label: MessageLabel.voice,
        allowVoice: false,
        allowImage: true,
        allowFile: true,
      ),
      isFalse,
    );
    expect(
      isMessageTypeAllowed(
        label: MessageLabel.image,
        allowVoice: false,
        allowImage: true,
        allowFile: false,
      ),
      isTrue,
    );
    expect(
      isMessageTypeAllowed(
        label: MessageLabel.image,
        allowVoice: true,
        allowImage: false,
        allowFile: true,
      ),
      isFalse,
    );
    expect(
      isMessageTypeAllowed(
        label: MessageLabel.file,
        allowVoice: false,
        allowImage: false,
        allowFile: true,
      ),
      isTrue,
    );
    expect(
      isMessageTypeAllowed(
        label: MessageLabel.file,
        allowVoice: true,
        allowImage: true,
        allowFile: false,
      ),
      isFalse,
    );
  });

  test('system is not a sendable message type', () {
    expect(
      isMessageTypeAllowed(
        label: MessageLabel.system,
        allowVoice: true,
        allowImage: true,
        allowFile: true,
      ),
      isFalse,
    );
  });

  test('R-TYPE-4 defaults: Family all, Friends and Work no voice, Others and strangers text only', () {
    expect(
      defaultMessageTypeFlags(DefaultMessageTypeAudience.family),
      const MessageTypeFlags(
        allowVoice: true,
        allowImage: true,
        allowFile: true,
      ),
    );
    expect(
      defaultMessageTypeFlags(DefaultMessageTypeAudience.friends),
      const MessageTypeFlags(
        allowVoice: false,
        allowImage: true,
        allowFile: true,
      ),
    );
    expect(
      defaultMessageTypeFlags(DefaultMessageTypeAudience.work),
      const MessageTypeFlags(
        allowVoice: false,
        allowImage: true,
        allowFile: true,
      ),
    );
    expect(
      defaultMessageTypeFlags(DefaultMessageTypeAudience.others),
      const MessageTypeFlags(
        allowVoice: false,
        allowImage: false,
        allowFile: false,
      ),
    );
    expect(
      defaultMessageTypeFlags(DefaultMessageTypeAudience.strangers),
      const MessageTypeFlags(
        allowVoice: false,
        allowImage: false,
        allowFile: false,
      ),
    );
  });

  test('R-TYPE-4 defaults decide which media types those audiences allow', () {
    for (final audience in DefaultMessageTypeAudience.values) {
      final flags = defaultMessageTypeFlags(audience);
      expect(
        isMessageTypeAllowed(
          label: MessageLabel.text,
          allowVoice: flags.allowVoice,
          allowImage: flags.allowImage,
          allowFile: flags.allowFile,
        ),
        isTrue,
      );
      expect(
        isMessageTypeAllowed(
          label: MessageLabel.voice,
          allowVoice: flags.allowVoice,
          allowImage: flags.allowImage,
          allowFile: flags.allowFile,
        ),
        flags.allowVoice,
      );
      expect(
        isMessageTypeAllowed(
          label: MessageLabel.image,
          allowVoice: flags.allowVoice,
          allowImage: flags.allowImage,
          allowFile: flags.allowFile,
        ),
        flags.allowImage,
      );
      expect(
        isMessageTypeAllowed(
          label: MessageLabel.file,
          allowVoice: flags.allowVoice,
          allowImage: flags.allowImage,
          allowFile: flags.allowFile,
        ),
        flags.allowFile,
      );
    }
  });
}
