import 'package:flutter_riverpod/misc.dart';

import 'package:muon/data/crypto/key_database_path.dart';
import 'package:muon/data/crypto/key_service.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/platform/background/handoff_clock.dart';
import 'package:muon/platform/background/isolate_name_server.dart';
import 'package:muon/platform/background/port_sync_handoff.dart';
import 'package:muon/platform/secure_storage/keystore_wrapped_database_key_store.dart';

/// Supplies the real implementations. Used by the app and the background handler.
Future<List<Override>> wiring() async {
  final keyStore = KeystoreWrappedDatabaseKeyStore();
  final clock = ProductionHandoffClock();
  final nameServer = IsolateHandoffNameServer();
  final keys = MlsKeyService(
    dbPath: await keyDatabasePath(),
    keyStore: keyStore,
  );
  final handoff = PortSyncHandoff(
    nameServer: nameServer,
    clock: clock,
  );

  return [
    wrappedDatabaseKeyStoreProvider.overrideWithValue(keyStore),
    handoffClockProvider.overrideWithValue(clock),
    handoffNameServerProvider.overrideWithValue(nameServer),
    keyServiceProvider.overrideWithValue(keys),
    syncHandoffProvider.overrideWithValue(handoff),
  ];
}
