import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/message_status.dart';
import 'package:muon/domain/rules/message_status_order.dart';

void main() {
  const allowed = <(MessageStatus, MessageStatus)>{
    (MessageStatus.held, MessageStatus.held),
    (MessageStatus.held, MessageStatus.sent),
    (MessageStatus.held, MessageStatus.delivered),
    (MessageStatus.held, MessageStatus.notDelivered),
    (MessageStatus.sent, MessageStatus.sent),
    (MessageStatus.sent, MessageStatus.delivered),
    (MessageStatus.sent, MessageStatus.notDelivered),
    (MessageStatus.delivered, MessageStatus.delivered),
    (MessageStatus.delivered, MessageStatus.read),
    (MessageStatus.read, MessageStatus.read),
    (MessageStatus.notDelivered, MessageStatus.notDelivered),
  };

  test('every ordered pair of statuses is covered', () {
    expect(MessageStatus.values.length * MessageStatus.values.length, 25);
  });

  for (final from in MessageStatus.values) {
    for (final to in MessageStatus.values) {
      final mayMove = allowed.contains((from, to));
      test(
        '${from.name} -> ${to.name} is ${mayMove ? 'allowed' : 'refused'}',
        () {
          expect(canMoveMessageStatus(from: from, to: to), mayMove);
        },
      );
    }
  }
}
