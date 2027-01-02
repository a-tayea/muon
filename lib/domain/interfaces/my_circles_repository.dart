import 'package:muon/domain/entities/circle.dart';

/// The user's circles on this phone, in the app database.
abstract class MyCirclesRepository {
  /// All of them, in the user's order.
  Future<List<Circle>> read();

  /// The same, each with the number of people in it, now and after every
  /// change.
  Stream<List<CircleWithPeople>> watch();

  /// Makes [circles] the saved ones: they are added or updated, and any other
  /// is removed. All or none.
  Future<void> replaceAll(List<Circle> circles);

  /// Saves a new circle, last in the order, whatever its `sortOrder` says.
  Future<void> add(Circle circle);

  /// Saves what [change] makes of the circle as it is now, in one step, so that
  /// two changes made at once both last. Nothing happens if there is no such
  /// circle.
  Future<void> edit(String circleId, Circle Function(Circle circle) change);

  /// Removes a circle that is not the main one. Its people and chats go to
  /// [moveTo], or to the main circle. All or none.
  Future<void> delete(String circleId, {String? moveTo});

  /// The people in a circle, by name, now and after every change.
  Stream<List<CirclePerson>> watchPeople(String circleId);

  /// The groups the user is in that are filed under a circle, by name, now and
  /// after every change.
  Stream<List<CircleGroup>> watchGroups(String circleId);
}
