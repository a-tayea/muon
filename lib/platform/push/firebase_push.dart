import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:muon/platform/push/push_log.dart';

Future<void> Function()? onForegroundPush;

Future<void> startPush({
  required BackgroundMessageHandler backgroundHandler,
  Future<void> Function()? onPush,
}) async {
  onForegroundPush = onPush;
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(backgroundHandler);
  FirebaseMessaging.onMessage.listen((_) {
    notePushReceived();
    onForegroundPush?.call();
  });

  // Fails while offline. The caller carries on, and the next start tries again.
  await FirebaseMessaging.instance.register();
}

void notePushReceived() {
  debugPrint(pushReceivedLog());
}
