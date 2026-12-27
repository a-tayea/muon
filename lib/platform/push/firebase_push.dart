import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:muon/platform/push/push_log.dart';

String? pushToken;
int pushReceivedCount = 0;
void Function()? onPushReceived;
void Function()? onPushToken;

Future<void> startPush() async {
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackground);
  FirebaseMessaging.onMessage.listen((_) {
    notePushReceived();
  });

  final registered = Completer<String>();
  FirebaseMessaging.instance.onRegistered.listen((id) {
    pushToken = id;
    onPushToken?.call();
    if (!registered.isCompleted) {
      registered.complete(id);
    }
  });
  await FirebaseMessaging.instance.register();
  pushToken = await registered.future.timeout(const Duration(seconds: 20));
}

void notePushReceived() {
  pushReceivedCount++;
  debugPrint(pushReceivedLog());
  onPushReceived?.call();
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackground(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint(pushReceivedLog());
}
