import 'package:drift/drift.dart';

import 'package:muon/data/local/app_database.dart';
import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/mode.dart';
import 'package:muon/domain/entities/profile_key.dart';
import 'package:muon/domain/interfaces/my_circles_repository.dart';

const _modes = {
  Mode.available: 'available',
  Mode.quiet: 'quiet',
  Mode.catchUp: 'catch_up',
  Mode.dontDisturb: 'dnd',
};

/// The `circles` table. Names are kept readable here because the whole database
/// is encrypted.
class DriftMyCirclesRepository implements MyCirclesRepository {
  DriftMyCirclesRepository(this._database);

  final AppDatabase _database;

  @override
  Future<List<Circle>> read() async {
    final query = _database.select(_database.circles)..orderBy(_inOrder);
    return [for (final row in await query.get()) _circle(row)];
  }

  @override
  Stream<List<CircleWithPeople>> watch() {
    final circles = _database.circles;
    final contacts = _database.contacts;
    final people = contacts.accountId.count();
    final query =
        _database.select(circles).join([
            leftOuterJoin(
              contacts,
              contacts.circleId.equalsExp(circles.id),
              useColumns: false,
            ),
          ])
          ..addColumns([people])
          ..groupBy([circles.id])
          ..orderBy([for (final term in _inOrder) term(circles)]);
    return query.watch().map((rows) {
      return [
        for (final row in rows)
          (circle: _circle(row.readTable(circles)), people: row.read(people)!),
      ];
    });
  }

  @override
  Future<void> replaceAll(List<Circle> circles) {
    final ids = [for (final circle in circles) circle.id];
    return _database.transaction(() async {
      await (_database.delete(
        _database.circles,
      )..where((row) => row.id.isNotIn(ids))).go();
      // The rows are written one at a time and only one may be main, so the
      // mark comes off first. Otherwise it could not move to an earlier row.
      await _database
          .update(_database.circles)
          .write(const CirclesCompanion(isMain: Value(false)));
      for (final circle in circles) {
        await _database
            .into(_database.circles)
            .insertOnConflictUpdate(_companion(circle));
      }
    });
  }

  @override
  Future<void> add(Circle circle) {
    final circles = _database.circles;
    // In one step, so that two circles never take the same place.
    return _database.transaction(() async {
      final last = circles.sortOrder.max();
      final query = _database.selectOnly(circles)..addColumns([last]);
      final place = (await query.getSingle()).read(last);
      await _database
          .into(circles)
          .insert(
            _companion(
              circle,
            ).copyWith(sortOrder: Value(place == null ? 0 : place + 1)),
          );
    });
  }

  @override
  Future<void> edit(String circleId, Circle Function(Circle circle) change) {
    return _database.transaction(() async {
      final query = _database.select(_database.circles)
        ..where((row) => row.id.equals(circleId));
      final row = await query.getSingleOrNull();
      if (row == null) {
        return;
      }
      await _database
          .into(_database.circles)
          .insertOnConflictUpdate(_companion(change(_circle(row))));
    });
  }

  @override
  Future<void> delete(String circleId, {String? moveTo}) {
    final database = _database;
    return database.transaction(() async {
      var target = moveTo;
      if (target == null) {
        final main = database.select(database.circles)
          ..where((row) => row.isMain.equals(true));
        target = (await main.getSingle()).id;
      }
      await (database.update(database.contacts)
            ..where((row) => row.circleId.equals(circleId)))
          .write(ContactsCompanion(circleId: Value(target)));
      await (database.update(database.chats)
            ..where((row) => row.circleId.equals(circleId)))
          .write(ChatsCompanion(circleId: Value(target)));
      await (database.delete(
        database.modeSchedules,
      )..where((row) => row.circleId.equals(circleId))).go();
      await (database.delete(
        database.catchUpTimes,
      )..where((row) => row.circleId.equals(circleId))).go();
      await (database.delete(
        database.circles,
      )..where((row) => row.id.equals(circleId))).go();
    });
  }

