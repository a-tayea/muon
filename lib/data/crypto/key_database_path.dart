import 'dart:io';

import 'package:path_provider/path_provider.dart';

Future<String> keyDatabasePath() async {
  final dir = await getApplicationSupportDirectory();
  return '${dir.path}${Platform.pathSeparator}keys.db';
}
