import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muon/data/local/app_database.dart';
import 'package:muon/data/local/open_app_database.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  late Directory dir;
  late String dbPath;
  late MemoryWrappedDatabaseKeyStore keyStore;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('muon_m1_10_');
    dbPath = '${dir.path}${Platform.pathSeparator}app.db';
    keyStore = MemoryWrappedDatabaseKeyStore();
  });

  tearDown(() async {
    if (dir.existsSync()) {
      await dir.delete(recursive: true);
    }
  });

  Future<AppDatabase> openDb() {
    return openEncryptedAppDatabase(path: dbPath, keyStore: keyStore);
  }

  test('my_account write then read on the encrypted database', () async {
    final db = await openDb();
    addTearDown(db.close);

    final privateKey = Uint8List.fromList(List<int>.generate(32, (i) => i));
    final publicKey = Uint8List.fromList(List<int>.generate(32, (i) => i + 1));
    final circleKey = Uint8List.fromList(List<int>.generate(32, (i) => i + 2));
    final changedAt = DateTime.utc(2026, 12, 1, 8);
    final waitingUntil = DateTime.utc(2026, 12, 29, 8);
    final lastBackupAt = DateTime.utc(2026, 12, 20, 8);

    await db.into(db.myAccount).insert(
          MyAccountCompanion.insert(
            accountId: 'acc-1',
            deviceId: 'dev-1',
            username: 'ahmed',
            usernameChangedAt: Value(changedAt),
            displayName: 'Ahmed',
            phone: const Value('+201000000000'),
            openMessaging: false,
            timeZone: 'Africa/Cairo',
            theme: 'dark',
            assistantEnabled: true,
            identityPrivateKey: privateKey,
            identityPublicKey: publicKey,
            circleDataKey: circleKey,
            phoneState: 'active',
            waitingUntil: Value(waitingUntil),
            lastBackupAt: Value(lastBackupAt),
          ),
        );

    final row = await db.select(db.myAccount).getSingle();
    expect(row.accountId, 'acc-1');
    expect(row.deviceId, 'dev-1');
    expect(row.username, 'ahmed');
    expect(row.usernameChangedAt!.toUtc(), changedAt);
    expect(row.displayName, 'Ahmed');
    expect(row.phone, '+201000000000');
    expect(row.openMessaging, isFalse);
    expect(row.timeZone, 'Africa/Cairo');
    expect(row.theme, 'dark');
    expect(row.assistantEnabled, isTrue);
    expect(row.identityPrivateKey, privateKey);
    expect(row.identityPublicKey, publicKey);
    expect(row.circleDataKey, circleKey);
    expect(row.phoneState, 'active');
    expect(row.waitingUntil!.toUtc(), waitingUntil);
    expect(row.lastBackupAt!.toUtc(), lastBackupAt);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('circles write then read on the encrypted database', () async {
    final db = await openDb();
    addTearDown(db.close);

    await db.into(db.circles).insert(_circle());

    final row = await db.select(db.circles).getSingle();
    expect(row.id, 'circle-1');
    expect(row.name, 'Family');
    expect(row.colour, 'rose');
    expect(row.icon, 'home');
    expect(row.sortOrder, 0);
    expect(row.isMain, isTrue);
    expect(row.bio, 'Close family');
    expect(row.photoPath, 'photos/a');
    expect(row.photoLocalPath, '/local/a');
    expect(row.photoPublic, isFalse);
    expect(row.showPhone, isTrue);
    expect(row.showLastSeen, isFalse);
    expect(row.showTyping, isTrue);
    expect(row.showReadReceipts, isFalse);
    expect(row.showHoldUntil, isTrue);
    expect(row.allowVoice, isTrue);
    expect(row.allowImage, isTrue);
    expect(row.allowFile, isFalse);
    expect(row.autoDownloadImages, isFalse);
    expect(row.autoDownloadFiles, isFalse);
    expect(row.mode, 'quiet');
    expect(row.overrideMode, 'dnd');
    expect(row.overrideEndsAt!.toUtc(), DateTime.utc(2026, 12, 28, 18));
    expect(row.nextChangeAt!.toUtc(), DateTime.utc(2026, 12, 28, 18));
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('mode_schedules write then read on the encrypted database', () async {
    final db = await openDb();
    addTearDown(db.close);

    await db.into(db.circles).insert(_circle());
    await db.into(db.modeSchedules).insert(
          ModeSchedulesCompanion.insert(
            id: 'sched-1',
            circleId: 'circle-1',
            mode: 'dnd',
            days: 31,
            startsAt: '22:00',
            endsAt: '07:00',
            enabled: true,
          ),
        );

    final row = await db.select(db.modeSchedules).getSingle();
    expect(row.id, 'sched-1');
    expect(row.circleId, 'circle-1');
    expect(row.mode, 'dnd');
    expect(row.days, 31);
    expect(row.startsAt, '22:00');
    expect(row.endsAt, '07:00');
    expect(row.enabled, isTrue);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('catch_up_times write then read on the encrypted database', () async {
    final db = await openDb();
    addTearDown(db.close);

    await db.into(db.circles).insert(_circle());
    await db.into(db.catchUpTimes).insert(
          CatchUpTimesCompanion.insert(
            id: 'catch-1',
            circleId: 'circle-1',
            days: 62,
            releaseAt: '12:30',
          ),
        );

    final row = await db.select(db.catchUpTimes).getSingle();
    expect(row.id, 'catch-1');
    expect(row.circleId, 'circle-1');
    expect(row.days, 62);
    expect(row.releaseAt, '12:30');
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('profiles write then read on the encrypted database', () async {
    final db = await openDb();
    addTearDown(db.close);

    final fetchedAt = DateTime.utc(2026, 12, 28, 9);
    final lastSeenAt = DateTime.utc(2026, 12, 28, 8, 30);
    await db.into(db.profiles).insert(
          ProfilesCompanion.insert(
            profileKey: 'account:peer-1',
            username: const Value('sam'),
            displayName: const Value('Sam'),
            bio: const Value('Hello'),
            phone: const Value('+201111111111'),
            lastSeenAt: Value(lastSeenAt),
            photoPath: const Value('photos/sam'),
            photoLocalPath: const Value('/local/sam'),
            fetchedAt: fetchedAt,
          ),
        );

    final row = await db.select(db.profiles).getSingle();
    expect(row.profileKey, 'account:peer-1');
    expect(row.username, 'sam');
    expect(row.displayName, 'Sam');
    expect(row.bio, 'Hello');
    expect(row.phone, '+201111111111');
    expect(row.lastSeenAt!.toUtc(), lastSeenAt);
    expect(row.photoPath, 'photos/sam');
    expect(row.photoLocalPath, '/local/sam');
    expect(row.fetchedAt.toUtc(), fetchedAt);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('contacts write then read on the encrypted database', () async {
    final db = await openDb();
    addTearDown(db.close);

    final addedAt = DateTime.utc(2026, 12, 10, 7);
    await db.into(db.circles).insert(_circle());
    await db.into(db.contacts).insert(
          ContactsCompanion.insert(
            accountId: 'peer-1',
            circleId: 'circle-1',
            addedAt: addedAt,
          ),
        );

    final row = await db.select(db.contacts).getSingle();
    expect(row.accountId, 'peer-1');
    expect(row.circleId, 'circle-1');
    expect(row.addedAt.toUtc(), addedAt);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('peer_keys write then read on the encrypted database', () async {
    final db = await openDb();
    addTearDown(db.close);

    final key = Uint8List.fromList(List<int>.generate(32, (i) => 255 - i));
    final changedAt = DateTime.utc(2026, 12, 11, 7);
    final verifiedAt = DateTime.utc(2026, 12, 12, 7);
    await db.into(db.peerKeys).insert(
          PeerKeysCompanion.insert(
            accountId: 'peer-1',
            identityPublicKey: key,
            verifiedAt: Value(verifiedAt),
            changedAt: changedAt,
          ),
        );

    final row = await db.select(db.peerKeys).getSingle();
    expect(row.accountId, 'peer-1');
    expect(row.identityPublicKey, key);
    expect(row.verifiedAt!.toUtc(), verifiedAt);
    expect(row.changedAt.toUtc(), changedAt);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('requests write then read on the encrypted database', () async {
    final db = await openDb();
    addTearDown(db.close);

    final createdAt = DateTime.utc(2026, 12, 13, 7);
    await db.into(db.requests).insert(
          RequestsCompanion.insert(
            id: 'req-1',
            kind: 'group_invite',
            profileKey: 'account:peer-1',
            chatId: const Value('chat-1'),
            groupName: const Value('Weekend'),
            groupPhotoPath: const Value('photos/group'),
            status: 'pending',
            createdAt: createdAt,
          ),
        );

    final row = await db.select(db.requests).getSingle();
    expect(row.id, 'req-1');
    expect(row.kind, 'group_invite');
    expect(row.profileKey, 'account:peer-1');
    expect(row.chatId, 'chat-1');
    expect(row.groupName, 'Weekend');
    expect(row.groupPhotoPath, 'photos/group');
    expect(row.status, 'pending');
    expect(row.createdAt.toUtc(), createdAt);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('blocks write then read on the encrypted database', () async {
    final db = await openDb();
    addTearDown(db.close);

    final createdAt = DateTime.utc(2026, 12, 14, 7);
    await db.into(db.blocks).insert(
          BlocksCompanion.insert(
            id: 'block-1',
            shownName: 'Sam',
            fromChatName: const Value('Weekend'),
            username: const Value('sam'),
            createdAt: createdAt,
          ),
        );

    final row = await db.select(db.blocks).getSingle();
    expect(row.id, 'block-1');
    expect(row.shownName, 'Sam');
    expect(row.fromChatName, 'Weekend');
    expect(row.username, 'sam');
    expect(row.createdAt.toUtc(), createdAt);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('upgrades an empty M1-09 database and uses the new tables', () async {
    final key = Uint8List.fromList(List<int>.generate(32, (i) => i + 7));
    await keyStore.writeKey(key);
    _writeEmptyM109Database(dbPath, key);

    expect(File(dbPath).existsSync(), isTrue);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);

    final db = await openDb();
    addTearDown(db.close);

    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.data.values.single, 2);

    final tables = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name",
        )
        .get();
    expect(
      tables.map((row) => row.read<String>('name')).toSet(),
      containsAll(<String>[
        'my_account',
        'circles',
        'mode_schedules',
        'catch_up_times',
        'profiles',
        'contacts',
        'peer_keys',
        'requests',
        'blocks',
      ]),
    );

    await db.into(db.circles).insert(_circle());
    await db.into(db.contacts).insert(
          ContactsCompanion.insert(
            accountId: 'peer-1',
            circleId: 'circle-1',
            addedAt: DateTime.utc(2026, 12, 10, 7),
          ),
        );
    await db.into(db.profiles).insert(
          ProfilesCompanion.insert(
            profileKey: 'member:chat-1:tag-9',
            fetchedAt: DateTime.utc(2026, 12, 28, 9),
          ),
        );

    expect((await db.select(db.circles).getSingle()).name, 'Family');
    expect((await db.select(db.contacts).getSingle()).accountId, 'peer-1');
    expect(
      (await db.select(db.profiles).getSingle()).profileKey,
      'member:chat-1:tag-9',
    );
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });
}

CirclesCompanion _circle() {
  return CirclesCompanion.insert(
    id: 'circle-1',
    name: 'Family',
    colour: 'rose',
    icon: 'home',
    sortOrder: 0,
    isMain: true,
    bio: const Value('Close family'),
    photoPath: const Value('photos/a'),
    photoLocalPath: const Value('/local/a'),
    photoPublic: false,
    showPhone: true,
    showLastSeen: false,
    showTyping: true,
    showReadReceipts: false,
    showHoldUntil: true,
    allowVoice: true,
    allowImage: true,
    allowFile: false,
    mode: 'quiet',
    overrideMode: const Value('dnd'),
    overrideEndsAt: Value(DateTime.utc(2026, 12, 28, 18)),
    nextChangeAt: Value(DateTime.utc(2026, 12, 28, 18)),
  );
}

void _writeEmptyM109Database(String path, Uint8List key) {
  final db = sqlite3.open(path);
  try {
    if (!cipherLibraryAvailable(db)) {
      fail('sqlite3mc is required to write the M1-09 database');
    }
    final hex = key.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    db.execute("PRAGMA key = \"x'$hex'\";");
    db.select('SELECT count(*) FROM sqlite_master;');
    db.execute('PRAGMA user_version = 1;');
  } finally {
    db.close();
  }
}

class MemoryWrappedDatabaseKeyStore implements WrappedDatabaseKeyStore {
  Uint8List? _key;

  @override
  Future<Uint8List?> readKey() async =>
      _key == null ? null : Uint8List.fromList(_key!);

  @override
  Future<void> writeKey(Uint8List key) async {
    _key = Uint8List.fromList(key);
  }
}
