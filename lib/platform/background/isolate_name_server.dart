import 'dart:async';
import 'dart:isolate';
import 'dart:ui';

import 'package:muon/domain/handoff.dart';
import 'package:muon/domain/interfaces/handoff_ports.dart';

class IsolateHandoffNameServer implements HandoffNameServer {
  final _ports = <String, ReceivePort>{};

  @override
  void register(String name, void Function(Object? message) onMessage) {
    unregister(name);
    final port = ReceivePort();
    IsolateNameServer.removePortNameMapping(name);
    IsolateNameServer.registerPortWithName(port.sendPort, name);
    port.listen(onMessage);
    _ports[name] = port;
  }

  @override
  HandoffPort? lookup(String name) {
    final sendPort = IsolateNameServer.lookupPortByName(name);
    if (sendPort == null) {
      return null;
    }
    return _SendPortAdapter(sendPort);
  }

  @override
  void unregister(String name) {
    IsolateNameServer.removePortNameMapping(name);
    _ports.remove(name)?.close();
  }
}

class IsolateReplyChannel {
  IsolateReplyChannel() : _port = ReceivePort() {
    _port.listen((message) {
      if (message == handoffAcceptedMessage && !_accepted.isCompleted) {
        _accepted.complete();
      }
      if (message == handoffDoneMessage && !_done.isCompleted) {
        _done.complete();
      }
    });
  }

  final ReceivePort _port;
  final _accepted = Completer<void>();
  final _done = Completer<void>();

  SendPort get sendPort => _port.sendPort;

  Future<void> get accepted => _accepted.future;

  Future<void> get done => _done.future;

  void close() => _port.close();
}

class _SendPortAdapter implements HandoffPort {
  _SendPortAdapter(this._port);

  final SendPort _port;

  @override
  void send(Object? message) {
    try {
      _port.send(message);
    } catch (_) {
      // A leftover mapping can point at a dead port. The waiter still
      // treats this as no "accepted" within the timeout.
    }
  }
}
