import 'dart:io';

/// Exact filenames in the Flutter 3.47.5 material_fonts archive.
const robotoSdkFontFiles = <String>[
  'Roboto-Regular.ttf',
  'Roboto-Medium.ttf',
  'Roboto-Bold.ttf',
];

Directory? materialFontsDirectory() {
  final env = Platform.environment['FLUTTER_ROOT'];
  if (env != null) {
    final fromEnv = Directory('$env/bin/cache/artifacts/material_fonts');
    if (fromEnv.existsSync()) {
      return fromEnv;
    }
  }

  var dir = File(Platform.resolvedExecutable).parent;
  for (var i = 0; i < 8; i++) {
    final fromBin = Directory('${dir.path}/bin/cache/artifacts/material_fonts');
    if (fromBin.existsSync()) {
      return fromBin;
    }
    final fromCache = Directory('${dir.path}/cache/artifacts/material_fonts');
    if (fromCache.existsSync()) {
      return fromCache;
    }
    dir = dir.parent;
  }
  return null;
}

/// Opens the SDK font, including a Windows cache that stored the same bytes
/// under a lowercase name.
File robotoSdkFontFile(Directory dir, String sdkName) {
  final exact = File('${dir.path}/$sdkName');
  if (exact.existsSync()) {
    return exact;
  }
  final wanted = sdkName.toLowerCase();
  for (final entity in dir.listSync()) {
    if (entity is File && entity.uri.pathSegments.last.toLowerCase() == wanted) {
      return entity;
    }
  }
  return exact;
}
