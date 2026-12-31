import 'package:drift/drift.dart';

/// The signed-in account on this phone. One row.
@DataClassName('MyAccountRow')
class MyAccount extends Table {
  @override
  String get tableName => 'my_account';

  TextColumn get accountId => text()();

  TextColumn get deviceId => text()();

  TextColumn get username => text()();

  DateTimeColumn get usernameChangedAt => dateTime().nullable()();

  TextColumn get displayName => text()();

  TextColumn get phone => text().nullable()();

  BoolColumn get openMessaging => boolean()();

  TextColumn get timeZone => text()();

  TextColumn get theme => text()();

  BoolColumn get assistantEnabled => boolean()();

  BlobColumn get identityPrivateKey => blob()();

  BlobColumn get identityPublicKey => blob()();

  BlobColumn get circleDataKey => blob()();

  TextColumn get phoneState => text()();

  DateTimeColumn get waitingUntil => dateTime().nullable()();

  DateTimeColumn get lastBackupAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {accountId};

  @override
  List<String> get customConstraints => [
        "CHECK (theme IN ('system', 'light', 'dark'))",
        "CHECK (phone_state IN ('waiting', 'active', 'signed_out'))",
      ];
}

/// A user-defined group of people.
@DataClassName('CircleRow')
class Circles extends Table {
  TextColumn get id => text()();

  TextColumn get name => text()();

  TextColumn get colour => text()();

  TextColumn get icon => text()();

  IntColumn get sortOrder => integer()();

  BoolColumn get isMain => boolean()();

  TextColumn get bio => text().nullable()();

  TextColumn get photoPath => text().nullable()();

  TextColumn get photoLocalPath => text().nullable()();

  BoolColumn get photoPublic => boolean()();

  BoolColumn get showPhone => boolean()();

  BoolColumn get showLastSeen => boolean()();

  BoolColumn get showTyping => boolean()();

  BoolColumn get showReadReceipts => boolean()();

  BoolColumn get showHoldUntil => boolean()();

  BoolColumn get allowVoice => boolean()();

  BoolColumn get allowImage => boolean()();

  BoolColumn get allowFile => boolean()();

  BoolColumn get autoDownloadImages =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get autoDownloadFiles =>
      boolean().withDefault(const Constant(false))();

  TextColumn get mode => text()();

  TextColumn get overrideMode => text().nullable()();

  DateTimeColumn get overrideEndsAt => dateTime().nullable()();

  DateTimeColumn get nextChangeAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        "CHECK (mode IN ('available', 'quiet', 'catch_up', 'dnd'))",
        "CHECK (override_mode IS NULL OR override_mode IN "
            "('available', 'quiet', 'catch_up', 'dnd'))",
      ];
}

/// A repeating mode window. Same columns as the server.
@DataClassName('ModeScheduleRow')
class ModeSchedules extends Table {
  TextColumn get id => text()();

  TextColumn get circleId => text().references(Circles, #id)();

  TextColumn get mode => text()();

  IntColumn get days => integer()();

  /// Local clock time `HH:MM` in the account zone. SQLite has no TIME type.
  TextColumn get startsAt => text()();

  /// Local clock time `HH:MM`. End earlier than start crosses midnight.
  TextColumn get endsAt => text()();

  BoolColumn get enabled => boolean()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        "CHECK (mode IN ('quiet', 'catch_up', 'dnd'))",
        'CHECK (days >= 1 AND days <= 127)',
      ];
}

/// A local time when Catch-up releases held messages. Same columns as the server.
@DataClassName('CatchUpTimeRow')
class CatchUpTimes extends Table {
  TextColumn get id => text()();

  TextColumn get circleId => text().references(Circles, #id)();

  IntColumn get days => integer()();

  /// Local clock time `HH:MM` in the account zone. SQLite has no TIME type.
  TextColumn get releaseAt => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'CHECK (days >= 1 AND days <= 127)',
      ];
}

/// Cached faces, exactly as the server returned them.
@DataClassName('ProfileRow')
class Profiles extends Table {
  TextColumn get profileKey => text()();

  TextColumn get username => text().nullable()();

  TextColumn get displayName => text().nullable()();

  TextColumn get bio => text().nullable()();

  TextColumn get phone => text().nullable()();

