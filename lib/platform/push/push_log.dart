String pushReceivedLog() => 'push received';

String blockingLog() => 'blocking';

String handlerDoneLog({required bool finished, required int seconds}) {
  return finished
      ? 'handler done ${seconds}s'
      : 'handler done timeout ${seconds}s';
}
