import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:muon/data/crypto/memory_member.dart';
import 'package:muon/domain/interfaces/key_service.dart';
import 'package:muon/domain/interfaces/wrapped_database_key_store.dart';

class Bench {
  Bench({
    required this.keys,
    required this.serverFile,
    this.senderStore,
  });

  final KeyService keys;
  final File serverFile;
  final WrappedDatabaseKeyStore? senderStore;

  MemoryMember? _sender;
  Uint8List? _groupId;
  final _waiting = <Uint8List>[];
  int openedCount = 0;
  int appKeyOpens = 0;
  int handlerKeyOpens = 0;

  int get waitingCount => _waiting.length;

  String get keyOpenLog =>
      'keys opened: app=$appKeyOpens handler=$handlerKeyOpens';

  String get _dir => serverFile.parent.path;

  String get _senderDbPath => '$_dir${Platform.pathSeparator}sender.db';

  File get delayFile => File('$_dir${Platform.pathSeparator}sync_delay.txt');

  Future<void> start() async {
    await keys.open();
    appKeyOpens++;
    if (serverFile.existsSync() && await _restoreSender()) {
      _loadServer();
      return;
    }
    await _createPeopleAndOneMessage();
  }

  Future<void> loadExisting() async {
    if (serverFile.existsSync()) {
      _loadServer();
    }
  }

  Future<void> stop() async {
    await _sender?.close();
    _sender = null;
    await keys.close();
  }

  Future<int> receiveNow() async {
    if (_waiting.isEmpty || _groupId == null) {
      return 0;
    }
    final message = _waiting.removeAt(0);
    try {
      await keys.openMessage(groupId: _groupId!, messageBytes: message);
      openedCount++;
      await _saveServer();
      return 1;
    } catch (_) {
      _waiting.insert(0, message);
      rethrow;
    }
  }

  Future<void> addWaitingMessage(String text) async {
    final sender = _sender;
    final groupId = _groupId;
    if (sender == null || groupId == null) {
      throw StateError('The bench has not created the two people yet.');
    }
    _waiting.add(await sender.encrypt(groupId: groupId, message: utf8.encode(text)));
    await _saveServer();
  }

  void blockMainThread(Duration duration) {
    final end = DateTime.now().add(duration);
    while (DateTime.now().isBefore(end)) {}
  }

  static const armBlockWait = Duration(seconds: 10);

  static Future<void> waitBeforeArmedBlock({
    Duration wait = armBlockWait,
    Future<void> Function(Duration duration)? waitFor,
  }) {
    return (waitFor ?? Future<void>.delayed)(wait);
  }

  Future<void> writeSyncDelay(Duration delay) async {
    syncDelaySeconds = delay.inSeconds;
    await delayFile.writeAsString('${delay.inSeconds}', flush: true);
  }

  int syncDelaySeconds = 0;

  Future<void> _createPeopleAndOneMessage() async {
    final senderKey = _randomKey();
    final sender = await MemoryMember.create(
      'sender',
      dbPath: _senderDbPath,
      encryptionKey: senderKey,
    );
    _sender = sender;
    await senderStore?.writeKey(_packSender(sender));
    final groupId = await sender.createGroup();
    _groupId = groupId;
    final keyPackage = await keys.createKeyPackage();
    final welcome = await sender.addMember(
      groupId: groupId,
      keyPackageBytes: keyPackage,
    );
    await keys.joinGroup(welcome);
    _waiting
      ..clear()
      ..add(
        await sender.encrypt(groupId: groupId, message: utf8.encode('waiting')),
      );
    openedCount = 0;
    await _saveServer();
  }

  Future<bool> _restoreSender() async {
    final store = senderStore;
    if (store == null || !File(_senderDbPath).existsSync()) {
      return false;
    }
    final packed = await store.readKey();
    if (packed == null) {
      return false;
    }
    final unpacked = _unpackSender(packed);
    if (unpacked == null) {
      return false;
    }
    _sender = await MemoryMember.restore(
      name: 'sender',
      dbPath: _senderDbPath,
      encryptionKey: unpacked.encryptionKey,
      signer: unpacked.signer,
      publicKey: unpacked.publicKey,
    );
    return true;
  }

  void _loadServer() {
    final json = jsonDecode(serverFile.readAsStringSync()) as Map<String, dynamic>;
    _groupId = Uint8List.fromList(base64Decode(json['groupId'] as String));
    openedCount = json['openedCount'] as int? ?? 0;
    handlerKeyOpens = json['handlerKeyOpens'] as int? ?? 0;
    _waiting
      ..clear()
      ..addAll(
        (json['waiting'] as List<dynamic>).map(
          (item) => Uint8List.fromList(base64Decode(item as String)),
        ),
      );
  }

  Future<void> _saveServer() async {
    await serverFile.writeAsString(
      jsonEncode({
        'groupId': base64Encode(_groupId!),
        'openedCount': openedCount,
        'handlerKeyOpens': handlerKeyOpens,
        'waiting': [for (final message in _waiting) base64Encode(message)],
      }),
      flush: true,
    );
  }

  static Future<void> recordHandlerOpen(File serverFile) async {
    if (!serverFile.existsSync()) {
      return;
    }
    final json = jsonDecode(serverFile.readAsStringSync()) as Map<String, dynamic>;
    json['handlerKeyOpens'] = (json['handlerKeyOpens'] as int? ?? 0) + 1;
    await serverFile.writeAsString(jsonEncode(json), flush: true);
  }
}

class _SenderSecrets {
  _SenderSecrets(this.encryptionKey, this.signer, this.publicKey);

  final Uint8List encryptionKey;
  final Uint8List signer;
  final Uint8List publicKey;
}

Uint8List _packSender(MemoryMember sender) {
  return Uint8List.fromList(
    utf8.encode(
      jsonEncode({
        'encryptionKey': base64Encode(sender.encryptionKey),
        'signer': base64Encode(sender.signer),
        'publicKey': base64Encode(sender.publicKey),
      }),
    ),
  );
}

_SenderSecrets? _unpackSender(Uint8List packed) {
  try {
    final json = jsonDecode(utf8.decode(packed)) as Map<String, dynamic>;
    return _SenderSecrets(
      Uint8List.fromList(base64Decode(json['encryptionKey'] as String)),
      Uint8List.fromList(base64Decode(json['signer'] as String)),
      Uint8List.fromList(base64Decode(json['publicKey'] as String)),
    );
  } catch (_) {
    return null;
  }
}

Uint8List _randomKey() {
  final random = Random.secure();
  return Uint8List.fromList(List<int>.generate(32, (_) => random.nextInt(256)));
}
