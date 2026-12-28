import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:muon/platform/notifications/notification_channels.dart';

final _plugin = FlutterLocalNotificationsPlugin();
var _ready = false;
String? _newMessageText;
AndroidNotificationChannel? _messagesChannel;
AndroidNotificationChannel? _quietMessagesChannel;

int notificationIdForChat(String chatId) => chatId.hashCode & 0x7fffffff;

Future<void> startNotifications({
  required String newMessageText,
  required String messagesChannelName,
  required String quietMessagesChannelName,
}) async {
  _newMessageText = newMessageText;
  _messagesChannel = messagesChannel(messagesChannelName);
  _quietMessagesChannel = quietMessagesChannel(quietMessagesChannelName);

  const settings = InitializationSettings(
    android: AndroidInitializationSettings('@mipmap/ic_launcher'),
  );
  await _plugin.initialize(settings: settings);
  final android = _plugin.resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>();
  await android?.createNotificationChannel(_messagesChannel!);
  await android?.createNotificationChannel(_quietMessagesChannel!);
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
    throw StateError('Notifications are not started.');
  }
  final channel = quiet ? _quietMessagesChannel! : _messagesChannel!;
  final text = _newMessageText!;
  await _plugin.show(
    id: notificationIdForChat(chatId),
    title: text,
    body: text,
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
        ticker: text,
      ),
    ),
  );
}

Future<void> clearChatNotification(String chatId) {
  return _plugin.cancel(id: notificationIdForChat(chatId));
}
