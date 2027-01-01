import 'package:muon/domain/entities/circle.dart';

/// The user's circles on this phone, in the app database.
abstract class MyCirclesRepository {
  /// All of them, in the user's order.
  Future<List<Circle>> read();

  /// Makes [circles] the saved ones: they are added or updated, and any other
  /// is removed. All or none.
  Future<void> replaceAll(List<Circle> circles);
}
