abstract class HandoffPort {
  void send(Object? message);
}

abstract class HandoffNameServer {
  void register(String name, void Function(Object? message) onMessage);

  HandoffPort? lookup(String name);

  void unregister(String name);
}
