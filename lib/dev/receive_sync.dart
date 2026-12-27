import 'dart:io';

import 'package:muon/data/crypto/key_database_path.dart';
import 'package:muon/data/crypto/key_service.dart';
import 'package:muon/dev/bench.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/platform/notifications/chat_notifications.dart';
import 'package:muon/platform/secure_storage/keystore_wrapped_database_key_store.dart';
import 'package:path_provider/path_provider.dart';

Bench? activeBench;
void Function()? onReceiveSync;
Duration syncDelay = Duration.zero;
Duration handoverStall = Duration.zero;
Future<void> Function(Duration duration) waitForSync = Future<void>.delayed;
File? syncDelayFile;

Future<void> Function({required String chatId, required bool quiet}) notifyChat =
    defaultNotifyChat;

Future<void> defaultNotifyChat({
  required String chatId,
  required bool quiet,
}) {
  return showChatNotification(chatId: chatId, quiet: quiet);
}

Future<void>? _running;

Future<void> receiveAndNotify([Bench? bench]) {
  final previous = _running;
  final current = () async {
    if (previous != null) {
      await previous;
      await _receiveAndNotify(bench ?? activeBench, delay: false);
      return;
    }
    await _receiveAndNotify(bench ?? activeBench, delay: true);
  }();
  _running = current;
  return current.whenComplete(() {
    if (identical(_running, current)) {
      _running = null;
    }
  });
}

Future<void> receiveAndNotifyFromOpenKeys(KeyService keys) async {
  final support = await getApplicationSupportDirectory();
  final bench = Bench(
    keys: keys,
    serverFile: File('${support.path}${Platform.pathSeparator}fake_server.json'),
  );
  await bench.loadExisting();
  syncDelayFile = bench.delayFile;
  await receiveAndNotify(bench);
}

Future<void> recordHandlerKeyOpen() async {
  final support = await getApplicationSupportDirectory();
  await Bench.recordHandlerOpen(
    File('${support.path}${Platform.pathSeparator}fake_server.json'),
  );
}

Future<KeyService> openHandlerKeys() async {
  final keys = MlsKeyService(
    dbPath: await keyDatabasePath(),
    keyStore: KeystoreWrappedDatabaseKeyStore(),
  );
  return keys;
}

Future<void> _receiveAndNotify(Bench? bench, {required bool delay}) async {
  if (bench == null) {
    return;
  }
  if (delay) {
    final wait = await _currentDelay();
    if (wait > Duration.zero) {
      await waitForSync(wait);
    }
  }
  var opened = 0;
  while (await bench.receiveNow() == 1) {
    opened++;
  }
  if (opened > 0) {
    await notifyChat(chatId: 'bench', quiet: false);
  }
  onReceiveSync?.call();
}

Future<Duration> _currentDelay() async {
  final file = syncDelayFile ?? activeBench?.delayFile;
  if (file != null && file.existsSync()) {
    final seconds = int.tryParse(file.readAsStringSync().trim()) ?? 0;
    return Duration(seconds: seconds < 0 ? 0 : seconds);
  }
  return syncDelay;
}
