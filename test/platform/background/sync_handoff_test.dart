import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:muon/app/background.dart';
import 'package:muon/domain/entities/account_keys.dart';
import 'package:muon/domain/entities/key_packages.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/handoff.dart';
import 'package:muon/domain/interfaces/handoff_clock.dart';
import 'package:muon/domain/interfaces/handoff_ports.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/platform/background/port_sync_handoff.dart';

void main() {
  test('production timeouts are exactly 2 seconds and 20 seconds', () {
    expect(handoffAcceptedTimeout, const Duration(seconds: 2));
    expect(handoffDoneTimeout, const Duration(seconds: 20));
  });

  test('accepted: handler never opens the keys', () async {
    final env = _Env.withLiveApp();
    await env.app.attachApp(runSync: env.appSync);
    env.keys.openSucceeds = true;

    await runBackgroundSync(
      handoff: env.handler,
      prepare: env.prepare,
      sync: env.handlerSync,
    );

    expect(env.prepareCount, 0, reason: 'the app database must stay closed');
    expect(env.keys.openCount, 0);
    expect(env.appSyncCount, 1);
    expect(env.handlerSyncCount, 0);
    expect(env.clock.waits, contains(handoffAcceptedTimeout));
    expect(env.clock.waits, contains(handoffDoneTimeout));
  });

  test('no port: handler opens the keys and syncs', () async {
    final env = _Env.withoutApp();
    env.keys.openSucceeds = true;

    await runBackgroundSync(
      handoff: env.handler,
      prepare: env.prepare,
      sync: env.handlerSync,
    );

    expect(env.keys.openCount, 1);
    expect(env.keys.closeCount, 1);
    expect(env.handlerSyncCount, 1);
    expect(env.appSyncCount, 0);
  });

  test('a database that cannot open tries the port once more', () async {
    final env = _Env.withoutApp();
    env.onPrepare = () async {
      await env.app.attachApp(runSync: env.appSync);
      throw StateError('locked');
    };

    await runBackgroundSync(
      handoff: env.handler,
      prepare: env.prepare,
      sync: env.handlerSync,
    );

    expect(env.handler.requestAttempts, 2);
    expect(env.appSyncCount, 1);
    expect(env.keys.openCount, 0);
    expect(env.handlerSyncCount, 0);
  });

  test('a database that cannot open is reported when no app answers', () async {
    final env = _Env.withoutApp();
    env.onPrepare = () async => throw StateError('locked');

    await expectLater(
      runBackgroundSync(
        handoff: env.handler,
        prepare: env.prepare,
        sync: env.handlerSync,
      ),
      throwsStateError,
    );
    expect(env.handler.requestAttempts, 2);
    expect(env.handlerSyncCount, 0);
  });

  test('a leftover port is treated as no accepted within 2 seconds', () async {
    final env = _Env.withDeadPort();
    env.clock.hangAccepted = true;
    env.keys.openSucceeds = true;

    await runBackgroundSync(
      handoff: env.handler,
      prepare: env.prepare,
      sync: env.handlerSync,
    );

    expect(env.clock.waits.first, handoffAcceptedTimeout);
    expect(env.handler.requestAttempts, 1);
    expect(env.keys.openCount, 1);
    expect(env.handlerSyncCount, 1);
  });

  test('no answer in 2 seconds tries the keys, then the port once more', () async {
    final env = _Env.withSilentApp();
    env.clock.hangAccepted = true;
    env.keys.openSucceeds = false;

    await runBackgroundSync(
      handoff: env.handler,
      prepare: env.prepare,
      sync: env.handlerSync,
    );

    expect(env.clock.waits.where((wait) => wait == handoffAcceptedTimeout).length, 2);
    expect(env.handler.requestAttempts, 2);
    expect(env.keys.openCount, 1);
    expect(env.handlerSyncCount, 0);
    expect(env.appSyncCount, 0);
  });

  test('accepted but no done in 20 seconds ends the handler', () async {
    final env = _Env.withLiveApp(sendDone: false);
    env.clock.hangDone = true;
    env.keys.openSucceeds = true;

    await env.app.attachApp(runSync: env.appSync);
    await runBackgroundSync(
      handoff: env.handler,
      prepare: env.prepare,
      sync: env.handlerSync,
    );

    expect(env.keys.openCount, 0);
    expect(env.clock.waits, contains(handoffDoneTimeout));
    expect(env.appSyncCount, 1);
  });

  test('the app accepts every waiting handler, runs one sync, replies done to each', () async {
    final env = _Env.withLiveApp();
    final started = Completer<void>();
    final release = Completer<void>();
    var syncs = 0;
    await env.app.attachApp(
      runSync: () async {
        syncs++;
        started.complete();
        await release.future;
      },
    );

    final first = env.handler.requestSync();
    final second = env.handlerB.requestSync();
    await started.future;
    expect(await first, PortAttempt.accepted);
    expect(await second, PortAttempt.accepted);
    expect(syncs, 1);

    release.complete();
    expect(await env.handler.waitUntilDone(), isTrue);
    expect(await env.handlerB.waitUntilDone(), isTrue);
    expect(syncs, 1);
  });

  test('a late done to a dead port is harmless', () async {
    final env = _Env.withLiveApp();
    final release = Completer<void>();
    await env.app.attachApp(
      runSync: () async {
        env.appSyncCount++;
        await release.future;
      },
    );
    expect(await env.handler.requestSync(), PortAttempt.accepted);
    env.handler.dropReplyPort();
    release.complete();
    await Future<void>.delayed(Duration.zero);
    expect(env.appSyncCount, 1);
  });
}