  @override
  Stream<List<CirclePerson>> watchPeople(String circleId) {
    final contacts = _database.contacts;
    final profiles = _database.profiles;
    final query = _database.select(contacts).join([
      leftOuterJoin(
        profiles,
        profiles.profileKey.equalsExp(
          Constant(_accountKeyPrefix) + contacts.accountId,
        ),
      ),
    ])..where(contacts.circleId.equals(circleId));
    return query.watch().map((rows) {
      final people = <CirclePerson>[
        for (final row in rows)
          (
            accountId: row.readTable(contacts).accountId,
            name: row.readTableOrNull(profiles)?.displayName,
            username: row.readTableOrNull(profiles)?.username,
          ),
      ];
      String order(CirclePerson person) {
        final name = person.name ?? person.username ?? '';
        return '${name.toLowerCase()} ${person.accountId}';
      }

      return people..sort((a, b) => order(a).compareTo(order(b)));
    });
  }

  @override
  Stream<List<CircleGroup>> watchGroups(String circleId) {
    final chats = _database.chats;
    final members = _database.chatMembers;
    final count = members.memberTag.count();
    final query =
        _database.select(chats).join([
            leftOuterJoin(
              members,
              members.chatId.equalsExp(chats.id) & members.leftAt.isNull(),
              useColumns: false,
            ),
          ])
          ..addColumns([count])
          ..where(
            chats.circleId.equals(circleId) &
                chats.kind.equals('group') &
                chats.state.isNotIn(['left', 'removed']),
          )
          ..groupBy([chats.id])
          ..orderBy([
            OrderingTerm.asc(chats.title.lower()),
            OrderingTerm.asc(chats.id),
          ]);
    return query.watch().map((rows) {
      return [
        for (final row in rows)
          (
            chatId: row.readTable(chats).id,
            name: row.readTable(chats).title ?? '',
            members: row.read(count)!,
          ),
      ];
    });
  }

  /// What the profile cache puts before an account ID.
  static final String _accountKeyPrefix = ProfileKey.account(
    'x',
  ).value.replaceFirst(RegExp(r'x$'), '');

  /// The user's order.
  List<OrderingTerm Function($CirclesTable)> get _inOrder => [
    (row) => OrderingTerm.asc(row.sortOrder),
    (row) => OrderingTerm.asc(row.id),
  ];

  Circle _circle(CircleRow row) {
    final override = row.overrideMode;
    return Circle(
      id: row.id,
      name: row.name,
      colour: row.colour,
      icon: row.icon,
      sortOrder: row.sortOrder,
      isMain: row.isMain,
      bio: row.bio,
      photoPath: row.photoPath,
      photoLocalPath: row.photoLocalPath,
      photoPublic: row.photoPublic,
      showPhone: row.showPhone,
      showLastSeen: row.showLastSeen,
      showTyping: row.showTyping,
      showReadReceipts: row.showReadReceipts,
      showHoldUntil: row.showHoldUntil,
      allowVoice: row.allowVoice,
      allowImage: row.allowImage,
      allowFile: row.allowFile,
      autoDownloadImages: row.autoDownloadImages,
      autoDownloadFiles: row.autoDownloadFiles,
      mode: _mode(row.mode),
      overrideMode: override == null ? null : _mode(override),
      overrideEndsAt: row.overrideEndsAt?.toUtc(),
      nextChangeAt: row.nextChangeAt?.toUtc(),
    );
  }

  CirclesCompanion _companion(Circle circle) {
    final override = circle.overrideMode;
    // Every column is given, so an update also clears what is now empty.
    return CirclesCompanion.insert(
      id: circle.id,
      name: circle.name,
      colour: circle.colour,
      icon: circle.icon,
      sortOrder: circle.sortOrder,
      isMain: circle.isMain,
      bio: Value(circle.bio),
      photoPath: Value(circle.photoPath),
      photoLocalPath: Value(circle.photoLocalPath),
      photoPublic: circle.photoPublic,
      showPhone: circle.showPhone,
      showLastSeen: circle.showLastSeen,
      showTyping: circle.showTyping,
      showReadReceipts: circle.showReadReceipts,
      showHoldUntil: circle.showHoldUntil,
      allowVoice: circle.allowVoice,
      allowImage: circle.allowImage,
      allowFile: circle.allowFile,
      autoDownloadImages: Value(circle.autoDownloadImages),
      autoDownloadFiles: Value(circle.autoDownloadFiles),
      mode: _modes[circle.mode]!,
      overrideMode: Value(override == null ? null : _modes[override]),
      overrideEndsAt: Value(circle.overrideEndsAt),
      nextChangeAt: Value(circle.nextChangeAt),
    );
  }

  Mode _mode(String stored) {
    return _modes.entries.firstWhere((e) => e.value == stored).key;
  }
}
