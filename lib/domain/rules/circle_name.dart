/// R-CIR-9. The server cannot read a circle's name, so only the phone checks it.
library;

const maxCircleNameLength = 30;

/// Marks can be piled onto one character without end, and the server refuses a
/// circle whose data is large. The longest standard emoji is 10 code points, so
/// thirty of any of them still fit.
const _maxCircleNameRunes = 300;

enum CircleNameProblem { missing, tooLong }

/// Null when [name], without spaces at its ends, can be a circle's name.
/// [length] is the number of characters as a person sees them, so that an emoji
/// counts as one. `domain` cannot count those itself.
CircleNameProblem? checkCircleName(String name, {required int length}) {
  if (name.isEmpty) {
    return CircleNameProblem.missing;
  }
  if (length > maxCircleNameLength || name.runes.length > _maxCircleNameRunes) {
    return CircleNameProblem.tooLong;
  }
  return null;
}
