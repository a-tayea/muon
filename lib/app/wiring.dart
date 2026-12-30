import 'package:flutter_riverpod/misc.dart';

import 'package:muon/data/crypto/key_database_path.dart';
import 'package:muon/data/crypto/key_service.dart';
import 'package:muon/data/local/app_database.dart';
import 'package:muon/data/local/app_database_path.dart';
import 'package:muon/data/local/open_app_database.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/domain/interfaces/sync_handoff.dart';
import 'package:muon/platform/background/handoff_clock.dart';
import 'package:muon/platform/background/isolate_name_server.dart';
import 'package:muon/platform/background/port_sync_handoff.dart';
import 'package:muon/platform/secure_storage/keystore_wrapped_database_key_store.dart';

/// Kept so the encrypted connection stays open for the life of the isolate.
AppDatabase? wiredAppDatabase;

/// Closes the encrypted app database opened by [wiring].
Future<void> closeWiredAppDatabase() async {
  final database = wiredAppDatabase;
  wiredAppDatabase = null;
  if (database != null) {
    await database.close();
  }
}

/// The push hand-over on its own. It opens no database, so the push handler can
/// ask the running app first.
SyncHandoff createSyncHandoff() {
  return PortSyncHandoff(
    nameServer: IsolateHandoffNameServer(),
    clock: ProductionHandoffClock(),
  );
}

/// Supplies the real implementations. Used by the app and the background handler.
Future<List<Override>> wiring() async {
  await closeWiredAppDatabase();
  final keyStore = KeystoreWrappedDatabaseKeyStore();
  final appKeyStore = KeystoreWrappedDatabaseKeyStore(
    storageKey: KeystoreWrappedDatabaseKeyStore.appDatabaseStorageKey,
  );
  try {
    wiredAppDatabase = await openEncryptedAppDatabase(
      path: await appDatabasePath(),
      keyStore: appKeyStore,
    );
  } catch (_) {
    await closeWiredAppDatabase();
    rethrow;
  }
  final clock = ProductionHandoffClock();
  final nameServer = IsolateHandoffNameServer();
  final keys = MlsKeyService(
    dbPath: await keyDatabasePath(),
    keyStore: keyStore,
  );
  final handoff = PortSyncHandoff(nameServer: nameServer, clock: clock);

  return [
    wrappedDatabaseKeyStoreProvider.overrideWithValue(keyStore),
    handoffClockProvider.overrideWithValue(clock),
    handoffNameServerProvider.overrideWithValue(nameServer),
    keyServiceProvider.overrideWithValue(keys),
    syncHandoffProvider.overrideWithValue(handoff),
  ];
}
