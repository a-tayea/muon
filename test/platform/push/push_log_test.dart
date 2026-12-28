import 'package:flutter_test/flutter_test.dart';
import 'package:muon/platform/push/push_log.dart';

void main() {
  test('the push log line does not include the token', () {
    const token = 'secret-token-value';
    final line = pushReceivedLog();
    expect(line, 'push received');
    expect(line.contains(token), isFalse);
  });
}
