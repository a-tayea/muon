import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' hide isNull;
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
    dir = await Directory.systemTemp.createTemp('muon_m1_11_');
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

  Future<AppDatabase> openWithCircleAndChat() async {
    final db = await openDb();
    await db.into(db.circles).insert(_circle());
    await db.into(db.chats).insert(_chat());
    return db;
  }

  test('fresh install uses schema version 4', () async {
    final db = await openDb();
    addTearDown(db.close);

    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.data.values.single, 4);

    final tables = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name",
        )
        .get();
    expect(
      tables.map((row) => row.read<String>('name')).toSet(),
      containsAll(<String>[
        'chats',
        'chat_members',
        'messages',
        'media_files',
        'outbox',
        'chat_keys',
        'used_invites',
        'pending_invite_keys',
        'sync_state',
        'pending_confirms',
        'message_search',
      ]),
    );

    final indexes = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'index' ORDER BY name",
        )
        .get();
    expect(
      indexes.map((row) => row.read<String>('name')).toSet(),
      containsAll(<String>[
        'chats_circle_id_last_activity_at',
        'messages_chat_id_sort_key',
        'chat_keys_one_current',
        'sync_state_one_row',
      ]),
    );
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('chats write then read on the encrypted database', () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    final row = await db.select(db.chats).getSingle();
    expect(row.id, 'chat-1');
    expect(row.kind, 'direct');
    expect(row.peerProfileKey, 'account:peer-1');
    expect(row.circleId, 'circle-1');
    expect(row.place, 'circle');
    expect(row.title, isNull);
    expect(row.photoPath, isNull);
    expect(row.allowVoice, isTrue);
    expect(row.allowImage, isTrue);
    expect(row.allowFile, isFalse);
    expect(row.myTag, 'tag-me');
    expect(row.myRole, 'member');
    expect(row.hideMyUsername, isFalse);
    expect(row.isVisible, isTrue);
    expect(row.state, 'active');
    expect(row.sendBlocked, isNull);
    expect(row.lastMessageId, 'msg-1');
    expect(row.lastActivityAt!.toUtc(), DateTime.utc(2026, 12, 28, 11));
    expect(row.unreadCount, 2);
    expect(row.draft, 'See you soon');
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('chat_members write then read on the encrypted database', () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    final joinedAt = DateTime.utc(2026, 12, 20, 8);
    final leftAt = DateTime.utc(2026, 12, 27, 8);
    await db.into(db.chatMembers).insert(
          ChatMembersCompanion.insert(
            chatId: 'chat-1',
            memberTag: 'tag-peer',
            profileKey: 'account:peer-1',
            role: 'member',
            joinedAt: joinedAt,
            leftAt: Value(leftAt),
          ),
        );

    final row = await db.select(db.chatMembers).getSingle();
    expect(row.chatId, 'chat-1');
    expect(row.memberTag, 'tag-peer');
    expect(row.profileKey, 'account:peer-1');
    expect(row.role, 'member');
    expect(row.joinedAt.toUtc(), joinedAt);
    expect(row.leftAt!.toUtc(), leftAt);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('media_files write then read on the encrypted database', () async {
    final db = await openDb();
    addTearDown(db.close);

    final fileKey = Uint8List.fromList(List<int>.generate(32, (i) => i + 3));
    final fileHash = Uint8List.fromList(List<int>.generate(32, (i) => i + 4));
    final expiresAt = DateTime.utc(2027, 1, 27, 8);
    await db.into(db.mediaFiles).insert(
          MediaFilesCompanion.insert(
            mediaId: 'media-1',
            fileKey: fileKey,
            fileHash: fileHash,
            mimeType: 'image/jpeg',
            fileName: const Value('photo.jpg'),
            sizeBytes: 2048,
            durationMs: const Value(1500),
            width: const Value(800),
            height: const Value(600),
            localPath: const Value('/private/media-1'),
            state: 'ready',
            expiresAt: expiresAt,
          ),
        );

    final row = await db.select(db.mediaFiles).getSingle();
    expect(row.mediaId, 'media-1');
    expect(row.fileKey, fileKey);
    expect(row.fileHash, fileHash);
    expect(row.mimeType, 'image/jpeg');
    expect(row.fileName, 'photo.jpg');
    expect(row.sizeBytes, 2048);
    expect(row.durationMs, 1500);
    expect(row.width, 800);
    expect(row.height, 600);
    expect(row.localPath, '/private/media-1');
    expect(row.state, 'ready');
    expect(row.expiresAt.toUtc(), expiresAt);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('messages write then read on the encrypted database', () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    await db.into(db.mediaFiles).insert(_media());
    final sentAt = DateTime.utc(2026, 12, 28, 10);
    final receivedAt = DateTime.utc(2026, 12, 28, 12);
    await db.into(db.messages).insert(
          MessagesCompanion.insert(
            id: 'msg-1',
            chatId: 'chat-1',
            senderTag: 'tag-peer',
            isMine: false,
            serverSeq: const Value(42),
            label: 'image',
            body: const Value('Look at this'),
            mediaId: const Value('media-1'),
            sentAt: Value(sentAt),
            receivedAt: Value(receivedAt),
            sortKey: receivedAt.microsecondsSinceEpoch,
            state: 'received',
            failReason: const Value('could_not_send'),
          ),
        );

    final row = await db.select(db.messages).getSingle();
    expect(row.id, 'msg-1');
    expect(row.chatId, 'chat-1');
    expect(row.senderTag, 'tag-peer');
    expect(row.isMine, isFalse);
    expect(row.serverSeq, 42);
    expect(row.label, 'image');
    expect(row.body, 'Look at this');
    expect(row.mediaId, 'media-1');
    expect(row.sentAt!.toUtc(), sentAt);
    expect(row.receivedAt!.toUtc(), receivedAt);
    expect(row.sortKey, receivedAt.microsecondsSinceEpoch);
    expect(row.state, 'received');
    expect(row.failReason, 'could_not_send');
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('outbox write then read on the encrypted database', () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    await db.insertMessage(
      MessagesCompanion.insert(
        id: 'msg-out',
        chatId: 'chat-1',
        senderTag: 'tag-me',
        isMine: true,
        label: 'text',
        body: const Value('On my way'),
        sentAt: Value(DateTime.utc(2026, 12, 28, 10)),
        sortKey: 0,
        state: 'queued',
      ),
    );
    final nextAttemptAt = DateTime.utc(2026, 12, 28, 10, 1);
    await db.into(db.outbox).insert(
          OutboxCompanion.insert(
            messageId: 'msg-out',
            attempts: 2,
            nextAttemptAt: Value(nextAttemptAt),
            uploadDone: false,
            lastError: const Value('offline'),
          ),
        );

    final row = await db.select(db.outbox).getSingle();
    expect(row.messageId, 'msg-out');
    expect(row.attempts, 2);
    expect(row.nextAttemptAt!.toUtc(), nextAttemptAt);
    expect(row.uploadDone, isFalse);
    expect(row.lastError, 'offline');
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('chat_keys write then read on the encrypted database', () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    final groupId = Uint8List.fromList(List<int>.generate(16, (i) => i + 8));
    final signer = Uint8List.fromList(List<int>.generate(32, (i) => i + 9));
    await db.into(db.chatKeys).insert(
          ChatKeysCompanion.insert(
            chatId: 'chat-1',
            generation: 2,
            cryptoGroupId: groupId,
            epoch: 7,
            isCurrent: true,
            mySigner: signer,
            hasOldKeys: true,
            needsRejoin: false,
          ),
        );

    final row = await db.select(db.chatKeys).getSingle();
    expect(row.chatId, 'chat-1');
    expect(row.generation, 2);
    expect(row.cryptoGroupId, groupId);
    expect(row.epoch, 7);
    expect(row.isCurrent, isTrue);
    expect(row.mySigner, signer);
    expect(row.hasOldKeys, isTrue);
    expect(row.needsRejoin, isFalse);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('used_invites write then read on the encrypted database', () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    final publicKey = Uint8List.fromList(List<int>.generate(32, (i) => i + 11));
    await db.into(db.usedInvites).insert(
          UsedInvitesCompanion.insert(
            oneTimePublicKey: publicKey,
            chatId: 'chat-1',
          ),
        );

    final row = await db.select(db.usedInvites).getSingle();
    expect(row.oneTimePublicKey, publicKey);
    expect(row.chatId, 'chat-1');
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('pending_invite_keys write then read on the encrypted database',
      () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    final signedInvite = Uint8List.fromList([1, 2, 3, 4]);
    final privateKey = Uint8List.fromList(List<int>.generate(32, (i) => i + 12));
    final expiresAt = DateTime.utc(2027, 1, 4, 8);
    await db.into(db.pendingInviteKeys).insert(
          PendingInviteKeysCompanion.insert(
            inviteId: 'invite-1',
            chatId: 'chat-1',
            signedInvite: signedInvite,
            oneTimePrivateKey: privateKey,
            expiresAt: expiresAt,
          ),
        );

    final row = await db.select(db.pendingInviteKeys).getSingle();
    expect(row.inviteId, 'invite-1');
    expect(row.chatId, 'chat-1');
    expect(row.signedInvite, signedInvite);
    expect(row.oneTimePrivateKey, privateKey);
    expect(row.expiresAt.toUtc(), expiresAt);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('sync_state write then read on the encrypted database', () async {
    final db = await openDb();
    addTearDown(db.close);

    final lastFullSyncAt = DateTime.utc(2026, 12, 28, 9);
    final lastPushAt = DateTime.utc(2026, 12, 28, 9, 5);
    await db.into(db.syncState).insert(
          SyncStateCompanion.insert(
            lastEventSeq: 99,
            lastFullSyncAt: Value(lastFullSyncAt),
            lastPushAt: Value(lastPushAt),
            clockOffsetMs: -120,
          ),
        );

    final row = await db.select(db.syncState).getSingle();
    expect(row.lastEventSeq, 99);
    expect(row.lastFullSyncAt!.toUtc(), lastFullSyncAt);
    expect(row.lastPushAt!.toUtc(), lastPushAt);
    expect(row.clockOffsetMs, -120);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('pending_confirms write then read on the encrypted database', () async {
    final db = await openDb();
    addTearDown(db.close);

    final createdAt = DateTime.utc(2026, 12, 28, 12, 1);
    await db.into(db.pendingConfirms).insert(
          PendingConfirmsCompanion.insert(
            serverSeq: 42,
            result: 'saved',
            createdAt: createdAt,
          ),
        );

    final row = await db.select(db.pendingConfirms).getSingle();
    expect(row.serverSeq, 42);
    expect(row.result, 'saved');
    expect(row.createdAt.toUtc(), createdAt);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('pending_invite_keys can be stored before the group chat exists',
      () async {
    final db = await openDb();
    addTearDown(db.close);

    await db.into(db.pendingInviteKeys).insert(
          PendingInviteKeysCompanion.insert(
            inviteId: 'invite-early',
            chatId: 'group-not-joined',
            signedInvite: Uint8List.fromList([9, 8, 7]),
            oneTimePrivateKey: Uint8List.fromList(List<int>.filled(32, 1)),
            expiresAt: DateTime.utc(2027, 1, 4, 8),
          ),
        );

    expect(
      (await db.select(db.pendingInviteKeys).getSingle()).chatId,
      'group-not-joined',
    );
  });

  test('pending_confirms refuses a missing server_seq', () async {
    final db = await openDb();
    addTearDown(db.close);

    await expectLater(
      db.customStatement(
        "INSERT INTO pending_confirms (result, created_at) "
        "VALUES ('saved', 0)",
      ),
      throwsA(anything),
    );
    expect(await db.select(db.pendingConfirms).get(), isEmpty);
  });

  test('released messages sort by arrival and keep the original sent time',
      () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    final ownSentAt = DateTime.utc(2026, 12, 28, 10);
    final earlierSentAt = DateTime.utc(2026, 12, 28, 9);
    final earlierReceivedAt = DateTime.utc(2026, 12, 28, 11);
    final releasedSentAt = DateTime.utc(2026, 12, 28, 9, 30);
    final releasedReceivedAt = DateTime.utc(2026, 12, 28, 12);

    await db.insertMessage(
      MessagesCompanion.insert(
        id: 'msg-own',
        chatId: 'chat-1',
        senderTag: 'tag-me',
        isMine: true,
        label: 'text',
        body: const Value('On my way'),
        sentAt: Value(ownSentAt),
        sortKey: 0,
        state: 'sent',
      ),
    );
    await db.insertMessage(
      MessagesCompanion.insert(
        id: 'msg-arrived',
        chatId: 'chat-1',
        senderTag: 'tag-peer',
        isMine: false,
        label: 'text',
        body: const Value('Arrived on time'),
        sentAt: Value(earlierSentAt),
        receivedAt: Value(earlierReceivedAt),
        sortKey: 0,
        state: 'received',
      ),
    );
    await db.insertMessage(
      MessagesCompanion.insert(
        id: 'msg-released',
        chatId: 'chat-1',
        senderTag: 'tag-peer',
        isMine: false,
        label: 'text',
        body: const Value('Released later'),
        sentAt: Value(releasedSentAt),
        receivedAt: Value(releasedReceivedAt),
        sortKey: 0,
        state: 'received',
      ),
    );

    final ordered = await db.messagesForChat('chat-1');
    expect(ordered.map((row) => row.id).toList(), [
      'msg-own',
      'msg-arrived',
      'msg-released',
    ]);
    expect(ordered.last.sentAt!.toUtc(), releasedSentAt);
    expect(ordered.last.receivedAt!.toUtc(), releasedReceivedAt);
    expect(ordered.last.sortKey, releasedReceivedAt.microsecondsSinceEpoch);
    expect(ordered.first.sortKey, ownSentAt.microsecondsSinceEpoch);
  });

  test('same-second arrivals keep release order instead of message id order',
      () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    final ownSentAt = DateTime.utc(2026, 12, 28, 12, 0, 0, 100);
    final releasedSentAt = DateTime.utc(2026, 12, 28, 9, 30);
    final releasedReceivedAt = DateTime.utc(2026, 12, 28, 12, 0, 0, 800);

    await db.insertMessage(
      MessagesCompanion.insert(
        id: 'zzzz-own',
        chatId: 'chat-1',
        senderTag: 'tag-me',
        isMine: true,
        label: 'text',
        body: const Value('Just sent'),
        sentAt: Value(ownSentAt),
        sortKey: 0,
        state: 'sent',
      ),
    );
    await db.insertMessage(
      MessagesCompanion.insert(
        id: 'aaaa-released',
        chatId: 'chat-1',
        senderTag: 'tag-peer',
        isMine: false,
        label: 'text',
        body: const Value('Released in the same second'),
        sentAt: Value(releasedSentAt),
        receivedAt: Value(releasedReceivedAt),
        sortKey: 0,
        state: 'received',
      ),
    );

    final ordered = await db.messagesForChat('chat-1');
    expect(ordered.map((row) => row.id).toList(), [
      'zzzz-own',
      'aaaa-released',
    ]);
    expect(ordered.last.sentAt!.toUtc(), DateTime.utc(2026, 12, 28, 9, 30));
  });

  test('equal arrival times keep insert order instead of message id order',
      () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    final receivedAt = DateTime.utc(2026, 12, 28, 12, 0, 0, 500);
    await db.insertMessage(
      MessagesCompanion.insert(
        id: 'zzzz-first',
        chatId: 'chat-1',
        senderTag: 'tag-peer',
        isMine: false,
        label: 'text',
        body: const Value('First release'),
        sentAt: Value(DateTime.utc(2026, 12, 28, 9)),
        receivedAt: Value(receivedAt),
        sortKey: 0,
        state: 'received',
      ),
    );
    await db.insertMessage(
      MessagesCompanion.insert(
        id: 'aaaa-second',
        chatId: 'chat-1',
        senderTag: 'tag-peer',
        isMine: false,
        label: 'text',
        body: const Value('Second release'),
        sentAt: Value(DateTime.utc(2026, 12, 28, 9, 1)),
        receivedAt: Value(receivedAt),
        sortKey: 0,
        state: 'received',
      ),
    );

    final ordered = await db.messagesForChat('chat-1');
    expect(ordered.map((row) => row.id).toList(), [
      'zzzz-first',
      'aaaa-second',
    ]);
    expect(ordered.first.sortKey, receivedAt.microsecondsSinceEpoch);
    expect(ordered.last.sortKey, receivedAt.microsecondsSinceEpoch + 1);
  });

  test('arrival order survives the phone clock moving back', () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    Future<void> arrive(String id, DateTime receivedAt) {
      return db.insertMessage(
        MessagesCompanion.insert(
          id: id,
          chatId: 'chat-1',
          senderTag: 'tag-peer',
          isMine: false,
          label: 'text',
          body: Value(id),
          sentAt: Value(DateTime.utc(2026, 12, 28, 9)),
          receivedAt: Value(receivedAt),
          sortKey: 0,
          state: 'received',
        ),
      );
    }

    // The clock was an hour fast for the first message, then corrected.
    await arrive('zzzz-first', DateTime.utc(2026, 12, 28, 13));
    await arrive('mmmm-second', DateTime.utc(2026, 12, 28, 12, 5));
    await db.insertMessage(
      MessagesCompanion.insert(
        id: 'aaaa-reply',
        chatId: 'chat-1',
        senderTag: 'tag-me',
        isMine: true,
        label: 'text',
        body: const Value('Reply'),
        sentAt: Value(DateTime.utc(2026, 12, 28, 12, 6)),
        sortKey: 0,
        state: 'queued',
      ),
    );

    final ordered = await db.messagesForChat('chat-1');
    expect(ordered.map((row) => row.id).toList(), [
      'zzzz-first',
      'mmmm-second',
      'aaaa-reply',
    ]);
  });

  test('a raw insert cannot jump far past the last message', () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    await expectLater(
      db.into(db.messages).insert(
            MessagesCompanion.insert(
              id: 'msg-raw',
              chatId: 'chat-1',
              senderTag: 'tag-peer',
              isMine: false,
              label: 'text',
              receivedAt: Value(DateTime.utc(2026, 12, 28, 12)),
              sortKey: DateTime.utc(2026, 12, 29).microsecondsSinceEpoch,
              state: 'received',
            ),
          ),
      throwsA(anything),
    );
  });

  test('a v3 database gets the new order check', () async {
    final v3 = await openWithCircleAndChat();
    await v3.customStatement('DROP TRIGGER messages_sort_bi');
    await v3.customStatement(
      'CREATE TRIGGER messages_sort_bi BEFORE INSERT ON messages '
      'WHEN new.sort_key >= (new.received_at + 2) * 1000000 BEGIN '
      "SELECT RAISE(ABORT, 'old rule'); END",
    );
    await v3.customStatement('PRAGMA user_version = 3');
    await v3.close();

    final db = await openDb();
    addTearDown(db.close);
    for (final (id, hour) in [('first', 13), ('second', 12)]) {
      await db.insertMessage(
        MessagesCompanion.insert(
          id: id,
          chatId: 'chat-1',
          senderTag: 'tag-peer',
          isMine: false,
          label: 'text',
          receivedAt: Value(DateTime.utc(2026, 12, 28, hour)),
          sortKey: 0,
          state: 'received',
        ),
      );
    }
    final ordered = await db.messagesForChat('chat-1');
    expect(ordered.map((row) => row.id).toList(), ['first', 'second']);
  });

  test('search returns more matches than SQLite allows variables', () async {
    const count = 33000;
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    final base = DateTime.utc(2026, 12, 28).millisecondsSinceEpoch ~/ 1000;
    await db.customStatement(
      'WITH RECURSIVE n(i) AS (SELECT 1 UNION ALL SELECT i + 1 FROM n '
      'WHERE i < $count) '
      'INSERT INTO messages (id, chat_id, sender_tag, is_mine, label, body, '
      'received_at, sort_key, state) '
      "SELECT 'm' || i, 'chat-1', 'tag-peer', 0, 'text', 'hello', "
      "$base + i, ($base + i) * 1000000, 'received' FROM n",
    );

    final hits = await db.searchMessages('hello');
    expect(hits, hasLength(count));
    expect(hits.first.id, 'm1');
    expect(hits.last.id, 'm$count');
  });

  test('a queued own message sorts by the local send time', () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    final localSentAt = DateTime.utc(2026, 12, 28, 10, 15);
    await db.insertMessage(
      MessagesCompanion.insert(
        id: 'msg-queued',
        chatId: 'chat-1',
        senderTag: 'tag-me',
        isMine: true,
        label: 'text',
        body: const Value('Still sending'),
        sentAt: Value(localSentAt),
        sortKey: 0,
        state: 'queued',
      ),
    );

    final row = await db.select(db.messages).getSingle();
    expect(row.sentAt!.toUtc(), localSentAt);
    expect(row.sortKey, localSentAt.microsecondsSinceEpoch);
    expect(row.state, 'queued');
  });

  test('a raw message insert cannot store a sort key that breaks the rule',
      () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    await expectLater(
      db.into(db.messages).insert(
            MessagesCompanion.insert(
              id: 'msg-raw',
              chatId: 'chat-1',
              senderTag: 'tag-peer',
              isMine: false,
              label: 'text',
              body: const Value('Raw insert'),
              sentAt: Value(DateTime.utc(2026, 12, 28, 9)),
              receivedAt: Value(DateTime.utc(2026, 12, 28, 12)),
              sortKey: 0,
              state: 'received',
            ),
          ),
      throwsA(anything),
    );
    expect(await db.select(db.messages).get(), isEmpty);
  });

  test('search finds a word inside the encrypted database', () async {
    const secretWord = 'zephyrquill';
    final db = await openWithCircleAndChat();

    await db.insertMessage(
      MessagesCompanion.insert(
        id: 'msg-search',
        chatId: 'chat-1',
        senderTag: 'tag-peer',
        isMine: false,
        label: 'text',
        body: const Value('Meet me by the zephyrquill tree'),
        sentAt: Value(DateTime.utc(2026, 12, 28, 10)),
        receivedAt: Value(DateTime.utc(2026, 12, 28, 10, 1)),
        sortKey: 0,
        state: 'received',
      ),
    );
    await db.insertMessage(
      MessagesCompanion.insert(
        id: 'msg-other',
        chatId: 'chat-1',
        senderTag: 'tag-peer',
        isMine: false,
        label: 'text',
        body: const Value('Nothing to see here'),
        sentAt: Value(DateTime.utc(2026, 12, 28, 10, 2)),
        receivedAt: Value(DateTime.utc(2026, 12, 28, 10, 3)),
        sortKey: 0,
        state: 'received',
      ),
    );

    final hits = await db.searchMessages(secretWord);
    expect(hits, hasLength(1));
    expect(hits.single.id, 'msg-search');
    expect(hits.single.body, contains(secretWord));
    expect(await db.searchMessages('missingword'), isEmpty);

    await db.close();

    expect(File(dbPath).existsSync(), isTrue);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
    for (final entity in dir.listSync(recursive: true)) {
      if (entity is! File) {
        continue;
      }
      final bytes = await entity.readAsBytes();
      final asText = utf8.decode(bytes, allowMalformed: true);
      expect(
        asText.contains(secretWord),
        isFalse,
        reason: '${entity.path} contains $secretWord in plaintext',
      );
      expect(
        _containsBytes(bytes, utf8.encode(secretWord)),
        isFalse,
        reason: '${entity.path} contains $secretWord bytes',
      );
    }
  });

  test('upgrades a v2 database and keeps existing rows', () async {
    final key = Uint8List.fromList(List<int>.generate(32, (i) => i + 7));
    await keyStore.writeKey(key);
    _writeV2Database(dbPath, key);

    expect(File(dbPath).existsSync(), isTrue);
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);

    final db = await openDb();
    addTearDown(db.close);

    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.data.values.single, 4);

    expect((await db.select(db.circles).getSingle()).name, 'Family');
    expect((await db.select(db.contacts).getSingle()).accountId, 'peer-1');

    await db.into(db.chats).insert(_chat());
    await db.insertMessage(
      MessagesCompanion.insert(
        id: 'msg-migrated',
        chatId: 'chat-1',
        senderTag: 'tag-peer',
        isMine: false,
        label: 'text',
        body: const Value('After upgrade'),
        sentAt: Value(DateTime.utc(2026, 12, 28, 10)),
        receivedAt: Value(DateTime.utc(2026, 12, 28, 10, 1)),
        sortKey: 0,
        state: 'received',
      ),
    );
    expect((await db.select(db.chats).getSingle()).id, 'chat-1');
    expect((await db.searchMessages('upgrade')).single.id, 'msg-migrated');
    expect(hasPlainSqliteHeader(File(dbPath)), isFalse);
  });

  test('refuses a second current chat key and a second sync_state row',
      () async {
    final db = await openWithCircleAndChat();
    addTearDown(db.close);

    final groupId = Uint8List.fromList(List<int>.generate(16, (i) => i));
    final signer = Uint8List.fromList(List<int>.generate(32, (i) => i));
    await db.into(db.chatKeys).insert(
          ChatKeysCompanion.insert(
            chatId: 'chat-1',
            generation: 1,
            cryptoGroupId: groupId,
            epoch: 1,
            isCurrent: true,
            mySigner: signer,
            hasOldKeys: false,
            needsRejoin: false,
          ),
        );
    await expectLater(
      db.into(db.chatKeys).insert(
            ChatKeysCompanion.insert(
              chatId: 'chat-1',
              generation: 2,
              cryptoGroupId: groupId,
              epoch: 1,
              isCurrent: true,
              mySigner: signer,
              hasOldKeys: true,
              needsRejoin: false,
            ),
          ),
      throwsA(anything),
    );

    await db.into(db.syncState).insert(
          SyncStateCompanion.insert(lastEventSeq: 1, clockOffsetMs: 0),
        );
    await expectLater(
      db.into(db.syncState).insert(
            SyncStateCompanion.insert(lastEventSeq: 2, clockOffsetMs: 0),
          ),
      throwsA(anything),
    );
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
  );
}

ChatsCompanion _chat() {
  return ChatsCompanion.insert(
    id: 'chat-1',
    kind: 'direct',
    peerProfileKey: const Value('account:peer-1'),
    circleId: const Value('circle-1'),
    place: 'circle',
    allowVoice: true,
    allowImage: true,
    allowFile: false,
    myTag: const Value('tag-me'),
    myRole: const Value('member'),
    hideMyUsername: false,
    isVisible: true,
    state: 'active',
    lastMessageId: const Value('msg-1'),
    lastActivityAt: Value(DateTime.utc(2026, 12, 28, 11)),
    unreadCount: 2,
    draft: const Value('See you soon'),
  );
}

MediaFilesCompanion _media() {
  return MediaFilesCompanion.insert(
    mediaId: 'media-1',
    fileKey: Uint8List.fromList(List<int>.generate(32, (i) => i + 3)),
    fileHash: Uint8List.fromList(List<int>.generate(32, (i) => i + 4)),
    mimeType: 'image/jpeg',
    sizeBytes: 2048,
    state: 'ready',
    expiresAt: DateTime.utc(2027, 1, 27, 8),
  );
}

void _writeV2Database(String path, Uint8List key) {
  final db = sqlite3.open(path);
  try {
    if (!cipherLibraryAvailable(db)) {
      fail('sqlite3mc is required to write the v2 database');
    }
    final hex = key.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    db.execute("PRAGMA key = \"x'$hex'\";");
    db.select('SELECT count(*) FROM sqlite_master;');
    for (final sql in _v2Schema) {
      db.execute(sql);
    }
    db.execute(
      "INSERT INTO circles (id, name, colour, icon, sort_order, is_main, "
      "photo_public, show_phone, show_last_seen, show_typing, "
      "show_read_receipts, show_hold_until, allow_voice, allow_image, "
      "allow_file, auto_download_images, auto_download_files, mode) "
      "VALUES ('circle-1', 'Family', 'rose', 'home', 0, 1, 0, 1, 0, 1, 0, 1, "
      "1, 1, 0, 0, 0, 'quiet');",
    );
    db.execute(
      "INSERT INTO contacts (account_id, circle_id, added_at) "
      "VALUES ('peer-1', 'circle-1', 0);",
    );
    db.execute('PRAGMA user_version = 2;');
  } finally {
    db.close();
  }
}

const _v2Schema = <String>[
  'CREATE TABLE "blocks" ("id" TEXT NOT NULL, "shown_name" TEXT NOT NULL, "from_chat_name" TEXT NULL, "username" TEXT NULL, "created_at" INTEGER NOT NULL, PRIMARY KEY ("id"));',
  'CREATE TABLE "catch_up_times" ("id" TEXT NOT NULL, "circle_id" TEXT NOT NULL REFERENCES circles (id), "days" INTEGER NOT NULL, "release_at" TEXT NOT NULL, PRIMARY KEY ("id"), CHECK (days >= 1 AND days <= 127));',
  'CREATE TABLE "circles" ("id" TEXT NOT NULL, "name" TEXT NOT NULL, "colour" TEXT NOT NULL, "icon" TEXT NOT NULL, "sort_order" INTEGER NOT NULL, "is_main" INTEGER NOT NULL CHECK ("is_main" IN (0, 1)), "bio" TEXT NULL, "photo_path" TEXT NULL, "photo_local_path" TEXT NULL, "photo_public" INTEGER NOT NULL CHECK ("photo_public" IN (0, 1)), "show_phone" INTEGER NOT NULL CHECK ("show_phone" IN (0, 1)), "show_last_seen" INTEGER NOT NULL CHECK ("show_last_seen" IN (0, 1)), "show_typing" INTEGER NOT NULL CHECK ("show_typing" IN (0, 1)), "show_read_receipts" INTEGER NOT NULL CHECK ("show_read_receipts" IN (0, 1)), "show_hold_until" INTEGER NOT NULL CHECK ("show_hold_until" IN (0, 1)), "allow_voice" INTEGER NOT NULL CHECK ("allow_voice" IN (0, 1)), "allow_image" INTEGER NOT NULL CHECK ("allow_image" IN (0, 1)), "allow_file" INTEGER NOT NULL CHECK ("allow_file" IN (0, 1)), "auto_download_images" INTEGER NOT NULL DEFAULT 0 CHECK ("auto_download_images" IN (0, 1)), "auto_download_files" INTEGER NOT NULL DEFAULT 0 CHECK ("auto_download_files" IN (0, 1)), "mode" TEXT NOT NULL, "override_mode" TEXT NULL, "override_ends_at" INTEGER NULL, "next_change_at" INTEGER NULL, PRIMARY KEY ("id"), CHECK (mode IN (\'available\', \'quiet\', \'catch_up\', \'dnd\')), CHECK (override_mode IS NULL OR override_mode IN (\'available\', \'quiet\', \'catch_up\', \'dnd\')));',
  'CREATE TABLE "contacts" ("account_id" TEXT NOT NULL, "circle_id" TEXT NOT NULL REFERENCES circles (id), "added_at" INTEGER NOT NULL, PRIMARY KEY ("account_id"));',
  'CREATE TABLE "mode_schedules" ("id" TEXT NOT NULL, "circle_id" TEXT NOT NULL REFERENCES circles (id), "mode" TEXT NOT NULL, "days" INTEGER NOT NULL, "starts_at" TEXT NOT NULL, "ends_at" TEXT NOT NULL, "enabled" INTEGER NOT NULL CHECK ("enabled" IN (0, 1)), PRIMARY KEY ("id"), CHECK (mode IN (\'quiet\', \'catch_up\', \'dnd\')), CHECK (days >= 1 AND days <= 127));',
  'CREATE TABLE "my_account" ("account_id" TEXT NOT NULL, "device_id" TEXT NOT NULL, "username" TEXT NOT NULL, "username_changed_at" INTEGER NULL, "display_name" TEXT NOT NULL, "phone" TEXT NULL, "open_messaging" INTEGER NOT NULL CHECK ("open_messaging" IN (0, 1)), "time_zone" TEXT NOT NULL, "theme" TEXT NOT NULL, "assistant_enabled" INTEGER NOT NULL CHECK ("assistant_enabled" IN (0, 1)), "identity_private_key" BLOB NOT NULL, "identity_public_key" BLOB NOT NULL, "circle_data_key" BLOB NOT NULL, "phone_state" TEXT NOT NULL, "waiting_until" INTEGER NULL, "last_backup_at" INTEGER NULL, PRIMARY KEY ("account_id"), CHECK (theme IN (\'system\', \'light\', \'dark\')), CHECK (phone_state IN (\'waiting\', \'active\', \'signed_out\')));',
  'CREATE TABLE "peer_keys" ("account_id" TEXT NOT NULL, "identity_public_key" BLOB NOT NULL, "verified_at" INTEGER NULL, "changed_at" INTEGER NOT NULL, PRIMARY KEY ("account_id"));',
  'CREATE TABLE "profiles" ("profile_key" TEXT NOT NULL, "username" TEXT NULL, "display_name" TEXT NULL, "bio" TEXT NULL, "phone" TEXT NULL, "last_seen_at" INTEGER NULL, "photo_path" TEXT NULL, "photo_local_path" TEXT NULL, "fetched_at" INTEGER NOT NULL, PRIMARY KEY ("profile_key"));',
  'CREATE TABLE "requests" ("id" TEXT NOT NULL, "kind" TEXT NOT NULL, "profile_key" TEXT NOT NULL, "chat_id" TEXT NULL, "group_name" TEXT NULL, "group_photo_path" TEXT NULL, "status" TEXT NOT NULL, "created_at" INTEGER NOT NULL, PRIMARY KEY ("id"), CHECK (kind IN (\'add_in\', \'add_out\', \'group_invite\')), CHECK (status IN (\'pending\', \'accepted\', \'declined\', \'cancelled\')));',
  'CREATE UNIQUE INDEX my_account_one_row ON my_account ((1));',
  'CREATE UNIQUE INDEX circles_one_main ON circles (is_main) WHERE is_main = 1;',
  'CREATE INDEX mode_schedules_circle_id ON mode_schedules (circle_id);',
  'CREATE INDEX catch_up_times_circle_id ON catch_up_times (circle_id);',
  'CREATE INDEX contacts_circle_id ON contacts (circle_id);',
];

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

bool _containsBytes(List<int> haystack, List<int> needle) {
  if (needle.isEmpty || haystack.length < needle.length) {
    return false;
  }
  for (var i = 0; i <= haystack.length - needle.length; i++) {
    var match = true;
    for (var j = 0; j < needle.length; j++) {
      if (haystack[i + j] != needle[j]) {
        match = false;
        break;
      }
    }
    if (match) {
      return true;
    }
  }
  return false;
}
