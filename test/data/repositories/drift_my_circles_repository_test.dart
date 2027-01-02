import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/data/local/app_database.dart';
import 'package:muon/data/repositories/drift_my_circles_repository.dart';
import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/mode.dart';
import 'package:muon/domain/rules/starter_circles.dart';
import 'package:muon/domain/use_cases/sync_circles.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_circles.dart';

void main() {
  late AppDatabase database;
  late DriftMyCirclesRepository repository;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    repository = DriftMyCirclesRepository(database);
  });

  tearDown(() => database.close());

  test('a saved circle reads back the same', () async {
    final circle = Circle(
      id: 'circle-1',
      name: 'Family',
      colour: 'ochre',
      icon: '',
      sortOrder: 0,
      isMain: true,
      bio: 'Home',
      photoPath: 'a/b',
      photoLocalPath: '/c/d',
      photoPublic: true,
      showPhone: true,
      showLastSeen: false,
      showTyping: true,
      showReadReceipts: false,
      showHoldUntil: true,
      allowVoice: true,
      allowImage: false,
      allowFile: true,
      autoDownloadImages: true,
      autoDownloadFiles: false,
      mode: Mode.dontDisturb,
      overrideMode: Mode.catchUp,
      overrideEndsAt: DateTime.utc(2027, 1, 2, 3),
      nextChangeAt: DateTime.utc(2027, 1, 2, 4),
    );

    await repository.replaceAll([circle]);

    expect(await repository.read(), [circle]);
  });

  test('replacing keeps only the new circles, in their order', () async {
    await repository.replaceAll([
      starterCircle(StarterCircle.family, id: 'f', name: 'Family'),
      starterCircle(StarterCircle.friends, id: 'r', name: 'Friends'),
    ]);

    await repository.replaceAll([
      starterCircle(StarterCircle.others, id: 'o', name: 'Others'),
      starterCircle(
        StarterCircle.friends,
        id: 'r',
        name: 'Friends',
        isMain: true,
      ),
    ]);

    final saved = await repository.read();
    expect([for (final c in saved) c.name], ['Friends', 'Others']);
    expect([for (final c in saved) c.isMain], [true, false]);
  });

  test('the main mark can move to an earlier circle', () async {
    Circle circle(StarterCircle kind, {bool isMain = false}) {
      return starterCircle(
        kind,
        id: kind.name,
        name: kind.name,
        isMain: isMain,
      );
    }

    await repository.replaceAll([
      circle(StarterCircle.family),
      circle(StarterCircle.friends, isMain: true),
    ]);

    await repository.replaceAll([
      circle(StarterCircle.family, isMain: true),
      circle(StarterCircle.friends),
    ]);

    expect([for (final c in await repository.read()) c.isMain], [true, false]);
  });

  test('watching shows each change, with the people in every circle', () async {
    final family = starterCircle(StarterCircle.family, id: 'f', name: 'Family');
    final friends = starterCircle(
      StarterCircle.friends,
      id: 'r',
      name: 'Friends',
    );
    final seen = <List<(String, int)>>[];
    final subscription = repository.watch().listen((circles) {
      seen.add([for (final c in circles) (c.circle.name, c.people)]);
    });
    addTearDown(subscription.cancel);
    Future<void> until(List<(String, int)> wanted) async {
      for (var i = 0; i < 100; i++) {
        if (seen.isNotEmpty && listEquals(seen.last, wanted)) {
          return;
        }
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(seen.last, wanted);
    }

    await until([]);

    await repository.replaceAll([family, friends]);
    await until([('Family', 0), ('Friends', 0)]);

    for (final person in ['a', 'b']) {
      await database
          .into(database.contacts)
          .insert(
            ContactsCompanion.insert(
              accountId: person,
              circleId: 'r',
              addedAt: DateTime.utc(2027),
            ),
          );
    }
    await until([('Family', 0), ('Friends', 2)]);
  });

  Circle plain(StarterCircle kind, {bool isMain = false}) {
    return starterCircle(kind, id: kind.name, name: kind.name, isMain: isMain);
  }

  Future<void> addContact(String person, String circleId) {
    return database
        .into(database.contacts)
        .insert(
          ContactsCompanion.insert(
            accountId: person,
            circleId: circleId,
            addedAt: DateTime.utc(2027),
          ),
        );
  }

  Future<void> addGroup(
    String id,
    String circleId, {
    String state = 'active',
  }) {
    return database
        .into(database.chats)
        .insert(
          ChatsCompanion.insert(
            id: id,
            kind: 'group',
            circleId: Value(circleId),
            place: 'circle',
            title: Value('Group $id'),
            allowVoice: true,
            allowImage: true,
            allowFile: true,
            hideMyUsername: false,
            isVisible: true,
            state: state,
            unreadCount: 0,
          ),
        );
  }

  Future<void> addMember(String chatId, String tag, {bool left = false}) {
    return database
        .into(database.chatMembers)
        .insert(
          ChatMembersCompanion.insert(
            chatId: chatId,
            memberTag: tag,
            profileKey: 'member:$chatId:$tag',
            role: 'member',
            joinedAt: DateTime.utc(2027),
            leftAt: Value(left ? DateTime.utc(2027, 1, 2) : null),
          ),
        );
  }

  test('an added circle goes last', () async {
    await repository.add(
      starterCircle(StarterCircle.others, id: 'o', name: 'Others'),
    );
    await repository.add(
      starterCircle(StarterCircle.family, id: 'f', name: 'Family'),
    );

    final saved = await repository.read();
    expect(saved.map((circle) => circle.id), ['o', 'f']);
    expect(saved.map((circle) => circle.sortOrder), [0, 1]);
  });

  test('an edit changes one circle and keeps the others', () async {
    await repository.replaceAll([
      plain(StarterCircle.family, isMain: true),
      plain(StarterCircle.work),
    ]);

    await repository.edit('work', (c) => c.copyWith(showTyping: true));
    await repository.edit('work', (c) => c.copyWith(allowFile: false));
    await repository.edit('missing', (c) => c.copyWith(allowFile: false));

    final saved = await repository.read();
    expect(saved, [
      plain(StarterCircle.family, isMain: true),
      plain(StarterCircle.work).copyWith(showTyping: true, allowFile: false),
    ]);
  });

  test('every switch and the bio survive reopening the database', () async {
    final folder = await Directory.systemTemp.createTemp('muon');
    addTearDown(() => folder.delete(recursive: true));
    final file = File('${folder.path}/app.db');
    var onDisk = AppDatabase(NativeDatabase(file));
    var circles = DriftMyCirclesRepository(onDisk);
    await circles.replaceAll([plain(StarterCircle.others, isMain: true)]);
    Circle change(Circle circle) {
      return circle.copyWith(
        bio: 'Home',
        showPhone: true,
        showLastSeen: true,
        showTyping: true,
        showReadReceipts: true,
        showHoldUntil: true,
        allowVoice: true,
        allowImage: true,
        allowFile: true,
      );
    }

    await circles.edit('others', change);
    await onDisk.close();

    onDisk = AppDatabase(NativeDatabase(file));
    addTearDown(onDisk.close);
    circles = DriftMyCirclesRepository(onDisk);
    expect(await circles.read(), [
      change(plain(StarterCircle.others, isMain: true)),
    ]);
  });

  test('a circle added or renamed survives reopening, and is sent then', () async {
    final folder = await Directory.systemTemp.createTemp('muon');
    addTearDown(() => folder.delete(recursive: true));
    final file = File('${folder.path}/app.db');
    var onDisk = AppDatabase(NativeDatabase(file));
    var circles = DriftMyCirclesRepository(onDisk);
    await circles.replaceAll([plain(StarterCircle.work, isMain: true)]);
    await circles.add(
      starterCircle(StarterCircle.others, id: 'new', name: 'Study'),
    );
    await circles.edit(
      'work',
      (c) => c.copyWith(name: 'Office', colour: 'rose'),
    );
    await onDisk.close();

    onDisk = AppDatabase(NativeDatabase(file));
    addTearDown(onDisk.close);
    circles = DriftMyCirclesRepository(onDisk);
    final server = FakeCircleRepository();
    await SyncCircles(
      accounts: FakeAccountRepository(),
      myAccount: FakeMyAccountRepository()..account = testAccount(),
      circles: server,
      myCircles: circles,
    )();

    expect(server.names, ['Office', 'Study']);
    expect(server.saved['work']!.colour, 'rose');
  });

  test('deleting a circle moves its people and chats', () async {
    await repository.replaceAll([
      plain(StarterCircle.family, isMain: true),
      plain(StarterCircle.friends),
      plain(StarterCircle.work),
    ]);
    await addContact('a', 'work');
    await addGroup('g', 'work');
    await addGroup('old', 'work', state: 'left');

    await repository.delete('work', moveTo: 'friends');

    expect([for (final c in await repository.read()) c.id], [
      'family',
      'friends',
    ]);
    final contacts = await database.select(database.contacts).get();
    expect(contacts.single.circleId, 'friends');
    final chats = await database.select(database.chats).get();
    expect([for (final chat in chats) chat.circleId], ['friends', 'friends']);
  });

  test('with no target, what is left goes to the main circle', () async {
    await repository.replaceAll([
      plain(StarterCircle.family, isMain: true),
      plain(StarterCircle.work),
    ]);
    await addGroup('old', 'work', state: 'removed');

    await repository.delete('work');

    final chats = await database.select(database.chats).get();
    expect(chats.single.circleId, 'family');
    expect(await repository.read(), hasLength(1));
  });

  test('the people of a circle, by name', () async {
    await repository.replaceAll([
      plain(StarterCircle.family, isMain: true),
      plain(StarterCircle.work),
    ]);
    await addContact('z', 'work');
    await addContact('a', 'work');
    await addContact('n', 'work');
    await addContact('f', 'family');
    for (final (id, name, username) in [
      ('z', 'hana', 'hana_s'),
      ('a', 'Tarek', 'tarek_m'),
    ]) {
      await database
          .into(database.profiles)
          .insert(
            ProfilesCompanion.insert(
              profileKey: 'account:$id',
              displayName: Value(name),
              username: Value(username),
              fetchedAt: DateTime.utc(2027),
            ),
          );
    }

    expect(await repository.watchPeople('work').first, [
      (accountId: 'n', name: null, username: null),
      (accountId: 'z', name: 'hana', username: 'hana_s'),
      (accountId: 'a', name: 'Tarek', username: 'tarek_m'),
    ]);
  });

  test('the groups of a circle, with their members', () async {
    await repository.replaceAll([
      plain(StarterCircle.family, isMain: true),
      plain(StarterCircle.work),
    ]);
    await addGroup('b', 'work');
    await addGroup('a', 'work');
    await addGroup('gone', 'work', state: 'left');
    await addGroup('elsewhere', 'family');
    await addMember('a', '1');
    await addMember('a', '2');
    await addMember('a', '3', left: true);

    expect(await repository.watchGroups('work').first, [
      (chatId: 'a', name: 'Group a', members: 2),
      (chatId: 'b', name: 'Group b', members: 0),
    ]);
  });
}
