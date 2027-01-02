import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/domain/interfaces/account_repository.dart';
import 'package:muon/domain/interfaces/circle_repository.dart';
import 'package:muon/domain/interfaces/clock.dart';
import 'package:muon/domain/interfaces/device_time_zone.dart';
import 'package:muon/domain/interfaces/google_identity.dart';
import 'package:muon/domain/interfaces/handoff_clock.dart';
import 'package:muon/domain/interfaces/handoff_ports.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/domain/interfaces/my_account_repository.dart';
import 'package:muon/domain/interfaces/my_circles_repository.dart';
import 'package:muon/domain/interfaces/photos.dart';
import 'package:muon/domain/interfaces/sign_in_gateway.dart';
import 'package:muon/domain/interfaces/sync_handoff.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';
import 'package:muon/domain/use_cases/change_circle.dart';
import 'package:muon/domain/use_cases/change_circle_photo.dart';
import 'package:muon/domain/use_cases/create_account.dart';
import 'package:muon/domain/use_cases/create_circle.dart';
import 'package:muon/domain/use_cases/create_starter_circles.dart';
import 'package:muon/domain/use_cases/delete_circle.dart';
import 'package:muon/domain/use_cases/edit_profile.dart';
import 'package:muon/domain/use_cases/read_onboarding_step.dart';
import 'package:muon/domain/use_cases/sync_circles.dart';
import 'package:muon/domain/use_cases/top_up_key_packages.dart';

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

final deviceTimeZoneProvider = Provider<DeviceTimeZone>(
  (ref) => _notWired(),
);

final accountRepositoryProvider = Provider<AccountRepository>(
  (ref) => _notWired(),
);

final myAccountRepositoryProvider = Provider<MyAccountRepository>(
  (ref) => _notWired(),
);

final circleRepositoryProvider = Provider<CircleRepository>(
  (ref) => _notWired(),
);

final myCirclesRepositoryProvider = Provider<MyCirclesRepository>(
  (ref) => _notWired(),
);

final photoSourceProvider = Provider<PhotoSource>((ref) => _notWired());

final photoEncoderProvider = Provider<PhotoEncoder>((ref) => _notWired());

final photoFilesProvider = Provider<PhotoFiles>((ref) => _notWired());

final topUpKeyPackagesProvider = Provider<TopUpKeyPackages>(
  (ref) => TopUpKeyPackages(
    accounts: ref.watch(accountRepositoryProvider),
    myAccount: ref.watch(myAccountRepositoryProvider),
    keys: ref.watch(keyServiceProvider),
  ),
);

final readOnboardingStepProvider = Provider<ReadOnboardingStep>(
  (ref) => ReadOnboardingStep(
    accounts: ref.watch(accountRepositoryProvider),
    myAccount: ref.watch(myAccountRepositoryProvider),
    myCircles: ref.watch(myCirclesRepositoryProvider),
  ),
);

final createStarterCirclesProvider = Provider<CreateStarterCircles>(
  (ref) => CreateStarterCircles(
    myAccount: ref.watch(myAccountRepositoryProvider),
    circles: ref.watch(circleRepositoryProvider),
    myCircles: ref.watch(myCirclesRepositoryProvider),
  ),
);

final syncCirclesProvider = Provider<SyncCircles>(
  (ref) => SyncCircles(
    accounts: ref.watch(accountRepositoryProvider),
    myAccount: ref.watch(myAccountRepositoryProvider),
    circles: ref.watch(circleRepositoryProvider),
    myCircles: ref.watch(myCirclesRepositoryProvider),
  ),
);

final changeCircleProvider = Provider<ChangeCircle>(
  (ref) => ChangeCircle(
    myCircles: ref.watch(myCirclesRepositoryProvider),
    sync: ref.watch(syncCirclesProvider),
  ),
);

final createCircleProvider = Provider<CreateCircle>(
  (ref) => CreateCircle(
    myCircles: ref.watch(myCirclesRepositoryProvider),
    changeCircle: ref.watch(changeCircleProvider),
  ),
);

final deleteCircleProvider = Provider<DeleteCircle>(
  (ref) => DeleteCircle(
    accounts: ref.watch(accountRepositoryProvider),
    myAccount: ref.watch(myAccountRepositoryProvider),
    circles: ref.watch(circleRepositoryProvider),
    myCircles: ref.watch(myCirclesRepositoryProvider),
    sync: ref.watch(syncCirclesProvider),
    files: ref.watch(photoFilesProvider),
  ),
);

final changeCirclePhotoProvider = Provider<ChangeCirclePhoto>(
  (ref) => ChangeCirclePhoto(
    accounts: ref.watch(accountRepositoryProvider),
    myAccount: ref.watch(myAccountRepositoryProvider),
    circles: ref.watch(circleRepositoryProvider),
    myCircles: ref.watch(myCirclesRepositoryProvider),
    sync: ref.watch(syncCirclesProvider),
    encoder: ref.watch(photoEncoderProvider),
    files: ref.watch(photoFilesProvider),
  ),
);

final editProfileProvider = Provider<EditProfile>(
  (ref) => EditProfile(
    accounts: ref.watch(accountRepositoryProvider),
    myAccount: ref.watch(myAccountRepositoryProvider),
  ),
);

final createAccountProvider = Provider<CreateAccount>(
  (ref) => CreateAccount(
    accounts: ref.watch(accountRepositoryProvider),
    myAccount: ref.watch(myAccountRepositoryProvider),
    keys: ref.watch(keyServiceProvider),
    topUpKeyPackages: ref.watch(topUpKeyPackagesProvider),
  ),
);
