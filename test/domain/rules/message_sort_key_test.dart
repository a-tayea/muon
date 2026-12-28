import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/rules/message_sort_key.dart';

void main() {
  test('incoming messages sort by arrival time', () {
    final sentAt = DateTime.utc(2026, 12, 28, 10);
    final receivedAt = DateTime.utc(2026, 12, 28, 18);
    expect(
      messageSortKey(isMine: false, sentAt: sentAt, receivedAt: receivedAt),
      receivedAt.microsecondsSinceEpoch,
    );
  });

  test('own messages sort by the time they were sent', () {
    final sentAt = DateTime.utc(2026, 12, 28, 10);
    expect(
      messageSortKey(isMine: true, sentAt: sentAt),
      sentAt.microsecondsSinceEpoch,
    );
  });

  test('sort keys keep microseconds inside the same second', () {
    final earlier = DateTime.utc(2026, 12, 28, 12, 0, 0, 100);
    final later = DateTime.utc(2026, 12, 28, 12, 0, 0, 800);
    expect(
      messageSortKey(isMine: false, receivedAt: earlier),
      lessThan(messageSortKey(isMine: false, receivedAt: later)),
    );
  });
}
