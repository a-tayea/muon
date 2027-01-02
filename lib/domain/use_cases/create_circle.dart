import 'package:muon/domain/interfaces/my_circles_repository.dart';
import 'package:muon/domain/rules/new_circle.dart';
import 'package:muon/domain/use_cases/change_circle.dart';
import 'package:uuid/uuid.dart';

/// Makes a circle. It is saved on the phone, so that it shows at once and
/// offline, and then sent.
class CreateCircle {
  const CreateCircle({required this.myCircles, required this.changeCircle});

  final MyCirclesRepository myCircles;
  final ChangeCircle changeCircle;

  /// Returns the new circle's ID once the phone has saved it. [name] has been
  /// checked by the caller.
  Future<String> call({
    required String name,
    required String colour,
    required bool allowImage,
    required bool allowFile,
    required bool allowVoice,
  }) async {
    final id = const Uuid().v7();
    await myCircles.add(
      newCircle(
        id: id,
        name: name,
        colour: colour,
        allowImage: allowImage,
        allowFile: allowFile,
        allowVoice: allowVoice,
      ),
    );
    changeCircle.send();
    return id;
  }
}
