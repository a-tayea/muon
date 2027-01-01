import 'dart:async';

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

  @override
  Future<DeleteCircleResult> deleteCircle(
    String deviceId,
    String circleId,
  ) async {
    await _call('delete ${saved[circleId]?.name}');
    if (circleId == mainId) {
      return DeleteCircleResult.isMain;
    }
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
}

class FakeMyCirclesRepository implements MyCirclesRepository {
  List<Circle> circles = [];

  /// How many people are in each circle, by its ID.
  final Map<String, int> people = {};
  final StreamController<void> _changes = StreamController<void>.broadcast();

  @override
  Future<List<Circle>> read() async => _inOrder();

  @override
  Stream<List<CircleWithPeople>> watch() {
    return Stream.multi((listener) {
      void send() {
        listener.add([
          for (final circle in _inOrder())
            (circle: circle, people: people[circle.id] ?? 0),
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

  List<Circle> _inOrder() {
    return [...circles]..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }
}
