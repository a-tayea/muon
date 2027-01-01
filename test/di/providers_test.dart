import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/di/providers.dart';

void main() {
  test('interface providers throw not wired until overridden', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    for (final read in <void Function()>[
      () => container.read(keyServiceProvider),
      () => container.read(syncHandoffProvider),
      () => container.read(wrappedDatabaseKeyStoreProvider),
      () => container.read(handoffClockProvider),
      () => container.read(handoffNameServerProvider),
      () => container.read(googleIdentityProvider),
      () => container.read(signInGatewayProvider),
      () => container.read(clockProvider),
      () => container.read(accountRepositoryProvider),
      () => container.read(circleRepositoryProvider),
      () => container.read(myAccountRepositoryProvider),
      () => container.read(myCirclesRepositoryProvider),
      () => container.read(deviceTimeZoneProvider),
    ]) {
      expect(
        read,
        throwsA(
          predicate<Object>(
            (error) => error.toString().contains('not wired'),
          ),
        ),
      );
    }
  });
}
