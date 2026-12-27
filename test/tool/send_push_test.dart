import 'package:flutter_test/flutter_test.dart';

import '../../tool/send_push.dart';

void main() {
  test('the send payload is data-only and high priority', () {
    final payload = pushPayload('device-token');
    final message = payload['message'] as Map<String, Object?>;

    expect(message.containsKey('notification'), isFalse);
    expect(message.containsKey('token'), isFalse);
    expect(message['fid'], 'device-token');
    expect(message['data'], {'bench': '1'});
    expect(message['android'], {'priority': 'HIGH'});
  });

  test('armed send waits for the blocking log', () {
    expect(wantsArmed(const ['--token', 'abc']), isFalse);
    expect(wantsArmed(const ['--token', 'abc', '--armed']), isTrue);
    expect(blockingLog(), 'blocking');
    expect(adbLogcatClearArgs(), ['-s', '94639493', 'logcat', '-c']);
    expect(adbLogcatWatchArgs(), ['-s', '94639493', 'logcat', '-s', 'flutter:I']);
  });

  test('count sends several pushes after one sign-in', () {
    expect(countFrom(const ['--token', 'abc']), 1);
    expect(countFrom(const ['--token', 'abc', '--count', '5']), 5);
    expect(countFrom(const ['--count', '0', '--token', 'abc']), 0);
  });
}
