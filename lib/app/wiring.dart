import 'package:flutter_riverpod/misc.dart';
import 'package:muon/app/app_settings.dart';
import 'package:muon/app/hosted_sign_in_gateway.dart';
import 'package:muon/data/crypto/key_database_path.dart';
import 'package:muon/data/crypto/key_service.dart';
import 'package:muon/data/local/app_database.dart';
import 'package:muon/data/local/app_database_path.dart';
import 'package:muon/data/local/open_app_database.dart';
import 'package:muon/data/remote/start_supabase.dart';
import 'package:muon/data/remote/supabase_account_repository.dart';
import 'package:muon/data/remote/supabase_circle_repository.dart';
import 'package:muon/data/remote/unconfigured_account_repository.dart';
import 'package:muon/data/remote/unconfigured_circle_repository.dart';
import 'package:muon/data/remote/unconfigured_sign_in_gateway.dart';
import 'package:muon/data/repositories/drift_my_account_repository.dart';
import 'package:muon/data/repositories/drift_my_circles_repository.dart';
import 'package:muon/di/providers.dart';
import 'package:muon/domain/interfaces/sync_handoff.dart';
import 'package:muon/platform/background/handoff_clock.dart';
import 'package:muon/platform/background/isolate_name_server.dart';
import 'package:muon/platform/background/port_sync_handoff.dart';
import 'package:muon/platform/clock/system_clock.dart';
import 'package:muon/platform/google_sign_in/native_google_identity.dart';
import 'package:muon/platform/media/app_photo_files.dart';
import 'package:muon/platform/media/compress_photo_encoder.dart';
import 'package:muon/platform/media/gallery_photo_source.dart';
import 'package:muon/platform/secure_storage/keystore_wrapped_database_key_store.dart';
import 'package:muon/platform/time_zone/channel_device_time_zone.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Kept so the encrypted connection stays open for the life of the isolate.
AppDatabase? wiredAppDatabase;

/// Closes the encrypted app database opened by [wiring].
Future<void> closeWiredAppDatabase() async {
  final database = wiredAppDatabase;
  wiredAppDatabase = null;
  if (database != null) {
    await database.close();
  }
}

/// The push hand-over on its own. It opens no database, so the push handler can
/// ask the running app first.
SyncHandoff createSyncHandoff() {
  return PortSyncHandoff(
    nameServer: IsolateHandoffNameServer(),
    clock: ProductionHandoffClock(),
  );
}

/// Supplies the real implementations. Used by the app and the background handler.
Future<List<Override>> wiring() async {
  await closeWiredAppDatabase();
  final keyStore = KeystoreWrappedDatabaseKeyStore();
  final appKeyStore = KeystoreWrappedDatabaseKeyStore(
    storageKey: KeystoreWrappedDatabaseKeyStore.appDatabaseStorageKey,
  );
  final AppDatabase database;
  try {
    database = await openEncryptedAppDatabase(
      path: await appDatabasePath(),
      keyStore: appKeyStore,
    );
    wiredAppDatabase = database;
  } catch (_) {
    await closeWiredAppDatabase();
    rethrow;
  }
  final clock = ProductionHandoffClock();
  final nameServer = IsolateHandoffNameServer();
  final keys = MlsKeyService(
    dbPath: await keyDatabasePath(),
    keyStore: keyStore,
  );
  final handoff = PortSyncHandoff(nameServer: nameServer, clock: clock);

  final myAccount = DriftMyAccountRepository(database);
  final myCircles = DriftMyCirclesRepository(database);

  final photos = [
    photoSourceProvider.overrideWithValue(const GalleryPhotoSource()),
    photoEncoderProvider.overrideWithValue(const CompressPhotoEncoder()),
    photoFilesProvider.overrideWithValue(const AppPhotoFiles()),
  ];

  final settings = AppSettings.fromEnvironment();
  final googleIdentity = NativeGoogleIdentity(
    serverClientId: settings.googleWebClientId,
  );

  if (settings.hasSupabase) {
    final gateway = HostedSignInGateway(
      settings: settings,
      googleIdentity: googleIdentity,
    );
    await gateway.start();
    Future<SupabaseClient> connect() {
      return startSupabase(
        url: settings.supabaseUrl,
        publishableKey: settings.supabaseAnonKey,
      );
    }

    final accounts = SupabaseAccountRepository(connect);
    final circles = SupabaseCircleRepository(connect, myAccount: myAccount);
    return [
      myAccountRepositoryProvider.overrideWithValue(myAccount),
      accountRepositoryProvider.overrideWithValue(accounts),
      circleRepositoryProvider.overrideWithValue(circles),
      myCirclesRepositoryProvider.overrideWithValue(myCircles),
      wrappedDatabaseKeyStoreProvider.overrideWithValue(keyStore),
      handoffClockProvider.overrideWithValue(clock),
      handoffNameServerProvider.overrideWithValue(nameServer),
      keyServiceProvider.overrideWithValue(keys),
      syncHandoffProvider.overrideWithValue(handoff),
      googleIdentityProvider.overrideWithValue(googleIdentity),
      signInGatewayProvider.overrideWithValue(gateway),
      clockProvider.overrideWithValue(const SystemClock()),
      deviceTimeZoneProvider.overrideWithValue(const ChannelDeviceTimeZone()),
      ...photos,
    ];
  }

  const unconfigured = UnconfiguredSignInGateway();
  return [
    myAccountRepositoryProvider.overrideWithValue(myAccount),
    accountRepositoryProvider.overrideWithValue(
      const UnconfiguredAccountRepository(),
    ),
    circleRepositoryProvider.overrideWithValue(
      const UnconfiguredCircleRepository(),
    ),
    myCirclesRepositoryProvider.overrideWithValue(myCircles),
    wrappedDatabaseKeyStoreProvider.overrideWithValue(keyStore),
    handoffClockProvider.overrideWithValue(clock),
    handoffNameServerProvider.overrideWithValue(nameServer),
    keyServiceProvider.overrideWithValue(keys),
    syncHandoffProvider.overrideWithValue(handoff),
    googleIdentityProvider.overrideWithValue(googleIdentity),
    signInGatewayProvider.overrideWithValue(unconfigured),
    clockProvider.overrideWithValue(const SystemClock()),
    deviceTimeZoneProvider.overrideWithValue(const ChannelDeviceTimeZone()),
    ...photos,
  ];
}
