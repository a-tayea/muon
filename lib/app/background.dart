import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:muon/data/crypto/key_database_path.dart';
import 'package:muon/data/crypto/key_service.dart';
import 'package:muon/design/strings.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/handoff.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/domain/interfaces/sync_handoff.dart';
import 'package:muon/platform/background/handoff_clock.dart';
import 'package:muon/platform/background/isolate_name_server.dart';
import 'package:muon/platform/background/port_sync_handoff.dart';
import 'package:muon/platform/notifications/chat_notifications.dart';
import 'package:muon/platform/push/push_log.dart';
import 'package:muon/platform/secure_storage/keystore_wrapped_database_key_store.dart';

Future<void> runBackgroundSync({
  required SyncHandoff handoff,
  required KeyService keys,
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
  await startNotifications(
    newMessageText: Strings.newMessage,
    messagesChannelName: Strings.messagesChannelName,
    quietMessagesChannelName: Strings.quietMessagesChannelName,
  );
  final keys = await openHandlerKeys();
  await runBackgroundSync(
    handoff: PortSyncHandoff(
      nameServer: IsolateHandoffNameServer(),
      clock: ProductionHandoffClock(),
    ),
    keys: keys,
    sync: () async {},
  );
}

Future<KeyService> openHandlerKeys() async {
  return MlsKeyService(
    dbPath: await keyDatabasePath(),
    keyStore: KeystoreWrappedDatabaseKeyStore(),
  );
}
