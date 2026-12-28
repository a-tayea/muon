import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/failures.dart';

void main() {
  test('the domain failure set matches architecture section 7', () {
    final retryAt = DateTime.utc(2026, 1, 2, 3, 4);
    expect(const Offline(), isA<Failure>());
    expect(const NotAllowed(), isA<Failure>());
    expect(RateLimited(retryAt).retryAt, retryAt);
    expect(const StaleKeys(), isA<Failure>());
    expect(const MembershipPending(), isA<Failure>());
    expect(const ChatPaused(), isA<Failure>());
    expect(const CouldNotSend(), isA<Failure>());
    expect(const StorageFull(), isA<Failure>());
    expect(const Unknown(), isA<Failure>());
  });
}
