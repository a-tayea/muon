import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

/// Serializes first-open work for one database path.
///
/// Dart's [RandomAccessFile.lock] is enough on Windows, where locks belong to
/// the file handle. On Linux and Android those locks belong to the whole
/// process, so two opens in the same process would both enter. POSIX [flock]
/// belongs to the open file description and excludes other isolates too.
Future<T> withAppDatabaseOpenLock<T>(
  String dbPath,
  Future<T> Function() action,
) {
  return _withIsolateOpenLock(dbPath, () => _withOsOpenLock(dbPath, action));
}

final Map<String, Completer<void>> _isolateOpenChains =
    <String, Completer<void>>{};

Future<T> _withIsolateOpenLock<T>(
  String dbPath,
  Future<T> Function() action,
) async {
  final previous = _isolateOpenChains[dbPath]?.future ?? Future<void>.value();
  final done = Completer<void>();
  _isolateOpenChains[dbPath] = done;
  try {
    await previous;
    return await action();
  } finally {
    done.complete();
    if (identical(_isolateOpenChains[dbPath], done)) {
      _isolateOpenChains.remove(dbPath);
    }
  }
}

Future<T> _withOsOpenLock<T>(
  String dbPath,
  Future<T> Function() action,
) async {
  final lockPath = '$dbPath.lock';
  await File(lockPath).parent.create(recursive: true);
  if (Platform.isWindows) {
    return _withWindowsFileLock(lockPath, action);
  }
  return _withPosixFlock(lockPath, action);
}

Future<T> _withWindowsFileLock<T>(
  String lockPath,
  Future<T> Function() action,
) async {
  final raf = await File(lockPath).open(mode: FileMode.write);
  try {
    await _lockExclusive(raf);
    return await action();
  } finally {
    try {
      await raf.unlock();
    } on FileSystemException {
      // Unlock can fail if the process is already tearing the file down.
    }
    await raf.close();
  }
}

Future<void> _lockExclusive(RandomAccessFile raf) async {
  final deadline = DateTime.now().add(const Duration(seconds: 15));
  while (true) {
    try {
      await raf.lock(FileLock.exclusive);
      return;
    } on FileSystemException {
      if (DateTime.now().isAfter(deadline)) {
        rethrow;
      }
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
  }
}

const _lockEx = 2;
const _lockNb = 4;
const _lockUn = 8;
const _oRdwr = 2;
const _linuxOCreat = 64;
const _darwinOCreat = 0x200;
const _lockFileMode = 420; // 0644

Future<T> _withPosixFlock<T>(
  String lockPath,
  Future<T> Function() action,
) async {
  final fd = _posixOpen(lockPath);
  try {
    await _flockExclusive(fd, lockPath);
    return await action();
  } finally {
    _posixFlock(fd, _lockUn);
    _posixClose(fd);
  }
}

int _posixOpen(String path) {
  final nativePath = _cString(path);
  try {
    final flags = _oRdwr | _oCreat;
    final fd = _posixOpenFn(nativePath, flags, _lockFileMode);
    if (fd < 0) {
      throw FileSystemException('open lock file failed', path);
    }
    return fd;
  } finally {
    _free(nativePath.cast());
  }
}

int get _oCreat {
  if (Platform.isMacOS || Platform.isIOS) {
    return _darwinOCreat;
  }
  return _linuxOCreat;
}

Future<void> _flockExclusive(int fd, String lockPath) async {
  final deadline = DateTime.now().add(const Duration(seconds: 15));
  while (true) {
    if (_posixFlock(fd, _lockEx | _lockNb) == 0) {
      return;
    }
    if (DateTime.now().isAfter(deadline)) {
      throw FileSystemException('lock failed', lockPath);
    }
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

Pointer<Uint8> _cString(String value) {
  final bytes = utf8.encode(value);
  final pointer = _malloc(bytes.length + 1).cast<Uint8>();
  pointer.asTypedList(bytes.length + 1)
    ..setAll(0, bytes)
    ..[bytes.length] = 0;
  return pointer;
}

final class _PosixLibc {
  _PosixLibc() : _lib = DynamicLibrary.process();

  final DynamicLibrary _lib;

  late final Pointer<Void> Function(int) malloc = _lib.lookupFunction<
    Pointer<Void> Function(IntPtr),
    Pointer<Void> Function(int)
  >('malloc');

  late final void Function(Pointer<Void>) free = _lib.lookupFunction<
    Void Function(Pointer<Void>),
    void Function(Pointer<Void>)
  >('free');

  late final int Function(Pointer<Uint8>, int, int) open = _lib.lookupFunction<
    Int32 Function(Pointer<Uint8>, Int32, Int32),
    int Function(Pointer<Uint8>, int, int)
  >('open');

  late final int Function(int, int) flock = _lib.lookupFunction<
    Int32 Function(Int32, Int32),
    int Function(int, int)
  >('flock');

  late final int Function(int) close = _lib.lookupFunction<
    Int32 Function(Int32),
    int Function(int)
  >('close');
}

_PosixLibc? _posixLibc;

_PosixLibc get _libc => _posixLibc ??= _PosixLibc();

Pointer<Void> Function(int) get _malloc => _libc.malloc;
void Function(Pointer<Void>) get _free => _libc.free;
int Function(Pointer<Uint8>, int, int) get _posixOpenFn => _libc.open;
int Function(int, int) get _posixFlock => _libc.flock;
int Function(int) get _posixClose => _libc.close;
