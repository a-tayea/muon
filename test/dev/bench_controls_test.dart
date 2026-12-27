import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:muon/data/crypto/key_service.dart';
import 'package:muon/dev/bench.dart';
import 'package:muon/dev/receive_sync.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';

void main() {
  late Directory dir;
  late MemoryKeyStore keyStore;
  late MemoryKeyStore senderStore;
  late Bench bench;

  Bench openBench() {
    return Bench(
      keys: MlsKeyService(
        dbPath: '${dir.path}${Platform.pathSeparator}keys.db',
        keyStore: keyStore,
      ),
      serverFile: File('${dir.path}${Platform.pathSeparator}fake_server.json'),
      senderStore: senderStore,
    );
  }

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('muon_controls_');
    keyStore = MemoryKeyStore();
    senderStore = MemoryKeyStore();
    bench = openBench();
    await bench.start();
  });

  tearDown(() async {
    syncDelay = Duration.zero;
    handoverStall = Duration.zero;
    waitForSync = Future<void>.delayed;
    await bench.stop();
    if (dir.existsSync()) {
      await dir.delete(recursive: true);
    }
  });

  test('add waiting adds one message to the fake server', () async {
    expect(bench.waitingCount, 1);
    await bench.addWaitingMessage('waiting');
    expect(bench.waitingCount, 2);
  });

  test('add waiting still works after the bench is closed and reopened', () async {
    await bench.stop();
    bench = openBench();
    await bench.start();
    expect(bench.waitingCount, 1);
    await bench.addWaitingMessage('waiting');
    expect(bench.waitingCount, 2);
  });

  test('sync delay waits before receive, and a queued second call does not wait again', () async {
    final waits = <Duration>[];
    syncDelay = const Duration(seconds: 30);
    waitForSync = (duration) async {
      waits.add(duration);
    };
    notifyChat = ({required chatId, required quiet}) async {};

    final first = receiveAndNotify(bench);
    final second = receiveAndNotify(bench);
    await first;
    await second;

    expect(waits, [const Duration(seconds: 30)]);
    expect(bench.waitingCount, 0);
    notifyChat = defaultNotifyChat;
  });

  test('armed block waits before the main thread is blocked', () async {
    final waits = <Duration>[];
    await Bench.waitBeforeArmedBlock(
      waitFor: (duration) async {
        waits.add(duration);
      },
    );
    expect(waits, [Bench.armBlockWait]);
    expect(Bench.armBlockWait, const Duration(seconds: 10));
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
