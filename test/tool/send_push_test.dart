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
}
