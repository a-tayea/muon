/// The longest bio the server accepts. It counts code points, not the letters
/// as they look, so one emoji may count for several.
const maxBioLength = 200;

/// [text], cut to what the server accepts.
String limitBio(String text) {
  return String.fromCharCodes(text.runes.take(maxBioLength));
}