  DateTimeColumn get lastSeenAt => dateTime().nullable()();

  TextColumn get photoPath => text().nullable()();

  TextColumn get photoLocalPath => text().nullable()();

  DateTimeColumn get fetchedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {profileKey};
}

/// A person this user has placed in a circle.
@DataClassName('ContactRow')
class Contacts extends Table {
  TextColumn get accountId => text()();

  TextColumn get circleId => text().references(Circles, #id)();

  DateTimeColumn get addedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {accountId};
}

/// The other person's identity key for a direct chat.
@DataClassName('PeerKeyRow')
class PeerKeys extends Table {
  TextColumn get accountId => text()();

  BlobColumn get identityPublicKey => blob()();

  DateTimeColumn get verifiedAt => dateTime().nullable()();

  DateTimeColumn get changedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {accountId};
}

/// One row in the Requests tray.
@DataClassName('RequestRow')
class Requests extends Table {
  TextColumn get id => text()();

  TextColumn get kind => text()();

  TextColumn get profileKey => text()();

  TextColumn get chatId => text().nullable()();

  TextColumn get groupName => text().nullable()();

  TextColumn get groupPhotoPath => text().nullable()();

  TextColumn get status => text()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        "CHECK (kind IN ('add_in', 'add_out', 'group_invite'))",
        "CHECK (status IN ('pending', 'accepted', 'declined', 'cancelled'))",
      ];
}

/// A blocked person. Unblock uses [id], never an account ID.
@DataClassName('BlockRow')
class Blocks extends Table {
  TextColumn get id => text()();

  TextColumn get shownName => text()();

  TextColumn get fromChatName => text().nullable()();

  TextColumn get username => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// A direct chat or a group stored on this phone.
@DataClassName('ChatRow')
class Chats extends Table {
  TextColumn get id => text()();

  TextColumn get kind => text()();

  TextColumn get peerProfileKey => text().nullable()();

  TextColumn get circleId => text().nullable().references(Circles, #id)();

  TextColumn get place => text()();

  TextColumn get title => text().nullable()();

  TextColumn get photoPath => text().nullable()();

  BoolColumn get allowVoice => boolean()();

  BoolColumn get allowImage => boolean()();

  BoolColumn get allowFile => boolean()();

  TextColumn get myTag => text().nullable()();

  TextColumn get myRole => text().nullable()();

  BoolColumn get hideMyUsername => boolean()();

  BoolColumn get isVisible => boolean()();

  TextColumn get state => text()();

  TextColumn get sendBlocked => text().nullable()();

  TextColumn get lastMessageId => text().nullable()();

  DateTimeColumn get lastActivityAt => dateTime().nullable()();

  IntColumn get unreadCount => integer()();

  TextColumn get draft => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        "CHECK (kind IN ('direct', 'group'))",
        "CHECK (place IN ('circle', 'requests', 'unfiled'))",
        "CHECK (my_role IS NULL OR my_role IN "
            "('member', 'moderator', 'admin'))",
        "CHECK (state IN ('joining', 'active', 'locked_out', 'left', "
            "'removed'))",
        "CHECK (send_blocked IS NULL OR send_blocked IN "
            "('repairing', 'unknown_member'))",
      ];
}

/// A member of a chat. The row stays after leaving.
@DataClassName('ChatMemberRow')
class ChatMembers extends Table {
  TextColumn get chatId => text().references(Chats, #id)();

  TextColumn get memberTag => text()();

  TextColumn get profileKey => text()();

  TextColumn get role => text()();

  DateTimeColumn get joinedAt => dateTime()();

  DateTimeColumn get leftAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {chatId, memberTag};

  @override
  List<String> get customConstraints => [
        "CHECK (role IN ('member', 'moderator', 'admin'))",
      ];
}

/// Encrypted-at-rest media metadata. The file itself lives in the private folder.
@DataClassName('MediaFileRow')
class MediaFiles extends Table {
  TextColumn get mediaId => text()();

  BlobColumn get fileKey => blob()();

  BlobColumn get fileHash => blob()();

  TextColumn get mimeType => text()();

  TextColumn get fileName => text().nullable()();

  IntColumn get sizeBytes => integer()();

  IntColumn get durationMs => integer().nullable()();

