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
