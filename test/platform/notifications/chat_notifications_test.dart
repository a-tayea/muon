import 'package:flutter_test/flutter_test.dart';
import 'package:muon/platform/notifications/chat_notifications.dart';
import 'package:muon/platform/notifications/notification_channels.dart';

void main() {
  test('two messages in one chat use one notification id', () {
    expect(notificationIdForChat('chat-a'), notificationIdForChat('chat-a'));
    expect(notificationIdForChat('chat-a'), isNot(notificationIdForChat('chat-b')));
  });

  test('the quiet channel makes no sound, vibration or pop-up', () {
    expect(quietMessagesChannel.playSound, isFalse);
    expect(quietMessagesChannel.enableVibration, isFalse);
    expect(quietMessagesChannel.importance.value, lessThan(3));
  });

  test('the messages channel uses sound and pop-up', () {
    expect(messagesChannel.playSound, isTrue);
    expect(messagesChannel.importance.value, greaterThanOrEqualTo(4));
  });

  test('the lock screen text is only New message', () {
    expect(lockScreenText, 'New message');
    expect(notificationTitle, 'New message');
    expect(notificationBody, 'New message');
  });
}
