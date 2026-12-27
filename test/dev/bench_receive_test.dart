import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:muon/data/crypto/key_service.dart';
import 'package:muon/dev/bench.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';

void main() {
  late Directory dir;
  late Bench bench;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('muon_bench_');
    bench = Bench(
      keys: MlsKeyService(
        dbPath: '${dir.path}${Platform.pathSeparator}keys.db',
        keyStore: MemoryKeyStore(),
      ),
      serverFile: File('${dir.path}${Platform.pathSeparator}fake_server.json'),
    );
    await bench.start();
  });

  tearDown(() async {
    await bench.stop();
    if (dir.existsSync()) {
      await dir.delete(recursive: true);
    }
  });

  test('receive now opens one waiting message, and a second tap opens nothing', () async {
    expect(bench.waitingCount, 1);

    final first = await bench.receiveNow();
    expect(first, 1);
    expect(bench.openedCount, 1);
    expect(bench.waitingCount, 0);

    final second = await bench.receiveNow();
    expect(second, 0);
    expect(bench.openedCount, 1);
    expect(bench.waitingCount, 0);
  });

  test('the bench logs key opens as counts only', () async {
    expect(bench.keyOpenLog, 'keys opened: app=1 handler=0');
    expect(bench.keyOpenLog.contains('key='), isFalse);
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
