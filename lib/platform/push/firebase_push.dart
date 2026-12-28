import 'dart:async';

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

  final registered = Completer<String>();
  FirebaseMessaging.instance.onRegistered.listen((id) {
    if (!registered.isCompleted) {
      registered.complete(id);
    }
  });
  await FirebaseMessaging.instance.register();
  await registered.future.timeout(const Duration(seconds: 20));
}

void notePushReceived() {
  debugPrint(pushReceivedLog());
}
