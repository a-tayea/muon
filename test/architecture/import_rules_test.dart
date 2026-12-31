import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('lib/ imports follow architecture section 3', () {
    final violations = <String>[];
    final dartFiles = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'))
        .toList();
    final paths = dartFiles.map((file) => _normalize(file.path)).toList();

    expect(paths, isNotEmpty);
    expect(paths, contains('lib/main.dart'));

    for (final file in dartFiles) {
      final path = _normalize(file.path);
      violations.addAll(_checkSource(path, file.readAsStringSync()));
    }

    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('a Drift import in features/ is a violation', () {
    const path = 'lib/features/chat/chat_screen.dart';
    const source = "import 'package:drift/drift.dart';\n";

    final violations = _checkSource(path, source);

    expect(violations, isNotEmpty);
    expect(violations.join('\n'), contains('drift'));
    expect(
      File(path).existsSync(),
      isFalse,
      reason: 'the synthetic case must not leave a real file in lib/',
    );
  });

  test('export and part directives are checked too', () {
    expect(
      _checkSource(
        'lib/domain/entities/mode.dart',
        "export 'package:flutter/material.dart';\n",
      ),
      isNotEmpty,
    );
    expect(
      _checkSource(
        'lib/features/home/home_screen.dart',
        "part '../../data/local/app_database.dart';\n",
      ),
      isNotEmpty,
    );
  });

  test('one feature cannot import another feature', () {
    expect(
      _checkSource(
        'lib/features/chat/chat_screen.dart',
        "import 'package:muon/features/circles/circles_screen.dart';\n",
      ),
      isNotEmpty,
    );
  });

  test('design may import domain/entities and nothing else from domain', () {
    expect(
      _checkSource(
        'lib/design/mode_label.dart',
        "import 'package:muon/domain/entities/mode.dart';\n",
      ),
      isEmpty,
    );
    expect(
      _checkSource(
        'lib/design/mode_label.dart',
        "import 'package:muon/domain/rules/mode_calculation.dart';\n",
      ),
      isNotEmpty,
    );
  });

  test('nothing outside app may import app', () {
    expect(
      _checkSource(
        'lib/features/home/home_screen.dart',
        "import 'package:muon/app/routes.dart';\n",
      ),
      isNotEmpty,
    );
    expect(
      _checkSource(
        'lib/main.dart',
        "import 'package:muon/app/start_up.dart';\n",
      ),
      isEmpty,
    );
  });

  test('domain may import only the allowed packages', () {
    expect(
      _checkSource(
        'lib/domain/entities/mode.dart',
        "import 'package:uuid/uuid.dart';\n",
      ),
      isEmpty,
    );
    expect(
      _checkSource(
        'lib/domain/entities/mode.dart',
        "import 'package:flutter/foundation.dart';\n",
      ),
      isNotEmpty,
    );
  });

  test('directives on the same line are still checked', () {
    expect(
      _checkSource(
        'lib/features/chat/chat_screen.dart',
        "library chat; import 'package:drift/drift.dart';\n",
      ),
      isNotEmpty,
    );
  });

  test('import text inside a string is not a directive', () {
    expect(
      _checkSource(
        'lib/domain/entities/mode.dart',
        "const sample = '''\nimport 'package:flutter/material.dart';\n''';\n",
      ),
      isEmpty,
    );
  });

  test('features must never import Supabase client packages', () {
    expect(
      _checkSource(
        'lib/features/chat/chat_screen.dart',
        "import 'package:supabase_flutter/supabase_flutter.dart';\n",
      ),
      isNotEmpty,
    );
    expect(
      _checkSource(
        'lib/features/chat/chat_screen.dart',
        "import 'package:postgrest/postgrest.dart';\n",
      ),
      isNotEmpty,
    );
  });

  test('a bare package:muon import is a violation', () {
    expect(
      _checkSource(
        'lib/domain/entities/mode.dart',
        "import 'package:muon';\n",
      ),
      isNotEmpty,
    );
  });
}

List<String> _checkSource(String fromPath, String source) {
  final from = _normalize(fromPath);
  final violations = <String>[];
  for (final uri in _directiveUris(source)) {
    final violation = _checkDirective(from, uri);
    if (violation != null) {
      violations.add('$from imports $uri: $violation');
    }
  }
  return violations;
}

String? _checkDirective(String fromPath, String uri) {
  final fromLayer = _layerOf(fromPath);
  if (fromLayer == null) {
    return 'file is outside the architecture folders';
  }

  if (uri.startsWith('dart:')) {
    return null;
  }

  if (uri.startsWith('package:')) {
    final package = uri.substring('package:'.length).split('/').first;
    if (package == 'muon') {
      const prefix = 'package:muon/';
      if (!uri.startsWith(prefix) || uri.length == prefix.length) {
        return 'invalid project import';
      }
      final targetPath = 'lib/${uri.substring(prefix.length)}';
      return _checkProjectImport(fromPath, fromLayer, targetPath);
    }
    return _checkPackageImport(fromLayer, package);
  }

  final targetPath = _resolveRelative(fromPath, uri);
  if (!targetPath.startsWith('lib/')) {
    return 'import leaves lib/';
  }
  return _checkProjectImport(fromPath, fromLayer, targetPath);
}

String? _checkPackageImport(_Layer fromLayer, String package) {
  switch (fromLayer) {
    case _Layer.domain:
      if (_domainPackages.contains(package)) {
        return null;
      }
      return 'domain may import only Dart and ${_domainPackages.join(', ')}';
    case _Layer.design:
      if (package == 'flutter') {
        return null;
      }
      return 'design may import only Flutter and domain/entities';
    case _Layer.di:
      if (_riverpodPackages.contains(package)) {
        return null;
      }
      return 'di may import only domain and Riverpod';
    case _Layer.features:
      if (_isForbiddenFeaturePackage(package)) {
        return 'features must never import Supabase, Drift, openmls or Google sign-in';
      }
      return null;
    case _Layer.data:
    case _Layer.platform:
    case _Layer.app:
    case _Layer.main:
      return null;
  }
}

String? _checkProjectImport(
  String fromPath,
  _Layer fromLayer,
  String targetPath,
) {
  final targetLayer = _layerOf(targetPath);
  if (targetLayer == null) {
    return 'target is outside the architecture folders';
  }

  if (targetLayer == _Layer.app &&
      fromLayer != _Layer.app &&
      fromLayer != _Layer.main) {
    return 'nothing may import app';
  }

  switch (fromLayer) {
    case _Layer.domain:
      if (targetLayer == _Layer.domain) {
        return null;
      }
      return 'domain must never import another layer';
    case _Layer.data:
      if (targetLayer == _Layer.data || targetLayer == _Layer.domain) {
        return null;
      }
      return 'data may import only domain';
    case _Layer.platform:
      if (targetLayer == _Layer.platform || targetLayer == _Layer.domain) {
        return null;
      }
      return 'platform may import only domain';
    case _Layer.features:
      if (targetLayer == _Layer.domain ||
          targetLayer == _Layer.design ||
          targetLayer == _Layer.di) {
        return null;
      }
      if (targetLayer == _Layer.features) {
        final fromFeature = _featureOf(fromPath);
        final targetFeature = _featureOf(targetPath);
        if (fromFeature != null && fromFeature == targetFeature) {
          return null;
        }
        return 'one feature never imports another feature';
      }
      return 'features may import only domain, design and di';
    case _Layer.design:
      if (targetLayer == _Layer.design) {
        return null;
      }
      if (_isDomainEntities(targetPath)) {
        return null;
      }
      return 'design may import only Flutter and domain/entities';
    case _Layer.di:
      if (targetLayer == _Layer.di || targetLayer == _Layer.domain) {
        return null;
      }
      return 'di may import only domain and Riverpod';
    case _Layer.app:
    case _Layer.main:
      return null;
  }
}

List<String> _directiveUris(String source) {
  final uris = <String>[];
  var i = 0;
  while (i < source.length) {
    i = _skipWhitespaceAndComments(source, i);
    if (i >= source.length) {
      break;
    }

    final stringEnd = _skipString(source, i);
    if (stringEnd != null) {
      i = stringEnd;
      continue;
    }

    if (_directiveKeywordAt(source, i) != null) {
      final parsed = _readDirective(source, i);
      uris.addAll(parsed.uris);
      i = parsed.end;
      continue;
    }

    i++;
  }
  return uris;
}

int _skipWhitespaceAndComments(String source, int start) {
  var i = start;
  while (i < source.length) {
    final char = source[i];
    final next = i + 1 < source.length ? source[i + 1] : '';
    if (char == ' ' || char == '\t' || char == '\n' || char == '\r') {
      i++;
      continue;
    }
    if (char == '/' && next == '/') {
      i += 2;
      while (i < source.length && source[i] != '\n') {
        i++;
      }
      continue;
    }
    if (char == '/' && next == '*') {
      i += 2;
      while (i + 1 < source.length &&
          !(source[i] == '*' && source[i + 1] == '/')) {
        i++;
      }
      i = i + 2 <= source.length ? i + 2 : source.length;
      continue;
    }
    break;
  }
  return i;
}

int? _skipString(String source, int start) {
  var i = start;
  var raw = false;
  if ((source[i] == 'r' || source[i] == 'R') &&
      i + 1 < source.length &&
      (source[i + 1] == "'" || source[i + 1] == '"')) {
    raw = true;
    i++;
  }
  if (i >= source.length || (source[i] != "'" && source[i] != '"')) {
    return null;
  }

  final quote = source[i];
  final triple = i + 2 < source.length &&
      source[i + 1] == quote &&
      source[i + 2] == quote;
  final closer = triple ? '$quote$quote$quote' : quote;
  i += closer.length;
  while (i < source.length) {
    if (!raw && source[i] == r'\') {
      i += i + 1 < source.length ? 2 : 1;
      continue;
    }
    if (source.startsWith(closer, i)) {
      return i + closer.length;
    }
    i++;
  }
  return source.length;
}

String? _directiveKeywordAt(String source, int start) {
  if (start > 0 && _isIdentifierChar(source[start - 1])) {
    return null;
  }
  for (final keyword in const ['import', 'export', 'part']) {
    final end = start + keyword.length;
    if (source.startsWith(keyword, start) &&
        (end == source.length || !_isIdentifierChar(source[end]))) {
      return keyword;
    }
  }
  return null;
}

({List<String> uris, int end}) _readDirective(String source, int start) {
  final uris = <String>[];
  var i = start;
  while (i < source.length) {
    i = _skipWhitespaceAndComments(source, i);
    if (i >= source.length) {
      break;
    }
    if (source[i] == ';') {
      return (uris: uris, end: i + 1);
    }
    final stringStart = i;
    final stringEnd = _skipString(source, i);
    if (stringEnd != null) {
      uris.add(_stringValue(source, stringStart, stringEnd));
      i = stringEnd;
      continue;
    }
    i++;
  }
  return (uris: uris, end: source.length);
}

String _stringValue(String source, int start, int end) {
  var i = start;
  if (source[i] == 'r' || source[i] == 'R') {
    i++;
  }
  final quote = source[i];
  final triple = i + 2 < end && source[i + 1] == quote && source[i + 2] == quote;
  final opener = triple ? 3 : 1;
  final closer = triple ? 3 : 1;
  return source.substring(i + opener, end - closer);
}

bool _isIdentifierChar(String char) {
  final code = char.codeUnitAt(0);
  return (code >= 65 && code <= 90) ||
      (code >= 97 && code <= 122) ||
      (code >= 48 && code <= 57) ||
      char == '_' ||
      char == r'$';
}

_Layer? _layerOf(String path) {
  final normalized = _normalize(path);
  if (normalized == 'lib/main.dart') {
    return _Layer.main;
  }
  if (normalized.startsWith('lib/app/')) {
    return _Layer.app;
  }
  if (normalized.startsWith('lib/di/')) {
    return _Layer.di;
  }
  if (normalized.startsWith('lib/design/')) {
    return _Layer.design;
  }
  if (normalized.startsWith('lib/domain/')) {
    return _Layer.domain;
  }
  if (normalized.startsWith('lib/data/')) {
    return _Layer.data;
  }
  if (normalized.startsWith('lib/platform/')) {
    return _Layer.platform;
  }
  if (normalized.startsWith('lib/features/')) {
    return _Layer.features;
  }
  return null;
}

String? _featureOf(String path) {
  final parts = _normalize(path).split('/');
  if (parts.length >= 3 && parts[0] == 'lib' && parts[1] == 'features') {
    return parts[2];
  }
  return null;
}

bool _isDomainEntities(String path) {
  final normalized = _normalize(path);
  return normalized.startsWith('lib/domain/entities/');
}

bool _isForbiddenFeaturePackage(String package) {
  return package == 'drift' ||
      package == 'drift_flutter' ||
      package == 'openmls' ||
      _supabasePackages.contains(package) ||
      package.startsWith('supabase_') ||
      package == 'google_sign_in' ||
      package.startsWith('google_sign_in_');
}

String _resolveRelative(String fromPath, String uri) {
  final parts = _normalize(fromPath).split('/')..removeLast();
  for (final segment in uri.split('/')) {
    if (segment.isEmpty || segment == '.') {
      continue;
    }
    if (segment == '..') {
      if (parts.isNotEmpty) {
        parts.removeLast();
      }
      continue;
    }
    parts.add(segment);
  }
  return parts.join('/');
}

String _normalize(String path) => path.replaceAll('\\', '/');

enum _Layer { domain, data, platform, features, design, di, app, main }

const _domainPackages = {'timezone', 'uuid', 'collection', 'meta'};
const _riverpodPackages = {'riverpod', 'flutter_riverpod'};
const _supabasePackages = {
  'supabase',
  'supabase_flutter',
  'postgrest',
  'gotrue',
  'realtime_client',
  'storage_client',
  'functions_client',
};
