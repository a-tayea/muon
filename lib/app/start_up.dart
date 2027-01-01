import 'package:flutter/foundation.dart';

import 'package:muon/app/background.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/domain/interfaces/sync_handoff.dart';
import 'package:muon/platform/notifications/chat_notifications.dart';
import 'package:muon/platform/push/firebase_push.dart';

/// Starts the services behind the visible app. Runs after the first screen.
///
/// Notification permission is not requested here. R-NOTE-4 asks for it after
/// the first chat opens.
Future<void> startUp({
  required SyncHandoff handoff,
  required Future<void> Function() topUpKeyPackages,
  required Future<void> Function() syncCircles,
}) async {
  await handoff.attachApp(runSync: () async {});
  await runStartUpStep(
    'notifications',
    () => startNotifications(
      newMessageText: Strings.newMessage,
      messagesChannelName: Strings.messagesChannelName,
      quietMessagesChannelName: Strings.quietMessagesChannelName,
    ),
  );
  // Side by side: push registration can wait a long time, offline for one.
  await Future.wait([
    runStartUpStep(
      'push',
      () => startPush(backgroundHandler: firebaseMessagingBackground),
    ),
    runStartUpStep('key packages', topUpKeyPackages),
    runStartUpStep('circles', syncCircles),
  ]);
}

/// Runs one step and keeps going if it fails. Being offline is normal.
///
/// The log names the step only, because an error could contain a push token.
Future<void> runStartUpStep(String name, Future<void> Function() step) async {
  try {
    await step();
  } catch (_) {
    debugPrint('start-up step failed: $name');
  }
}
