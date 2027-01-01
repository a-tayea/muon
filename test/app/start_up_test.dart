import 'package:flutter_test/flutter_test.dart';

import 'package:muon/app/start_up.dart';
import 'package:muon/platform/background/port_sync_handoff.dart';

import '../helpers/fake_handoff.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('start-up tops up the key packages', () async {
    var topUps = 0;

    await startUp(
      handoff: PortSyncHandoff(
        nameServer: FakeNameServer(),
        clock: FakeHandoffClock(),
      ),
      topUpKeyPackages: () async => topUps++,
    );

    expect(topUps, 1);
  });

  test('a failing top-up does not stop start-up', () async {
    await expectLater(
      startUp(
        handoff: PortSyncHandoff(
          nameServer: FakeNameServer(),
          clock: FakeHandoffClock(),
        ),
        topUpKeyPackages: () async => throw StateError('offline'),
      ),
      completes,
    );
  });
}
