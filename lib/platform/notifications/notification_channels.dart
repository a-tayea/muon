import 'package:flutter_local_notifications/flutter_local_notifications.dart';

const messagesChannelId = 'messages';
const quietMessagesChannelId = 'quiet_messages';

AndroidNotificationChannel messagesChannel(String name) {
  return AndroidNotificationChannel(
    messagesChannelId,
    name,
    importance: Importance.high,
    playSound: true,
    enableVibration: true,
  );
}

AndroidNotificationChannel quietMessagesChannel(String name) {
  return AndroidNotificationChannel(
    quietMessagesChannelId,
    name,
    importance: Importance.low,
    playSound: false,
    enableVibration: false,
  );
}
