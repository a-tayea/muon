import 'dart:io';
import 'dart:typed_data';

import 'package:muon/domain/interfaces/photos.dart';
import 'package:path_provider/path_provider.dart';

/// Photos in the app's permanent private folder, which is not backed up.
class AppPhotoFiles implements PhotoFiles {
  const AppPhotoFiles();

  @override
  Future<String> save(String name, Uint8List bytes) async {
    final root = await getApplicationSupportDirectory();
    final separator = Platform.pathSeparator;
    final folder = Directory('${root.path}${separator}photos');
    await folder.create(recursive: true);
    final path = '${folder.path}$separator$name';
    await File(path).writeAsBytes(bytes, flush: true);
    return path;
  }

  @override
  Future<void> delete(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
