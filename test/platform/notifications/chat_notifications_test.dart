import 'dart:io';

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

  test('the show path does not request notification permission', () {
    final source = File('lib/platform/notifications/chat_notifications.dart')
        .readAsStringSync();
    final showStart = source.indexOf('Future<void> showChatNotification');
    final showEnd = source.indexOf('Future<void> clearChatNotification');
    expect(showStart, greaterThanOrEqualTo(0));
    expect(showEnd, greaterThan(showStart));
    final showBody = source.substring(showStart, showEnd);
    expect(showBody.contains('requestNotificationPermission'), isFalse);
    expect(showBody.contains('requestNotificationsPermission'), isFalse);
  });

  test('only the visible app requests notification permission', () {
    final startUp = File('lib/app/start_up.dart').readAsStringSync();
    final background = File('lib/app/background.dart').readAsStringSync();
    expect(startUp.contains('requestNotificationPermission'), isTrue);
    expect(background.contains('requestNotificationPermission'), isFalse);
    expect(background.contains('requestNotificationsPermission'), isFalse);
  });
}
