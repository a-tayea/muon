import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:muon/data/crypto/key_database_path.dart';
import 'package:muon/data/crypto/key_service.dart';
import 'package:muon/dev/bench.dart';
import 'package:muon/dev/receive_sync.dart';
import 'package:muon/platform/notifications/chat_notifications.dart';
import 'package:muon/platform/push/firebase_push.dart';
import 'package:muon/platform/push/push_log.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';
import 'package:muon/platform/secure_storage/keystore_wrapped_database_key_store.dart';
import 'package:path_provider/path_provider.dart';

class BenchScreen extends StatefulWidget {
  const BenchScreen({
    super.key,
    this.bench,
    this.autoStart = true,
    this.pushToken,
  });

  final Bench? bench;
  final bool autoStart;
  final String? pushToken;

  @override
  State<BenchScreen> createState() => _BenchScreenState();
}

class _BenchScreenState extends State<BenchScreen> {
  Bench? _bench;
  String _status = '';
  final _blockSeconds = TextEditingController(text: '1');
  final _syncDelaySeconds = TextEditingController(text: '0');
  final _handoverStallSeconds = TextEditingController(text: '0');

  String get _token => widget.pushToken ?? pushToken ?? '';

  @override
  void initState() {
    super.initState();
    onPushReceived = () {
      if (mounted) {
        setState(() {
          _status = 'push received';
        });
      }
    };
    onPushToken = () {
      if (mounted) {
        setState(() {});
      }
    };
    onReceiveSync = () {
      if (mounted) {
        setState(() {});
      }
    };
    _start();
  }

  Future<void> _start() async {
    if (!widget.autoStart) {
      return;
    }
    if (widget.bench != null) {
      _bench = widget.bench;
      await _bench!.start();
      if (mounted) {
        setState(() {});
      }
      return;
    }
    final support = await getApplicationSupportDirectory();
    final bench = Bench(
      keys: MlsKeyService(
        dbPath: await keyDatabasePath(),
        keyStore: KeystoreWrappedDatabaseKeyStore(),
      ),
      serverFile: File('${support.path}${Platform.pathSeparator}fake_server.json'),
      senderStore: _BenchSenderStore(),
    );
    while (true) {
      try {
        await bench.start();
        break;
      } on KeyDatabaseRefused {
        if (mounted) {
          setState(() => _status = 'keys busy');
        }
        await Future<void>.delayed(const Duration(seconds: 1));
      }
    }
    if (!mounted) {
      await bench.stop();
      return;
    }
    activeBench = bench;
    syncDelayFile = bench.delayFile;
    if (bench.delayFile.existsSync()) {
      _syncDelaySeconds.text = bench.delayFile.readAsStringSync().trim();
    }
    setState(() => _bench = bench);
  }

  @override
  void dispose() {
    onPushReceived = null;
    onPushToken = null;
    onReceiveSync = null;
    _blockSeconds.dispose();
    _syncDelaySeconds.dispose();
    _handoverStallSeconds.dispose();
    final bench = _bench;
    if (widget.bench == null && bench != null) {
      if (identical(activeBench, bench)) {
        activeBench = null;
      }
      bench.stop();
    }
    super.dispose();
  }

  Future<void> _receiveNow() async {
    final opened = await _bench!.receiveNow();
    setState(() {
      _status = opened == 1 ? 'opened 1' : 'opened 0';
    });
  }

  void _block() {
    final seconds = int.tryParse(_blockSeconds.text) ?? 1;
    _bench!.blockMainThread(Duration(seconds: seconds));
    setState(() {
      _status = 'blocked ${seconds}s';
    });
  }

  Future<void> _armBlock() async {
    for (var left = Bench.armBlockWait.inSeconds; left > 0; left--) {
      if (!mounted) {
        return;
      }
      setState(() {
        _status = 'blocking in ${left}s';
      });
      await Bench.waitBeforeArmedBlock(wait: const Duration(seconds: 1));
    }
    if (!mounted) {
      return;
    }
    debugPrint(blockingLog());
    _block();
  }

  Future<void> _addWaiting() async {
    await _bench!.addWaitingMessage('waiting');
    setState(() {
      _status = 'waiting ${_bench!.waitingCount}';
    });
  }

  Future<void> _setSyncDelay() async {
    final seconds = int.tryParse(_syncDelaySeconds.text) ?? 0;
    final delay = Duration(seconds: seconds < 0 ? 0 : seconds);
    syncDelay = delay;
    await _bench!.writeSyncDelay(delay);
    setState(() {
      _status = 'sync delay ${delay.inSeconds}s';
    });
  }

  void _setHandoverStall() {
    final seconds = int.tryParse(_handoverStallSeconds.text) ?? 0;
    handoverStall = Duration(seconds: seconds < 0 ? 0 : seconds);
    setState(() {
      _status = 'handover stall ${handoverStall.inSeconds}s';
    });
  }

  Future<void> _notifyTwice() async {
    await showChatNotification(chatId: 'bench', quiet: false);
    await showChatNotification(chatId: 'bench', quiet: false);
    setState(() {
      _status = 'notified twice';
    });
  }

  Future<void> _notifyQuiet() async {
    await showChatNotification(chatId: 'bench-quiet', quiet: true);
    setState(() {
      _status = 'quiet notified';
    });
  }

  @override
  Widget build(BuildContext context) {
    final bench = _bench;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (_token.isNotEmpty) SelectableText(_token),
            if (pushReceivedCount > 0) Text('pushes $pushReceivedCount'),
            if (bench != null) ...[
              Text(bench.keyOpenLog),
              Text('waiting ${bench.waitingCount}'),
              Text('opened ${bench.openedCount}'),
              if (_status.isNotEmpty) Text(_status),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _receiveNow,
                child: const Text('receive now'),
              ),
              ElevatedButton(
                onPressed: _addWaiting,
                child: const Text('add waiting'),
              ),
              TextField(
                controller: _syncDelaySeconds,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'sync delay seconds',
                ),
              ),
              ElevatedButton(
                onPressed: _setSyncDelay,
                child: const Text('set sync delay'),
              ),
              TextField(
                controller: _handoverStallSeconds,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'stall handover seconds',
                ),
              ),
              ElevatedButton(
                onPressed: _setHandoverStall,
                child: const Text('set handover stall'),
              ),
              TextField(
                controller: _blockSeconds,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'block seconds',
                ),
              ),
              ElevatedButton(
                onPressed: _block,
                child: const Text('block main thread'),
              ),
              ElevatedButton(
                onPressed: _armBlock,
                child: const Text('arm block'),
              ),
              ElevatedButton(
                onPressed: _notifyTwice,
                child: const Text('notify twice'),
              ),
              ElevatedButton(
                onPressed: _notifyQuiet,
                child: const Text('notify quiet'),
              ),
            ] else if (_status.isNotEmpty)
              Text(_status),
          ],
        ),
      ),
    );
  }
}

class _BenchSenderStore implements WrappedDatabaseKeyStore {
  _BenchSenderStore()
    : _storage = const FlutterSecureStorage(
        aOptions: AndroidOptions(resetOnError: false),
      );

  static const _storageKey = 'muon.bench_sender';

  final FlutterSecureStorage _storage;

  @override
  Future<Uint8List?> readKey() async {
    final stored = await _storage.read(key: _storageKey);
    if (stored == null || stored.isEmpty) {
      return null;
    }
    return Uint8List.fromList(base64Decode(stored));
  }

  @override
  Future<void> writeKey(Uint8List key) {
    return _storage.write(key: _storageKey, value: base64Encode(key));
  }
}
