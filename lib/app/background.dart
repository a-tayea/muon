import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:muon/dev/receive_sync.dart';
import 'package:muon/platform/push/push_log.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/handoff.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/domain/interfaces/sync_handoff.dart';
import 'package:muon/platform/background/handoff_clock.dart';
import 'package:muon/platform/background/isolate_name_server.dart';
import 'package:muon/platform/background/port_sync_handoff.dart';
import 'package:muon/platform/notifications/chat_notifications.dart';

Future<void> runBackgroundSync({
  required SyncHandoff handoff,
  required KeyService keys,
  required Future<void> Function() sync,
}) async {
  Future<bool> tryPort() async {
    final attempt = await handoff.requestSync();
    if (attempt == PortAttempt.accepted) {
      final started = DateTime.now();
      final finished = await handoff.waitUntilDone();
      debugPrint(
        handlerDoneLog(
          finished: finished,
          seconds: DateTime.now().difference(started).inSeconds,
        ),
      );
      return true;
    }
    return false;
  }

  if (await tryPort()) {
    return;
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
  await startNotifications();
  final keys = await openHandlerKeys();
  await runBackgroundSync(
    handoff: PortSyncHandoff(
      nameServer: IsolateHandoffNameServer(),
      clock: ProductionHandoffClock(),
    ),
    keys: keys,
    sync: () async {
      await recordHandlerKeyOpen();
      await receiveAndNotifyFromOpenKeys(keys);
    },
  );
}