class _Env {
  _Env._({
    required this.server,
    required this.clock,
    required this.app,
    required this.handler,
    required this.handlerB,
    required this.keys,
  });

  factory _Env.withLiveApp({bool sendDone = true}) {
    final server = MemoryNameServer();
    final clock = FakeHandoffClock();
    final app = PortSyncHandoff(nameServer: server, clock: clock);
    if (!sendDone) {
      app.skipDoneForTest = true;
    }
    return _Env._(
      server: server,
      clock: clock,
      app: app,
      handler: PortSyncHandoff(nameServer: server, clock: clock),
      handlerB: PortSyncHandoff(nameServer: server, clock: clock),
      keys: FakeKeyService(),
    );
  }

  factory _Env.withoutApp() {
    final server = MemoryNameServer();
    final clock = FakeHandoffClock();
    return _Env._(
      server: server,
      clock: clock,
      app: PortSyncHandoff(nameServer: server, clock: clock),
      handler: PortSyncHandoff(nameServer: server, clock: clock),
      handlerB: PortSyncHandoff(nameServer: server, clock: clock),
      keys: FakeKeyService(),
    );
  }

  factory _Env.withDeadPort() {
    final server = MemoryNameServer()..registerDead(syncHandoffPortName);
    final clock = FakeHandoffClock();
    return _Env._(
      server: server,
      clock: clock,
      app: PortSyncHandoff(nameServer: server, clock: clock),
      handler: PortSyncHandoff(nameServer: server, clock: clock),
      handlerB: PortSyncHandoff(nameServer: server, clock: clock),
      keys: FakeKeyService(),
    );
  }

  factory _Env.withSilentApp() {
    final server = MemoryNameServer()..registerSilent(syncHandoffPortName);
    final clock = FakeHandoffClock();
    return _Env._(
      server: server,
      clock: clock,
      app: PortSyncHandoff(nameServer: server, clock: clock),
      handler: PortSyncHandoff(nameServer: server, clock: clock),
      handlerB: PortSyncHandoff(nameServer: server, clock: clock),
      keys: FakeKeyService(),
    );
  }

  final MemoryNameServer server;
  final FakeHandoffClock clock;
  final PortSyncHandoff app;
  final PortSyncHandoff handler;
  final PortSyncHandoff handlerB;
  final FakeKeyService keys;

  int prepareCount = 0;
  Future<void> Function()? onPrepare;
  int appSyncCount = 0;
  int handlerSyncCount = 0;
  final _appSyncDone = Completer<void>();

  Future<void> get appSyncFinished => _appSyncDone.future;

  Future<void> appSync() async {
    appSyncCount++;
    if (!_appSyncDone.isCompleted) {
      _appSyncDone.complete();
    }
  }

  Future<KeyService> prepare() async {
    prepareCount++;
    await onPrepare?.call();
    return keys;
  }

  Future<void> handlerSync() async {
    handlerSyncCount++;
  }
}

class FakeHandoffClock implements HandoffClock {
  FakeHandoffClock({this.timeOuts = false});

  final bool timeOuts;
  bool hangAccepted = false;
  bool hangDone = false;
  final waits = <Duration>[];

  @override
  Future<bool> waitFor(Future<void> signal, Duration timeout) async {
    waits.add(timeout);
    if (timeOuts) {
      return false;
    }
    if (hangAccepted && timeout == handoffAcceptedTimeout) {
      return false;
    }
    if (hangDone && timeout == handoffDoneTimeout) {
      return false;
    }
    await signal;
    return true;
  }
}

class FakeKeyService implements KeyService {
  bool openSucceeds = true;
  int openCount = 0;
  int closeCount = 0;

  @override
  Future<void> open() async {
    openCount++;
    if (!openSucceeds) {
      throw const KeyDatabaseRefused();
    }
  }

  @override
  Future<void> close() async {
    closeCount++;
  }

  @override
  Future<T> enqueue<T>(Future<T> Function() work) => work();

  @override
  Future<Uint8List> openMessage({
    required List<int> groupId,
    required List<int> messageBytes,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<void> ensureOpen() {
    throw UnimplementedError();
  }

  @override
  Future<AccountKeys> createAccountKeys() {
    throw UnimplementedError();
  }

  @override
  Future<NewKeyPackages> createKeyPackages({
    required String accountId,
    required AccountKeys keys,
    required int singleUse,
    required bool lastResort,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<void> joinGroup(List<int> welcomeBytes) {
    throw UnimplementedError();
  }
}

class MemoryNameServer implements HandoffNameServer {
  final _listeners = <String, void Function(Object? message)>{};

  void registerDead(String name) {
    _listeners[name] = (_) {};
  }

  void registerSilent(String name) {
    _listeners[name] = (_) {};
  }

  @override
  void register(String name, void Function(Object? message) onMessage) {
    _listeners[name] = onMessage;
  }

  @override
  HandoffPort? lookup(String name) {
    final listener = _listeners[name];
    if (listener == null) {
      return null;
    }
    return _MemoryPort(listener);
  }

  @override
  void unregister(String name) {
    _listeners.remove(name);
  }
}

class _MemoryPort implements HandoffPort {
  _MemoryPort(this._listener);

  final void Function(Object? message) _listener;

  @override
  void send(Object? message) => _listener(message);
}

