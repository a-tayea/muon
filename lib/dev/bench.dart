import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:muon/data/crypto/memory_member.dart';
import 'package:muon/domain/interfaces/key_service.dart';

class Bench {
  Bench({
    required this.keys,
    required this.serverFile,
  });

  final KeyService keys;
  final File serverFile;

  MemoryMember? _sender;
  Uint8List? _groupId;
  final _waiting = <Uint8List>[];
  int openedCount = 0;
  int appKeyOpens = 0;
  int handlerKeyOpens = 0;

  int get waitingCount => _waiting.length;

  String get keyOpenLog =>
      'keys opened: app=$appKeyOpens handler=$handlerKeyOpens';

  Future<void> start() async {
    await keys.open();
    appKeyOpens++;
    if (serverFile.existsSync()) {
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

  Future<void> _createPeopleAndOneMessage() async {
    final sender = await MemoryMember.create('sender');
    _sender = sender;
    final groupId = await sender.createGroup();
    _groupId = groupId;
    final keyPackage = await keys.createKeyPackage();
    final welcome = await sender.addMember(
      groupId: groupId,
      keyPackageBytes: keyPackage,
    );
    await keys.joinGroup(welcome);
    _waiting.add(
      await sender.encrypt(groupId: groupId, message: utf8.encode('waiting')),
    );
    await _saveServer();
  }

  void _loadServer() {
    final json = jsonDecode(serverFile.readAsStringSync()) as Map<String, dynamic>;
    _groupId = Uint8List.fromList(base64Decode(json['groupId'] as String));
    openedCount = json['openedCount'] as int? ?? 0;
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
        'waiting': [for (final message in _waiting) base64Encode(message)],
      }),
      flush: true,
    );
  }
}
