import 'package:drift/drift.dart';

import 'package:muon/data/local/tables.dart';

part 'app_database.g.dart';

/// Encrypted Drift database for chats and local state.
@DriftDatabase(
  tables: [
    MyAccount,
    Circles,
    ModeSchedules,
    CatchUpTimes,
    Profiles,
    Contacts,
    PeerKeys,
    Requests,
    Blocks,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// Version 1 is the empty M1-09 database. Version 2 adds these tables.
  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          await _createAccountCircleIndexes();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await m.createTable(myAccount);
            await m.createTable(circles);
            await m.createTable(modeSchedules);
            await m.createTable(catchUpTimes);
            await m.createTable(profiles);
            await m.createTable(contacts);
            await m.createTable(peerKeys);
            await m.createTable(requests);
            await m.createTable(blocks);
            await _createAccountCircleIndexes();
          }
        },
        beforeOpen: (OpeningDetails details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  Future<void> _createAccountCircleIndexes() async {
    await customStatement(
      'CREATE UNIQUE INDEX IF NOT EXISTS my_account_one_row '
      'ON my_account ((1))',
    );
    await customStatement(
      'CREATE UNIQUE INDEX IF NOT EXISTS circles_one_main '
      'ON circles (is_main) WHERE is_main = 1',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS mode_schedules_circle_id '
      'ON mode_schedules (circle_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS catch_up_times_circle_id '
      'ON catch_up_times (circle_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS contacts_circle_id '
      'ON contacts (circle_id)',
    );
  }
}
