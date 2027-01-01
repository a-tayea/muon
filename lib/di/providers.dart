import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/domain/interfaces/clock.dart';
import 'package:muon/domain/interfaces/google_identity.dart';
import 'package:muon/domain/interfaces/handoff_clock.dart';
import 'package:muon/domain/interfaces/handoff_ports.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/domain/interfaces/sign_in_gateway.dart';
import 'package:muon/domain/interfaces/sync_handoff.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';

Never _notWired() => throw StateError('not wired');

/// Real implementations are supplied by `app/wiring.dart`.
final keyServiceProvider = Provider<KeyService>((ref) => _notWired());

final syncHandoffProvider = Provider<SyncHandoff>((ref) => _notWired());

final wrappedDatabaseKeyStoreProvider = Provider<WrappedDatabaseKeyStore>(
  (ref) => _notWired(),
);

final handoffClockProvider = Provider<HandoffClock>((ref) => _notWired());

final handoffNameServerProvider = Provider<HandoffNameServer>(
  (ref) => _notWired(),
);

final googleIdentityProvider = Provider<GoogleIdentity>((ref) => _notWired());

final signInGatewayProvider = Provider<SignInGateway>((ref) => _notWired());

final clockProvider = Provider<Clock>((ref) => _notWired());
