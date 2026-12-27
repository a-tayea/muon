import 'dart:async';

import 'package:muon/domain/interfaces/handoff_clock.dart';

class ProductionHandoffClock implements HandoffClock {
  @override
  Future<bool> waitFor(Future<void> signal, Duration timeout) async {
    try {
      await signal.timeout(timeout);
      return true;
    } on TimeoutException {
      return false;
    }
  }
}
