import 'package:muon/domain/interfaces/clock.dart';

/// A clock the test moves by hand.
class FakeClock implements Clock {
  DateTime time = DateTime.utc(2027, 1, 1, 12);

  @override
  DateTime now() => time;

  void advance(Duration duration) => time = time.add(duration);
}
