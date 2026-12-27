import 'package:flutter_test/flutter_test.dart';
import 'package:muon/platform/push/push_log.dart';

void main() {
  test('handler done logs are timing only', () {
    expect(
      handlerDoneLog(finished: true, seconds: 3),
      'handler done 3s',
    );
    expect(
      handlerDoneLog(finished: false, seconds: 20),
      'handler done timeout 20s',
    );
    expect(handlerDoneLog(finished: false, seconds: 20).contains('token'), isFalse);
  });
}
