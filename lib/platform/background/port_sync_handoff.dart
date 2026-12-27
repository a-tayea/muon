import 'dart:async';
import 'dart:isolate';

import 'package:muon/domain/handoff.dart';
import 'package:muon/domain/interfaces/handoff_clock.dart';
import 'package:muon/domain/interfaces/handoff_ports.dart';
import 'package:muon/domain/interfaces/sync_handoff.dart';

class PortSyncHandoff implements SyncHandoff {
  PortSyncHandoff({
    required this.nameServer,
    required this.clock,
  });

  final HandoffNameServer nameServer;
  final HandoffClock clock;

  bool skipDoneForTest = false;
  int requestAttempts = 0;
  Duration Function()? acceptDelay;

  Future<void> Function()? _runSync;
  final _waiting = <SendPort>[];
  bool _syncing = false;
  bool _queued = false;

  ReceivePort? _replyPort;
  Completer<void>? _done;

  @override
  Future<void> attachApp({required Future<void> Function() runSync}) async {
    _runSync = runSync;
    nameServer.register(syncHandoffPortName, _onAppMessage);
  }

  @override
  Future<void> detachApp() async {
    nameServer.unregister(syncHandoffPortName);
    _runSync = null;
    _waiting.clear();
  }

  @override
  Future<PortAttempt> requestSync() async {
    requestAttempts++;
    final port = nameServer.lookup(syncHandoffPortName);
    if (port == null) {
      return PortAttempt.noPort;
    }

    _closeReplyPort();
    final accepted = Completer<void>();
    final done = Completer<void>();
    final reply = ReceivePort();
    _replyPort = reply;
    _done = done;
    reply.listen((message) {
      if (message == handoffAcceptedMessage && !accepted.isCompleted) {
        accepted.complete();
      }
      if (message == handoffDoneMessage && !done.isCompleted) {
        done.complete();
      }
    });

    try {
      port.send([handoffSyncMessage, reply.sendPort]);
    } catch (_) {
      // Dead leftover ports still count as no accepted within 2 seconds.
    }

    final answered = await clock.waitFor(
      accepted.future,
      handoffAcceptedTimeout,
    );
    return answered ? PortAttempt.accepted : PortAttempt.noAnswer;
  }

  @override
  Future<bool> waitUntilDone() async {
    final done = _done;
    if (done == null) {
      return false;
    }
    return clock.waitFor(done.future, handoffDoneTimeout);
  }

  void dropReplyPort() => _closeReplyPort();

  void _onAppMessage(Object? message) {
    if (message is! List || message.length < 2) {
      return;
    }
    if (message[0] != handoffSyncMessage) {
      return;
    }
    final reply = message[1];
    if (reply is! SendPort) {
      return;
    }
    unawaited(_acceptLater(reply));
  }

  Future<void> _acceptLater(SendPort reply) async {
    final delay = acceptDelay?.call() ?? Duration.zero;
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    _safeSend(reply, handoffAcceptedMessage);
    _waiting.add(reply);
    unawaited(_drain());
  }

  Future<void> _drain() async {
    if (_syncing) {
      _queued = true;
      return;
    }
    _syncing = true;
    try {
      await Future<void>.value();
      do {
        _queued = false;
        final batch = List<SendPort>.of(_waiting);
        _waiting.clear();
        final runSync = _runSync;
        if (runSync != null) {
          await runSync();
        }
        if (!skipDoneForTest) {
          for (final reply in batch) {
            _safeSend(reply, handoffDoneMessage);
          }
        }
      } while (_queued || _waiting.isNotEmpty);
    } finally {
      _syncing = false;
    }
  }

  void _safeSend(SendPort port, String message) {
    try {
      port.send(message);
    } catch (_) {
      // A late done to a dead handler port is harmless.
    }
  }

  void _closeReplyPort() {
    _replyPort?.close();
    _replyPort = null;
  }
}
