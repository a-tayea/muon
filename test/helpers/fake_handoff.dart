import 'package:muon/domain/interfaces/handoff_clock.dart';
import 'package:muon/domain/interfaces/handoff_ports.dart';

/// Registers nothing, for tests that only need start-up to attach.
class FakeNameServer implements HandoffNameServer {
  @override
  void register(String name, void Function(Object? message) onMessage) {}

  @override
  HandoffPort? lookup(String name) => null;

  @override
  void unregister(String name) {}
}

class FakeHandoffClock implements HandoffClock {
  @override
  Future<bool> waitFor(Future<void> event, Duration timeout) async => false;
}
