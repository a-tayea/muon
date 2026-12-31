import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/platform/notifications/chat_notifications.dart';
import 'package:muon/platform/notifications/notification_channels.dart';

void main() {
  test('two messages in one chat use one notification id', () {
    expect(notificationIdForChat('chat-a'), notificationIdForChat('chat-a'));
    expect(notificationIdForChat('chat-a'), isNot(notificationIdForChat('chat-b')));
  });

  test('the quiet channel makes no sound, vibration or pop-up', () {
    final channel = quietMessagesChannel(Strings.quietMessagesChannelName);
    expect(channel.playSound, isFalse);
    expect(channel.enableVibration, isFalse);
    expect(channel.importance.value, lessThan(3));
  });

  test('the messages channel uses sound and pop-up', () {
    final channel = messagesChannel(Strings.messagesChannelName);
    expect(channel.playSound, isTrue);
    expect(channel.importance.value, greaterThanOrEqualTo(4));
  });

  test('the lock screen text is only New message', () {
    expect(Strings.newMessage, 'New message');
    expect(Strings.messagesChannelName, 'Messages');
    expect(Strings.quietMessagesChannelName, 'Quiet messages');

    final source = File('lib/platform/notifications/chat_notifications.dart')
        .readAsStringSync();
    final showStart = source.indexOf('Future<void> showChatNotification');
    final showEnd = source.indexOf('Future<void> clearChatNotification');
    expect(showStart, greaterThanOrEqualTo(0));
    expect(showEnd, greaterThan(showStart));
    final showBody = source.substring(showStart, showEnd);
    expect(showBody.contains('title: text'), isTrue);
    expect(showBody.contains('body: text'), isTrue);
    expect(showBody.contains('ticker: text'), isTrue);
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

  test('start-up does not request notification permission (R-NOTE-4)', () {
    final main = File('lib/main.dart').readAsStringSync();
    final startUp = File('lib/app/start_up.dart').readAsStringSync();
    final background = File('lib/app/background.dart').readAsStringSync();
    expect(main.contains('requestNotificationPermission'), isFalse);
    expect(startUp.contains('requestNotificationPermission()'), isFalse);
    expect(background.contains('requestNotificationPermission'), isFalse);
    expect(background.contains('requestNotificationsPermission'), isFalse);
  });
}
