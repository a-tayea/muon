import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/circle_repository.dart';
import 'package:muon/domain/interfaces/my_circles_repository.dart';

/// The server's side of the circle functions, as in the SQL: the first circle
/// is the main one, creating the same circle again changes nothing, and the
/// main circle cannot be deleted.
class FakeCircleRepository implements CircleRepository {
  final Map<String, Circle> saved = {};
  String? mainId;

  /// Every call, in order, such as `create Family`.
  final List<String> calls = [];

  /// Thrown before the server acts on the call of that name.
  final Map<String, Failure> failures = {};

  /// Runs before each call is answered.
  Future<void> Function()? beforeAnswer;

  List<String> get names => [for (final circle in saved.values) circle.name];

  String? get mainName => saved[mainId]?.name;

  Future<void> _call(String call) async {
    calls.add(call);
    await beforeAnswer?.call();
    final failure = failures[call];
    if (failure != null) {
      throw failure;
    }
  }

  @override
  Future<void> createCircle(String deviceId, Circle circle) async {
    await _call('create ${circle.name}');
    if (saved.containsKey(circle.id)) {
      return;
    }
    saved[circle.id] = circle;
    mainId ??= circle.id;
  }

  @override
  Future<void> setMainCircle(String deviceId, String circleId) async {
    await _call('main ${saved[circleId]?.name}');
    if (!saved.containsKey(circleId)) {
      throw const Unknown();
    }
    mainId = circleId;
  }

  /// Where the last delete moved the circle's people and groups.
  String? movedTo;

  @override
  Future<DeleteCircleResult> deleteCircle(
    String deviceId,
    String circleId, {
    String? moveTo,
  }) async {
    await _call('delete ${saved[circleId]?.name}');
    if (circleId == mainId) {
      return DeleteCircleResult.isMain;
    }
    movedTo = moveTo;
    saved.remove(circleId);
    return DeleteCircleResult.deleted;
  }

  @override
  Future<void> updateCircle(String deviceId, Circle circle) async {
    await _call('update ${circle.name}');
    saved[circle.id] = circle;
  }

  @override
  Future<void> reorderCircles(String deviceId, List<Circle> circles) async {
    await _call('reorder');
  }

  /// The uploaded photos that are still stored, by name.
  final Map<String, Uint8List> photos = {};

  /// The photo name on each circle, by the circle's ID.
  final Map<String, String> photoOf = {};

  int _names = 0;

  @override
  Future<String> newPhotoName(String deviceId) async {
    await _call('new name');
    return 'photo-${++_names}.jpg';
  }

  @override
  Future<void> uploadPhoto(String name, Uint8List jpeg) async {
    await _call('upload');
    photos[name] = jpeg;
  }

  @override
  Future<void> setPhoto(String deviceId, String circleId, String name) async {
    await _call('photo ${saved[circleId]?.name}');
    if (!saved.containsKey(circleId) || !photos.containsKey(name)) {
      throw const Unknown();
    }
    photoOf[circleId] = name;
  }

  @override
  Future<void> removeUnusedPhotos(String deviceId) async {
    await _call('remove unused');
    final used = {
      for (final entry in photoOf.entries)
        if (saved.containsKey(entry.key)) entry.value,
    };
    photos.removeWhere((name, _) => !used.contains(name));
  }
}

class FakeMyCirclesRepository implements MyCirclesRepository {
  List<Circle> circles = [];

  /// How many people are in each circle, by its ID. Used where [members] has
  /// nobody.
  final Map<String, int> people = {};

  /// The people and the groups of each circle, by its ID.
  final Map<String, List<CirclePerson>> members = {};
  final Map<String, List<CircleGroup>> groups = {};
  final StreamController<void> _changes = StreamController<void>.broadcast();

  @override
  Future<List<Circle>> read() async => _inOrder();

  @override
  Stream<List<CircleWithPeople>> watch() {
    return Stream.multi((listener) {
      void send() {
        listener.add([
          for (final circle in _inOrder())
            (
              circle: circle,
              people: members[circle.id]?.length ?? people[circle.id] ?? 0,
            ),
        ]);
      }

      send();
      final subscription = _changes.stream.listen((_) => send());
      listener.onCancel = subscription.cancel;
    });
  }

  @override
  Future<void> replaceAll(List<Circle> circles) async {
    this.circles = [...circles];
    _changes.add(null);
  }

  @override
  Future<void> add(Circle circle) async {
    final places = [for (final saved in circles) saved.sortOrder];
    final place = places.isEmpty ? 0 : places.reduce(max) + 1;
    circles = [
      ...circles,
      Circle(
        id: circle.id,
        name: circle.name,
        colour: circle.colour,
        icon: circle.icon,
        sortOrder: place,
        isMain: circle.isMain,
        photoPublic: circle.photoPublic,
        showPhone: circle.showPhone,
        showLastSeen: circle.showLastSeen,
        showTyping: circle.showTyping,
        showReadReceipts: circle.showReadReceipts,
        showHoldUntil: circle.showHoldUntil,
        allowVoice: circle.allowVoice,
        allowImage: circle.allowImage,
        allowFile: circle.allowFile,
        autoDownloadImages: circle.autoDownloadImages,
        autoDownloadFiles: circle.autoDownloadFiles,
        mode: circle.mode,
      ),
    ];
    _changes.add(null);
  }

  @override
  Future<void> edit(
    String circleId,
    Circle Function(Circle circle) change,
  ) async {
    circles = [
      for (final circle in circles)
        circle.id == circleId ? change(circle) : circle,
    ];
    _changes.add(null);
  }

  @override
  Future<void> delete(String circleId, {String? moveTo}) async {
    final target = moveTo ?? circles.firstWhere((c) => c.isMain).id;
    circles = [
      for (final circle in circles)
        if (circle.id != circleId) circle,
    ];
    final movedPeople = members.remove(circleId);
    if (movedPeople != null) {
      members[target] = [...?members[target], ...movedPeople];
    }
    final movedGroups = groups.remove(circleId);
    if (movedGroups != null) {
      groups[target] = [...?groups[target], ...movedGroups];
    }
    _changes.add(null);
  }

  @override
  Stream<List<CirclePerson>> watchPeople(String circleId) {
    return _watch(() => members[circleId] ?? const []);
  }

  @override
  Stream<List<CircleGroup>> watchGroups(String circleId) {
    return _watch(() => groups[circleId] ?? const []);
  }

  Stream<T> _watch<T>(T Function() read) {
    return Stream.multi((listener) {
      listener.add(read());
      final subscription = _changes.stream.listen((_) => listener.add(read()));
      listener.onCancel = subscription.cancel;
    });
  }

  List<Circle> _inOrder() {
    return [...circles]..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }
}
