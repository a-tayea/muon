import 'dart:async';
import 'dart:convert';
import 'dart:io';

Map<String, Object?> pushPayload(String token) {
  return {
    'message': {
      'fid': token,
      'data': {'bench': '1'},
      'android': {'priority': 'HIGH'},
    },
  };
}

bool wantsArmed(List<String> args) => args.contains('--armed');

int countFrom(List<String> args) {
  for (var i = 0; i < args.length; i++) {
    if (args[i] == '--count' && i + 1 < args.length) {
      return int.tryParse(args[i + 1]) ?? 0;
    }
  }
  return 1;
}

String blockingLog() => 'blocking';

const benchDeviceId = '94639493';

List<String> adbLogcatClearArgs() => ['-s', benchDeviceId, 'logcat', '-c'];

List<String> adbLogcatWatchArgs() => [
  '-s',
  benchDeviceId,
  'logcat',
  '-s',
  'flutter:I',
];

Future<void> main(List<String> args) async {
  final token = await _tokenFrom(args);
  final count = countFrom(args);
  if (token == null || token.isEmpty || count < 1) {
    stderr.writeln(
      'Usage: dart run tool/send_push.dart --token <token>',
    );
    stderr.writeln(
      '   or: dart run tool/send_push.dart --token-file <path>',
    );
    stderr.writeln(
      'Add --armed to wait until the bench logs blocking, then send.',
    );
    stderr.writeln(
      'Add --count 5 to send five pushes after one sign-in.',
    );
    exitCode = 64;
    return;
  }

  final root = _repoRoot();
  final keyFile = File(
    '${root.path}${Platform.pathSeparator}secrets${Platform.pathSeparator}firebase${Platform.pathSeparator}fcm-service-account.json',
  );
  if (!keyFile.existsSync()) {
    stderr.writeln('Service account file is missing.');
    exitCode = 66;
    return;
  }

  final account = jsonDecode(await keyFile.readAsString()) as Map<String, dynamic>;
  final projectId = account['project_id'] as String?;
  final clientEmail = account['client_email'] as String?;
  final privateKey = account['private_key'] as String?;
  if (projectId == null || clientEmail == null || privateKey == null) {
    stderr.writeln('Service account file is incomplete.');
    exitCode = 65;
    return;
  }

  try {
    final accessToken = await _accessToken(
      clientEmail: clientEmail,
      privateKey: privateKey,
    );
    if (wantsArmed(args)) {
      stdout.writeln('armed');
      await waitForBlockingLog();
    }
    final client = HttpClient();
    for (var i = 0; i < count; i++) {
      final request = await client.postUrl(
        Uri.parse(
          'https://fcm.googleapis.com/v1/projects/$projectId/messages:send',
        ),
      );
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $accessToken');
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode(pushPayload(token)));
      final response = await request.close();
      await response.drain<void>();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        client.close();
        stderr.writeln('send failed: ${response.statusCode}');
        exitCode = 1;
        return;
      }
      stdout.writeln('sent');
    }
    client.close();
  } catch (_) {
    stderr.writeln('send failed');
    exitCode = 1;
  }
}

Future<void> waitForBlockingLog({
  Duration timeout = const Duration(seconds: 60),
}) async {
  final clear = await Process.run('adb', adbLogcatClearArgs());
  if (clear.exitCode != 0) {
    throw StateError('adb logcat failed');
  }
  final process = await Process.start('adb', adbLogcatWatchArgs());
  final found = Completer<void>();
  final sub = process.stdout
      .transform(utf8.decoder)
      .transform(const LineSplitter())
      .listen((line) {
        if (line.contains(blockingLog()) && !found.isCompleted) {
          found.complete();
        }
      });
  try {
    await found.future.timeout(timeout);
  } finally {
    await sub.cancel();
    process.kill();
  }
}

Future<String?> _tokenFrom(List<String> args) async {
  for (var i = 0; i < args.length; i++) {
    if (args[i] == '--token' && i + 1 < args.length) {
      return args[i + 1];
    }
    if (args[i] == '--token-file' && i + 1 < args.length) {
      return (await File(args[i + 1]).readAsString()).trim();
    }
  }
  return null;
}

Directory _repoRoot() {
  var dir = Directory.current;
  while (true) {
    final pubspec = File('${dir.path}${Platform.pathSeparator}pubspec.yaml');
    if (pubspec.existsSync()) {
      return dir;
    }
    final parent = dir.parent;
    if (parent.path == dir.path) {
      return Directory.current;
    }
    dir = parent;
  }
}

Future<String> _accessToken({
  required String clientEmail,
  required String privateKey,
}) async {
  final now = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
  final header = _b64(utf8.encode(jsonEncode({'alg': 'RS256', 'typ': 'JWT'})));
  final claims = _b64(
    utf8.encode(
      jsonEncode({
        'iss': clientEmail,
        'scope': 'https://www.googleapis.com/auth/firebase.messaging',
        'aud': 'https://oauth2.googleapis.com/token',
        'iat': now,
        'exp': now + 3600,
      }),
    ),
  );
  final unsigned = '$header.$claims';
  final signature = await _sign(unsigned, privateKey);
  final jwt = '$unsigned.$signature';

  final client = HttpClient();
  final request = await client.postUrl(
    Uri.parse('https://oauth2.googleapis.com/token'),
  );
  request.headers.contentType = ContentType(
    'application',
    'x-www-form-urlencoded',
  );
  request.write(
    'grant_type=${Uri.encodeQueryComponent('urn:ietf:params:oauth:grant-type:jwt-bearer')}&assertion=${Uri.encodeQueryComponent(jwt)}',
  );
  final response = await request.close();
  final body = await utf8.decodeStream(response);
  client.close();
  if (response.statusCode < 200 || response.statusCode >= 300) {
    throw StateError('token exchange failed');
  }
  final json = jsonDecode(body) as Map<String, dynamic>;
  final accessToken = json['access_token'] as String?;
  if (accessToken == null || accessToken.isEmpty) {
    throw StateError('token exchange failed');
  }
  return accessToken;
}

Future<String> _sign(String unsigned, String privateKey) async {
  final dir = await Directory.systemTemp.createTemp('muon_fcm_');
  final keyFile = File('${dir.path}${Platform.pathSeparator}key.pem');
  final dataFile = File('${dir.path}${Platform.pathSeparator}data.txt');
  final sigFile = File('${dir.path}${Platform.pathSeparator}sig.bin');
  try {
    await keyFile.writeAsString(privateKey);
    await dataFile.writeAsString(unsigned);
    final result = await Process.run('openssl', [
      'dgst',
      '-sha256',
      '-sign',
      keyFile.path,
      '-out',
      sigFile.path,
      dataFile.path,
    ]);
    if (result.exitCode != 0) {
      throw StateError('sign failed');
    }
    return _b64(await sigFile.readAsBytes());
  } finally {
    if (dir.existsSync()) {
      await dir.delete(recursive: true);
    }
  }
}

String _b64(List<int> bytes) {
  return base64UrlEncode(bytes).replaceAll('=', '');
}
