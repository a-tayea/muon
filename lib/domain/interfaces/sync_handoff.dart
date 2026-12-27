import 'package:muon/domain/handoff.dart';

abstract class SyncHandoff {
  Future<void> attachApp({required Future<void> Function() runSync});

  Future<void> detachApp();

  Future<PortAttempt> requestSync();

  Future<bool> waitUntilDone();
}