  IntColumn get width => integer().nullable()();

  IntColumn get height => integer().nullable()();

  TextColumn get localPath => text().nullable()();

  TextColumn get state => text()();

  DateTimeColumn get expiresAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {mediaId};

  @override
  List<String> get customConstraints => [
        "CHECK (state IN ('remote', 'downloading', 'ready', 'uploading', "
            "'expired'))",
      ];
}

/// A saved chat message. [sortKey] follows the arrival / send-time order rule.
@DataClassName('MessageRow')
class Messages extends Table {
  TextColumn get id => text()();

  TextColumn get chatId => text().references(Chats, #id)();

  TextColumn get senderTag => text()();

  BoolColumn get isMine => boolean()();

  IntColumn get serverSeq => integer().nullable()();

  TextColumn get label => text()();

  TextColumn get body => text().nullable()();

  TextColumn get mediaId => text().nullable().references(MediaFiles, #mediaId)();

  DateTimeColumn get sentAt => dateTime().nullable()();

  DateTimeColumn get receivedAt => dateTime().nullable()();

  IntColumn get sortKey => integer()();

  TextColumn get state => text()();

  TextColumn get failReason => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        "CHECK (label IN ('text', 'voice', 'image', 'file', 'system'))",
        "CHECK (state IN ('queued', 'sending', 'failed', 'sent', 'held', "
            "'cancelled', 'delivered', 'expired', 'read', 'received', "
            "'hidden_mismatch', 'unreadable'))",
        'CHECK (is_mine = 0 OR sent_at IS NOT NULL)',
        'CHECK (is_mine = 1 OR received_at IS NOT NULL)',
      ];
}

/// A message waiting to send. The message ID never changes between retries.
@DataClassName('OutboxRow')
class Outbox extends Table {
  TextColumn get messageId => text().references(Messages, #id)();

  IntColumn get attempts => integer()();

  DateTimeColumn get nextAttemptAt => dateTime().nullable()();

  BoolColumn get uploadDone => boolean()();

  TextColumn get lastError => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {messageId};
}

/// Encryption-group upkeep for a chat. A repair adds a generation and keeps the old one.
@DataClassName('ChatKeyRow')
class ChatKeys extends Table {
  TextColumn get chatId => text().references(Chats, #id)();

  IntColumn get generation => integer()();

  BlobColumn get cryptoGroupId => blob()();

  IntColumn get epoch => integer()();

  BoolColumn get isCurrent => boolean()();

  BlobColumn get mySigner => blob()();

  BoolColumn get hasOldKeys => boolean()();

  BoolColumn get needsRejoin => boolean()();

  @override
  Set<Column<Object>> get primaryKey => {chatId, generation};
}

/// An invite this phone has already used.
@DataClassName('UsedInviteRow')
class UsedInvites extends Table {
  BlobColumn get oneTimePublicKey => blob()();

  TextColumn get chatId => text()();

  @override
  Set<Column<Object>> get primaryKey => {oneTimePublicKey};
}

/// Invite secrets that arrived in a control message.
@DataClassName('PendingInviteKeyRow')
class PendingInviteKeys extends Table {
  TextColumn get inviteId => text()();

  TextColumn get chatId => text()();

  BlobColumn get signedInvite => blob()();

  BlobColumn get oneTimePrivateKey => blob()();

  DateTimeColumn get expiresAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {inviteId};
}

/// Fetch and clock state. One row.
@DataClassName('SyncStateRow')
class SyncState extends Table {
  @override
  String get tableName => 'sync_state';

  IntColumn get lastEventSeq => integer()();

  DateTimeColumn get lastFullSyncAt => dateTime().nullable()();

  DateTimeColumn get lastPushAt => dateTime().nullable()();

  IntColumn get clockOffsetMs => integer()();
}

/// Confirmations waiting for the server to accept them.
@DataClassName('PendingConfirmRow')
class PendingConfirms extends Table {
  IntColumn get serverSeq => integer()();

  TextColumn get result => text()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {serverSeq};

  /// Keep [serverSeq] as the server queue number, not a local rowid.
  @override
  bool get withoutRowId => true;

  @override
  List<String> get customConstraints => [
        "CHECK (result IN ('saved', 'unreadable'))",
      ];
}
