import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:muon/app/wiring.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/handoff.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/domain/interfaces/sync_handoff.dart';
import 'package:muon/platform/notifications/chat_notifications.dart';
import 'package:muon/platform/push/push_log.dart';

/// Asks the running app to sync, and does the work here only if nobody answers.
///
/// [prepare] opens the app database and returns the key service. It runs only
/// after the app did not answer. If it fails, the app may have started at the
/// same moment, so the port is tried once more.
Future<void> runBackgroundSync({
  required SyncHandoff handoff,
  required Future<KeyService> Function() prepare,
  required Future<void> Function() sync,
}) async {
  Future<bool> tryPort() async {
    final attempt = await handoff.requestSync();
    if (attempt == PortAttempt.accepted) {
      await handoff.waitUntilDone();
      return true;
    }
    return false;
  }

  if (await tryPort()) {
    return;
  }

  final KeyService keys;
  try {
    keys = await prepare();
  } catch (_) {
    if (await tryPort()) {
      return;
    }
    rethrow;
  }

  try {
    await keys.open();
  } on KeyDatabaseRefused {
    await tryPort();
    return;
  }

  try {
    await sync();
  } finally {
    await keys.close();
  }
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackground(RemoteMessage message) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  debugPrint(pushReceivedLog());
  await backgroundMain();
}

@pragma('vm:entry-point')
Future<void> backgroundMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  ProviderContainer? container;
  try {
    await runBackgroundSync(
      handoff: createSyncHandoff(),
      prepare: () async {
        await startNotifications(
          newMessageText: Strings.newMessage,
          messagesChannelName: Strings.messagesChannelName,
          quietMessagesChannelName: Strings.quietMessagesChannelName,
        );
        final wired = ProviderContainer(overrides: await wiring());
        container = wired;
        return wired.read(keyServiceProvider);
      },
      sync: () async {},
    );
  } finally {
    await closeWiredAppDatabase();
    container?.dispose();
  }
}
