import 'package:muon/design/strings.dart';
import 'package:muon/features/onboarding/state/starter_circles_state.dart';

String starterCirclesErrorText(StarterCirclesError error) {
  return switch (error) {
    StarterCirclesError.offline => Strings.noConnection,
    StarterCirclesError.tooManyTries => Strings.tooManyTries,
    StarterCirclesError.notMade => Strings.circlesNotMade,
  };
}
