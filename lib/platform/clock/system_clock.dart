import 'package:muon/domain/interfaces/clock.dart';

/// The phone's clock.
class SystemClock implements Clock {
  const SystemClock();

  @override
  DateTime now() => DateTime.now();
}
