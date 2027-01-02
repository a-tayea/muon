/// The server's rules for the names of a new account.
library;

final _username = RegExp(r'^[a-z0-9_]{3,24}$');

const maxDisplayNameLength = 50;

/// Lowercase letters, digits and underscore, 3 to 24 characters.
bool isWellFormedUsername(String username) {
  return _username.hasMatch(username);
}

enum DisplayNameProblem { missing, tooLong }

/// Null when [name] can be a display name. Counts code points, as the server
/// does.
DisplayNameProblem? checkDisplayName(String name) {
  if (name.isEmpty) {
    return DisplayNameProblem.missing;
  }
  if (name.runes.length > maxDisplayNameLength) {
    return DisplayNameProblem.tooLong;
  }
  return null;
}

/// The server refuses a longer phone number.
const maxPhoneLength = 32;
