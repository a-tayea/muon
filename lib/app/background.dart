import 'package:muon/domain/failures.dart';
import 'package:muon/domain/handoff.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/domain/interfaces/sync_handoff.dart';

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
Future<void> backgroundMain() async {
  // Push registration arrives in M0-06. The hand-over itself is runBackgroundSync.
}
