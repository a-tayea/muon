import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muon/data/crypto/key_service.dart';
import 'package:muon/data/local/app_database.dart';
import 'package:muon/data/local/open_app_database.dart';
import 'package:muon/data/repositories/drift_my_account_repository.dart';
import 'package:muon/domain/use_cases/create_account.dart';
import 'package:muon/domain/use_cases/top_up_key_packages.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/memory_key_store.dart';

/// M2-04: private keys exist only in the encrypted databases.
void main() {
  late Directory dir;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('muon_key_storage_');
  });

  tearDown(() async {
    if (dir.existsSync()) {
      await dir.delete(recursive: true);
    }
  });

  test('a new account leaves no private key outside the encrypted databases', () async {
    final logs = <String>[];
    final original = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) {
      logs.add(message ?? '');
    };
    addTearDown(() => debugPrint = original);

    final appPath = '${dir.path}${Platform.pathSeparator}app.db';
    final keysPath = '${dir.path}${Platform.pathSeparator}keys.db';
    final appKeys = MemoryKeyStore();
    final database = await openEncryptedAppDatabase(
      path: appPath,
      keyStore: appKeys,
    );
    final keyService = MlsKeyService(
      dbPath: keysPath,
      keyStore: MemoryKeyStore(),
    );
    final server = FakeAccountRepository();
    final myAccount = DriftMyAccountRepository(database);
    final createAccount = CreateAccount(
      accounts: server,
      myAccount: myAccount,
      keys: keyService,
      topUpKeyPackages: TopUpKeyPackages(
        accounts: server,
        myAccount: myAccount,
        keys: keyService,
      ),
    );

    await createAccount(
      username: 'ahmed',
      displayName: 'Ahmed',
      timeZone: 'Africa/Cairo',
      appVersion: '1.0.0',
    );

    final keys = (await myAccount.readKeys())!;
    final uuidVersion7 = RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-7[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
    );
    expect((await myAccount.read())!.deviceId, matches(uuidVersion7));

    // Only public parts were sent.
    final sent = [
      server.identityPublicKey!,
      ...server.published.single.singleUse,
      server.published.single.lastResort!,
    ];
    expect(server.published.single.singleUse, hasLength(20));
    for (final bytes in sent) {
      expect(_contains(bytes, keys.identityPrivateKey), isFalse);
      expect(_contains(bytes, keys.circleDataKey), isFalse);
    }

    await keyService.close();
    await database.close();

    final files = dir.listSync(recursive: true).whereType<File>().toList();
    expect(files.map((file) => file.path), containsAll([appPath, keysPath]));
    for (final file in files) {
      final bytes = await file.readAsBytes();
      final text = latin1.decode(bytes);
      expect(
        text.startsWith('SQLite format 3'),
        isFalse,
        reason: '${file.path} is not encrypted',
      );
      for (final secret in [keys.identityPrivateKey, keys.circleDataKey]) {
        expect(_contains(bytes, secret), isFalse, reason: file.path);
        expect(text.contains(base64Encode(secret)), isFalse, reason: file.path);
        expect(text.contains(_hex(secret)), isFalse, reason: file.path);
      }
    }
    final logged = logs.join('\n');
    for (final secret in [keys.identityPrivateKey, keys.circleDataKey]) {
      expect(logged.contains(base64Encode(secret)), isFalse);
      expect(logged.contains(_hex(secret)), isFalse);
    }

    // The keys are still there after reopening the encrypted database.
    final AppDatabase reopened = await openEncryptedAppDatabase(
      path: appPath,
      keyStore: appKeys,
    );
    expect(await DriftMyAccountRepository(reopened).readKeys(), keys);
    await reopened.close();
  });
}

String _hex(List<int> bytes) {
  return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}

bool _contains(List<int> haystack, List<int> needle) {
  for (var i = 0; i <= haystack.length - needle.length; i++) {
    var j = 0;
    while (j < needle.length && haystack[i + j] == needle[j]) {
      j++;
    }
    if (j == needle.length) {
      return true;
    }
  }
  return false;
}
