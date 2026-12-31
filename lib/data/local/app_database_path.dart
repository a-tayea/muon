import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Permanent private folder, same place as the key database. Never a cache.
Future<String> appDatabasePath() async {
  final dir = await getApplicationSupportDirectory();
  return '${dir.path}${Platform.pathSeparator}app.db';
}
