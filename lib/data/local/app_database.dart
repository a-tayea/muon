import 'package:drift/drift.dart';

part 'app_database.g.dart';

/// Encrypted Drift database for chats and local state.
///
/// Tables arrive in later tasks. This class exists so start-up can open the
/// file encrypted and refuse to continue without that protection.
@DriftDatabase()
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  @override
  int get schemaVersion => 1;
}
