import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:muon/platform/notifications/notification_channels.dart';

final _plugin = FlutterLocalNotificationsPlugin();
var _ready = false;

int notificationIdForChat(String chatId) => chatId.hashCode & 0x7fffffff;

Future<void> startNotifications() async {
  const settings = InitializationSettings(
    android: AndroidInitializationSettings('@mipmap/ic_launcher'),
  );
  await _plugin.initialize(settings: settings);
  final android = _plugin.resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>();
  await android?.createNotificationChannel(messagesChannel);
  await android?.createNotificationChannel(quietMessagesChannel);
  _ready = true;
}

Future<void> requestNotificationPermission() async {
  final android = _plugin.resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>();
  await android?.requestNotificationsPermission();
}

Future<void> showChatNotification({
  required String chatId,
  required bool quiet,
}) async {
  if (!_ready) {
    await startNotifications();
  }
  await requestNotificationPermission();
  final channel = quiet ? quietMessagesChannel : messagesChannel;
  await _plugin.show(
    id: notificationIdForChat(chatId),
    title: notificationTitle,
    body: notificationBody,
    notificationDetails: NotificationDetails(
      android: AndroidNotificationDetails(
        channel.id,
        channel.name,
        channelDescription: channel.description,
        importance: channel.importance,
        priority: quiet ? Priority.low : Priority.high,
        playSound: channel.playSound,
        enableVibration: channel.enableVibration,
        visibility: NotificationVisibility.public,
        ticker: lockScreenText,
      ),
    ),
  );
}

Future<void> clearChatNotification(String chatId) {
  return _plugin.cancel(id: notificationIdForChat(chatId));
}
