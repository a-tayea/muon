import 'package:drift/drift.dart';

import 'package:muon/data/local/tables.dart';
import 'package:muon/domain/rules/message_sort_key.dart';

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
    Chats,
    ChatMembers,
    MediaFiles,
    Messages,
    Outbox,
    ChatKeys,
    UsedInvites,
    PendingInviteKeys,
    SyncState,
    PendingConfirms,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// Version 1 is the empty M1-09 database. Version 2 adds account, circles
  /// and people. Version 3 adds chats, messages, keys and sync. Version 4 lets
  /// a sort key follow the last message when the phone's clock is behind it.
  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          await _createAccountCircleIndexes();
          await _createChatMessageIndexes();
          await _createMessageSearch();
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
          if (from < 3) {
            await m.createTable(chats);
            await m.createTable(chatMembers);
            await m.createTable(mediaFiles);
            await m.createTable(messages);
            await m.createTable(outbox);
            await m.createTable(chatKeys);
            await m.createTable(usedInvites);
            await m.createTable(pendingInviteKeys);
            await m.createTable(syncState);
            await m.createTable(pendingConfirms);
            await _createChatMessageIndexes();
            await _createMessageSearch();
          } else if (from < 4) {
            await customStatement('DROP TRIGGER IF EXISTS messages_sort_bi');
            await _createSortKeyInsertCheck();
          }
        },
        beforeOpen: (OpeningDetails details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// Saves [message] at the end of its chat.
  ///
  /// The key is [messageSortKey]. If the chat already has that key or a later
  /// one, the message takes the next key after it. This keeps arrival order for
  /// equal timestamps, and when the phone's clock was moved back.
  Future<void> insertMessage(MessagesCompanion message) {
    return transaction(() async {
      final timeKey = messageSortKey(
        isMine: message.isMine.value,
        sentAt: message.sentAt.present ? message.sentAt.value : null,
        receivedAt:
            message.receivedAt.present ? message.receivedAt.value : null,
      );
      final lastKey = await _lastSortKey(message.chatId.value);
      final sortKey =
          lastKey != null && lastKey >= timeKey ? lastKey + 1 : timeKey;
      await into(messages).insert(message.copyWith(sortKey: Value(sortKey)));
    });
  }

  Future<int?> _lastSortKey(String chatId) async {
    final last = messages.sortKey.max();
    final row = await (selectOnly(messages)
          ..addColumns([last])
          ..where(messages.chatId.equals(chatId)))
        .getSingle();
    return row.read(last);
  }

  /// Messages in [chatId], ordered by the arrival / send-time rule.
  Future<List<MessageRow>> messagesForChat(String chatId) {
    return (select(messages)
          ..where((row) => row.chatId.equals(chatId))
          ..orderBy([
            (row) => OrderingTerm.asc(row.sortKey),
            (row) => OrderingTerm.asc(row.id),
          ]))
        .get();
  }

  /// Full-text search over [Messages.body] inside the encrypted database.
  Future<List<MessageRow>> searchMessages(String query) async {
    final match = _ftsMatchQuery(query);
    if (match == null) {
      return const [];
    }
    return customSelect(
      'SELECT m.* FROM messages AS m '
      'INNER JOIN message_search ON message_search.rowid = m.rowid '
      'WHERE message_search MATCH ? '
      'ORDER BY m.sort_key ASC, m.id ASC',
      variables: [Variable.withString(match)],
      readsFrom: {messages},
    ).asyncMap(messages.mapFromRow).get();
  }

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

  Future<void> _createChatMessageIndexes() async {
    await customStatement(
      'CREATE INDEX IF NOT EXISTS chats_circle_id_last_activity_at '
      'ON chats (circle_id, last_activity_at DESC)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS messages_chat_id_sort_key '
      'ON messages (chat_id, sort_key)',
    );
    await customStatement(
      'CREATE UNIQUE INDEX IF NOT EXISTS chat_keys_one_current '
      'ON chat_keys (chat_id) WHERE is_current = 1',
    );
    await customStatement(
      'CREATE UNIQUE INDEX IF NOT EXISTS sync_state_one_row '
      'ON sync_state ((1))',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS chat_members_chat_id '
      'ON chat_members (chat_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS messages_media_id '
      'ON messages (media_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS used_invites_chat_id '
      'ON used_invites (chat_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS pending_invite_keys_chat_id '
      'ON pending_invite_keys (chat_id)',
    );
  }

  Future<void> _createMessageSearch() async {
    await customStatement(
      'CREATE VIRTUAL TABLE IF NOT EXISTS message_search USING fts5('
      'body, content=messages, content_rowid=rowid)',
    );
    await customStatement(
      'CREATE TRIGGER IF NOT EXISTS messages_ai AFTER INSERT ON messages BEGIN '
      'INSERT INTO message_search(rowid, body) VALUES (new.rowid, new.body); '
      'END',
    );
    await customStatement(
      'CREATE TRIGGER IF NOT EXISTS messages_ad AFTER DELETE ON messages BEGIN '
      "INSERT INTO message_search(message_search, rowid, body) "
      "VALUES ('delete', old.rowid, old.body); "
      'END',
    );
    await customStatement(
      'CREATE TRIGGER IF NOT EXISTS messages_au AFTER UPDATE ON messages BEGIN '
      "INSERT INTO message_search(message_search, rowid, body) "
      "VALUES ('delete', old.rowid, old.body); "
      'INSERT INTO message_search(rowid, body) VALUES (new.rowid, new.body); '
      'END',
    );
    await customStatement(
      "INSERT INTO message_search(message_search) VALUES ('rebuild')",
    );
    await _createSortKeyInsertCheck();
    await customStatement(
      'CREATE TRIGGER IF NOT EXISTS messages_sort_bu BEFORE UPDATE ON messages '
      'WHEN new.sort_key IS NOT old.sort_key '
      'BEGIN '
      "SELECT RAISE(ABORT, 'sort_key stays fixed after insert'); "
      'END',
    );
  }

  /// A key is never before the message's own time. It may be later only to come
  /// straight after the last message already in the chat.
  Future<void> _createSortKeyInsertCheck() async {
    await customStatement(
      'CREATE TRIGGER IF NOT EXISTS messages_sort_bi BEFORE INSERT ON messages '
      'WHEN new.sort_key < (CASE '
      'WHEN new.is_mine = 1 THEN new.sent_at ELSE new.received_at END) '
      '* 1000000 '
      'OR (new.sort_key >= ((CASE '
      'WHEN new.is_mine = 1 THEN new.sent_at ELSE new.received_at END) + 2) '
      '* 1000000 '
      'AND new.sort_key IS NOT (SELECT max(m.sort_key) + 1 '
      'FROM messages AS m WHERE m.chat_id = new.chat_id)) '
      'BEGIN '
      "SELECT RAISE(ABORT, 'sort_key must follow the message order rule'); "
      'END',
    );
  }
}

String? _ftsMatchQuery(String query) {
  final tokens = query
      .split(RegExp(r'\s+'))
      .map((token) => token.replaceAll('"', ''))
      .where((token) => token.isNotEmpty)
      .toList();
  if (tokens.isEmpty) {
    return null;
  }
  return tokens.map((token) => '"$token"').join(' ');
}
