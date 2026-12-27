import 'package:flutter_local_notifications/flutter_local_notifications.dart';

const lockScreenText = 'New message';
const notificationTitle = 'New message';
const notificationBody = 'New message';

const messagesChannel = AndroidNotificationChannel(
  'messages',
  'Messages',
  importance: Importance.high,
  playSound: true,
  enableVibration: true,
);

const quietMessagesChannel = AndroidNotificationChannel(
  'quiet_messages',
  'Quiet messages',
  importance: Importance.low,
  playSound: false,
  enableVibration: false,
);
