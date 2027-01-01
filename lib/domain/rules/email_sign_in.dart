/// Digits in an emailed sign-in code (R-ACC-7).
const emailCodeLength = 6;

/// Wait before the same address can be sent another code. Supabase Auth
/// refuses earlier requests.
const emailCodeWait = Duration(seconds: 60);

/// Catches typing mistakes only. The server decides what an address is.
bool isPlausibleEmail(String email) => _plausibleEmail.hasMatch(email);

final _plausibleEmail = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
