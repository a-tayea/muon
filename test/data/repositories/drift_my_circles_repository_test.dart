import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/data/local/app_database.dart';
import 'package:muon/data/repositories/drift_my_circles_repository.dart';
import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/mode.dart';
import 'package:muon/domain/rules/starter_circles.dart';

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
}
