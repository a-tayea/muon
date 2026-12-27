abstract class HandoffClock {
  Future<bool> waitFor(Future<void> signal, Duration timeout);
}
