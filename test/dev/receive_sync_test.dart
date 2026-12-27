import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:muon/data/crypto/key_service.dart';
import 'package:muon/dev/bench.dart';
import 'package:muon/dev/receive_sync.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';

void main() {
  late Directory dir;
  late Bench bench;
  late List<String> notices;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('muon_receive_');
    bench = Bench(
      keys: MlsKeyService(
        dbPath: '${dir.path}${Platform.pathSeparator}keys.db',
        keyStore: MemoryKeyStore(),
      ),
      serverFile: File('${dir.path}${Platform.pathSeparator}fake_server.json'),
    );
    await bench.start();
    notices = <String>[];
    notifyChat = ({required chatId, required quiet}) async {
      notices.add('$chatId:$quiet');
    };
  });

  tearDown(() async {
    notifyChat = defaultNotifyChat;
    await bench.stop();
    if (dir.existsSync()) {
      await dir.delete(recursive: true);
    }
  });

  test('receive sync opens every waiting message and notifies once', () async {
    await bench.addWaitingMessage('second');
    expect(bench.waitingCount, 2);

    await receiveAndNotify(bench);

    expect(bench.waitingCount, 0);
    expect(bench.openedCount, 2);
    expect(notices, ['bench:false']);
  });

  test('receive sync notifies nothing when no message is waiting', () async {
    await bench.receiveNow();
    notices.clear();

    await receiveAndNotify(bench);

    expect(bench.openedCount, 1);
    expect(notices, isEmpty);
  });
}

class MemoryKeyStore implements WrappedDatabaseKeyStore {
  Uint8List? _key;

  @override
  Future<Uint8List?> readKey() async =>
      _key == null ? null : Uint8List.fromList(_key!);

  @override
  Future<void> writeKey(Uint8List key) async {
    _key = Uint8List.fromList(key);
  }
}
