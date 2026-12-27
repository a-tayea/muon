import 'dart:io';

import 'package:flutter/material.dart';
import 'package:muon/data/crypto/key_database_path.dart';
import 'package:muon/data/crypto/key_service.dart';
import 'package:muon/dev/bench.dart';
import 'package:muon/dev/receive_sync.dart';
import 'package:muon/platform/notifications/chat_notifications.dart';
import 'package:muon/platform/push/firebase_push.dart';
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
    );
    await bench.start();
    if (!mounted) {
      await bench.stop();
      return;
    }
    activeBench = bench;
    setState(() => _bench = bench);
  }

  @override
  void dispose() {
    onPushReceived = null;
    onPushToken = null;
    onReceiveSync = null;
    _blockSeconds.dispose();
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
