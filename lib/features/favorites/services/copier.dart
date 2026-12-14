import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/favorites/domain/manifest.dart';
import 'package:fluxer_app/features/favorites/utils/files.dart';
import 'package:path/path.dart' as p;

const int _kConcurrency = 2;
const int _kMaxAttempts = 3;
const int _kWindowsPathLimit = 240;
const String _kPartialFolder = '.partial';
final RegExp _kDayFolder = RegExp(r'^\d{4}-\d{2}-\d{2}$');

enum FavoritesCopierState { off, copying, idle, paused, offline, error }

enum FavoritesCopiesError {
  diskFull,
  missingFolder,
  noPermission,
  otherAccount,
}

class FavoritesCopierConfig {
  const FavoritesCopierConfig({
    required this.accountId,
    required this.enabled,
    required this.folder,
    required this.createFolder,
    required this.paused,
  });

  final String accountId;
  final bool enabled;
  final String folder;
  final bool createFolder;
  final bool paused;
}

class FavoritesCopiesSyncItem {
  const FavoritesCopiesSyncItem({required this.item, this.fetchUrl});

  final FavoritesManifestItem item;
  final String? fetchUrl;
}

class FavoritesCopiesFile {
  const FavoritesCopiesFile({
    required this.data,
    required this.name,
    required this.contentType,
  });

  final Uint8List data;
  final String name;
  final String contentType;
}

class FavoritesCopierStatus {
  const FavoritesCopierStatus({
    this.state = FavoritesCopierState.off,
    this.error,
    this.folder,
    this.files = 0,
    this.bytes = 0,
    this.done = 0,
    this.total = 0,
    this.lastSyncedAt,
    this.localIds = const <String>{},
    this.failedIds = const <String>{},
  });

  final FavoritesCopierState state;
  final FavoritesCopiesError? error;
  final String? folder;
  final int files;
  final int bytes;
  final int done;
  final int total;
  final String? lastSyncedAt;
  final Set<String> localIds;
  final Set<String> failedIds;
}

typedef FavoritesCopierDownload =
    Future<void> Function(String url, String targetPath);

class _CopierStop implements Exception {
  const _CopierStop(this.code);

  final FavoritesCopiesError code;
}

int? _osCode(Object error) => error is FileSystemException
    ? error.osError?.errorCode
    : error is OSError
    ? error.errorCode
    : null;

FavoritesCopiesError? classifyCopierFsError(
  Object error, {
  required bool rootMissing,
  bool? windows,
}) {
  final int? code = _osCode(error);
  if (code == null) {
    return null;
  }
  if (windows ?? Platform.isWindows) {
    switch (code) {
      case 39:
      case 112:
        return FavoritesCopiesError.diskFull;
      case 5:
      case 19:
      case 32:
        return FavoritesCopiesError.noPermission;
      case 2:
      case 3:
      case 15:
      case 21:
      case 53:
      case 67:
        return rootMissing ? FavoritesCopiesError.missingFolder : null;
      default:
        return null;
    }
  }
  final bool mac = Platform.isMacOS || Platform.isIOS;
  if (code == 28 || code == (mac ? 69 : 122)) {
    return FavoritesCopiesError.diskFull;
  }
  if (code == 13 || code == 1 || code == 30) {
    return FavoritesCopiesError.noPermission;
  }
  if (code == 2 || code == 20 || code == 19 || code == 6) {
    return rootMissing ? FavoritesCopiesError.missingFolder : null;
  }
  return null;
}

bool isCopierNetworkError(Object error) {
  if (error is SocketException || error is HttpException) {
    return true;
  }
  if (error is! DioException || error.response != null) {
    return false;
  }
  return switch (error.type) {
    DioExceptionType.connectionError ||
    DioExceptionType.connectionTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.sendTimeout => true,
    DioExceptionType.unknown => error.error is SocketException,
    _ => false,
  };
}

String _safeSegment(String segment) {
  final String cleaned = stripControlCharacters(
    segment.replaceAll(RegExp(r'[<>:"/\\|?*]'), ' '),
  ).trim().replaceAll(RegExp(r'[. ]+$'), '');
  final String stem = cleaned.split('.').first;
  return cleaned.isEmpty || kFavoritesWindowsReserved.hasMatch(stem)
      ? '_${cleaned.isEmpty ? 'favorite' : cleaned}'
      : cleaned;
}

String? safeCopierRelativePath(String relative, String root, {bool? windows}) {
  if (relative.contains(r'\') || relative.split('/').contains('..')) {
    return null;
  }
  final List<String> parts = <String>[
    for (final String part in relative.split('/'))
      if (part.isNotEmpty && part != '.') part,
  ];
  if (parts.length < 2 || parts.first != 'files') {
    return null;
  }
  final List<String> segments = parts.map(_safeSegment).toList();
  String joined = segments.join('/');
  if (windows ?? Platform.isWindows) {
    final int budget = _kWindowsPathLimit - root.length - 1;
    if (joined.length > budget) {
      final String last = segments.last;
      final int dot = last.lastIndexOf('.');
      final String extension = dot > 0 ? last.substring(dot) : '';
      final String head = segments.sublist(0, segments.length - 1).join('/');
      final int room = budget - head.length - 1 - extension.length;
      if (room < 8) {
        return null;
      }
      final String stem = last.substring(0, dot > 0 ? dot : last.length);
      final String tail = stem.length > 6
          ? stem.substring(stem.length - 6)
          : stem;
      final int keep = min(room - 7, stem.length);
      segments[segments.length - 1] =
          '${stem.substring(0, keep).trimRight()}~$tail$extension';
      joined = segments.join('/');
    }
  }
  return joined;
}

String _day(DateTime now) =>
    '${now.year}-${now.month.toString().padLeft(2, '0')}-'
    '${now.day.toString().padLeft(2, '0')}';

typedef _StoredManifest = ({
  String? accountId,
  String? exportedAt,
  List<FavoritesManifestItem> items,
});

_StoredManifest? _parseStoredManifest(String raw) {
  final Object? decoded;
  try {
    decoded = jsonDecode(raw);
  } on FormatException {
    return null;
  }
  if (decoded is! Map ||
      decoded['format'] != kFavoritesArchiveFormat ||
      decoded['items'] is! List) {
    return null;
  }
  final Object? owner = decoded['account_id'];
  final Object? exportedAt = decoded['exported_at'];
  return (
    accountId: owner is String && owner.isNotEmpty ? owner : null,
    exportedAt: exportedAt is String ? exportedAt : null,
    items: <FavoritesManifestItem>[
      for (final Object? item in decoded['items']! as List<Object?>)
        if (item is Map && item['id'] is String)
          FavoritesManifestItem.fromJson(item.cast<String, Object?>()),
    ],
  );
}

Future<_StoredManifest?> _parseStoredManifestInBackground(String raw) =>
    Isolate.run(() => _parseStoredManifest(raw));

void _writeManifestSync({
  required String target,
  required String temporary,
  required List<FavoritesManifestItem> items,
  required String exportedAt,
  required String accountId,
}) {
  items.sort(compareManifestNewestFirst);
  final String json = const JsonEncoder.withIndent('\t').convert(
    favoritesManifestJson(
      items: items,
      exportedAt: exportedAt,
      accountId: accountId,
    ),
  );
  File(temporary).writeAsStringSync('$json\n', flush: true);
  File(temporary).renameSync(target);
}

Future<Set<String>> _existingIdsInBackground(Map<String, String> paths) =>
    Isolate.run(
      () => <String>{
        for (final MapEntry<String, String> entry in paths.entries)
          if (FileSystemEntity.isFileSync(entry.value)) entry.key,
      },
    );

Future<void> _writeManifestInBackground({
  required String target,
  required String temporary,
  required List<FavoritesManifestItem> items,
  required String exportedAt,
  required String accountId,
}) => Isolate.run(
  () => _writeManifestSync(
    target: target,
    temporary: temporary,
    items: items,
    exportedAt: exportedAt,
    accountId: accountId,
  ),
);

String _randomSuffix() {
  final Random random = Random();
  return List<String>.generate(
    12,
    (_) => random.nextInt(36).toRadixString(36),
  ).join();
}

class FavoritesCopier {
  FavoritesCopier({
    required this.onStatus,
    required this.download,
    this.manifestDelay = const Duration(seconds: 5),
    this.progressDelay = const Duration(milliseconds: 500),
    this.batchPause = const Duration(milliseconds: 250),
    this.offlineRetry = const Duration(seconds: 30),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final void Function(FavoritesCopierStatus status) onStatus;
  final FavoritesCopierDownload download;
  final Duration manifestDelay;
  final Duration progressDelay;
  final Duration batchPause;
  final Duration offlineRetry;
  final DateTime Function() _clock;

  FavoritesCopierConfig? _config;
  bool _online = true;
  FavoritesCopiesError? _error;
  final Map<String, FavoritesManifestItem> _manifest =
      <String, FavoritesManifestItem>{};
  String? _manifestAccount;
  String? _lastSyncedAt;
  Map<String, FavoritesCopiesSyncItem>? _desired;
  List<String> _queue = <String>[];
  final Set<String> _active = <String>{};
  final Map<String, int> _attempts = <String, int>{};
  final Set<String> _failed = <String>{};
  int _batchDone = 0;
  int _batchTotal = 0;
  int _generation = 0;
  Timer? _manifestTimer;
  Timer? _progressTimer;
  Timer? _offlineTimer;
  bool _pumping = false;
  bool _disposed = false;
  Future<void> _chain = Future<void>.value();
  Future<void>? _pumpFuture;

  Future<void> _enqueue(Future<void> Function() task) {
    return _chain = _chain.then((_) => _disposed ? null : task()).catchError((
      Object error,
      StackTrace stackTrace,
    ) {
      talker.error('[FavoritesCopier] Task failed', error, stackTrace);
    });
  }

  Future<void> idle() async {
    await _chain;
    await _pumpFuture;
    await _chain;
  }

  Future<void> configure(FavoritesCopierConfig config) =>
      _enqueue(() => _configure(config));

  Future<void> sync(List<FavoritesCopiesSyncItem> items) => _enqueue(() async {
    _desired = <String, FavoritesCopiesSyncItem>{
      for (final FavoritesCopiesSyncItem entry in items) entry.item.id: entry,
    };
    await _reconcile();
  });

  Future<void> setOnline(bool online) => _enqueue(() async {
    _online = online;
    if (online) {
      _startPump();
    }
    _emit();
  });

  Future<void> retry() => _enqueue(() async {
    _error = null;
    _attempts.clear();
    _failed.clear();
    final FavoritesCopierConfig? config = _config;
    if (config != null) {
      await _configure(config);
    }
  });

  String? _root() {
    final FavoritesCopierConfig? config = _config;
    return config != null && config.enabled ? config.folder : null;
  }

  Future<void> _configure(FavoritesCopierConfig config) async {
    final int generation = ++_generation;
    final FavoritesCopierConfig? previous = _config;
    await _flushManifest();
    _config = config;
    if (previous?.folder != config.folder ||
        previous?.accountId != config.accountId) {
      _manifest.clear();
      _manifestAccount = null;
      _lastSyncedAt = null;
      _desired = null;
      _attempts.clear();
      _failed.clear();
    }
    _queue = <String>[];
    _error = null;
    _batchDone = 0;
    _batchTotal = 0;
    if (!config.enabled) {
      _emit();
      return;
    }
    try {
      await _openFolder(config);
    } on Object catch (error) {
      if (generation != _generation) {
        return;
      }
      _error = error is _CopierStop
          ? error.code
          : classifyCopierFsError(error, rootMissing: true) ??
                FavoritesCopiesError.noPermission;
      _emit();
      return;
    }
    if (generation != _generation) {
      return;
    }
    if (!config.paused) {
      try {
        await _sweepRemoved();
      } on Object catch (error) {
        talker.warning('[FavoritesCopier] Sweep failed: $error');
      }
    }
    await _reconcile();
  }

  Future<void> _openFolder(FavoritesCopierConfig config) async {
    final Directory root = Directory(config.folder);
    if (config.createFolder) {
      await root.create(recursive: true);
    }
    final FileSystemEntityType type;
    try {
      type = FileSystemEntity.typeSync(config.folder);
    } on Object catch (error) {
      throw _CopierStop(
        classifyCopierFsError(error, rootMissing: true) ??
            FavoritesCopiesError.missingFolder,
      );
    }
    if (type != FileSystemEntityType.directory) {
      throw const _CopierStop(FavoritesCopiesError.missingFolder);
    }
    final File probe = File(
      p.join(config.folder, '.fluxer-write-test-${_randomSuffix()}'),
    );
    await probe.writeAsBytes(const <int>[]);
    await probe.delete();
    final File manifestFile = File(
      p.join(config.folder, kFavoritesManifestName),
    );
    if (!manifestFile.existsSync()) {
      _manifestAccount = config.accountId;
      return;
    }
    final _StoredManifest? stored = await _parseStoredManifestInBackground(
      await manifestFile.readAsString(),
    );
    if (stored == null) {
      _manifestAccount = config.accountId;
      return;
    }
    final String? owner = stored.accountId;
    if (owner != null && owner != config.accountId) {
      throw const _CopierStop(FavoritesCopiesError.otherAccount);
    }
    _manifestAccount = config.accountId;
    _lastSyncedAt = stored.exportedAt;
    for (final FavoritesManifestItem entry in stored.items) {
      _manifest[entry.id] = entry;
    }
  }

  Future<void> _ensureRoot(String root) async {
    if (FileSystemEntity.isDirectorySync(root)) {
      return;
    }
    if (_config?.createFolder ?? false) {
      await Directory(root).create(recursive: true);
      return;
    }
    throw const _CopierStop(FavoritesCopiesError.missingFolder);
  }

  Future<void> _reconcile() async {
    final String? root = _root();
    final Map<String, FavoritesCopiesSyncItem>? desired = _desired;
    if (root == null ||
        (_config?.paused ?? false) ||
        _error != null ||
        desired == null ||
        _manifestAccount == null) {
      _emit();
      return;
    }
    final int generation = _generation;
    try {
      await _ensureRoot(root);
      if (generation != _generation) {
        return;
      }
      for (final MapEntry<String, FavoritesManifestItem> entry
          in _manifest.entries.toList()) {
        if (desired.containsKey(entry.key)) {
          continue;
        }
        final String? file = entry.value.file;
        if (file != null) {
          await _moveToRemoved(root, file);
        }
        _manifest.remove(entry.key);
      }
      final Map<String, FavoritesManifestItem> checked =
          <String, FavoritesManifestItem>{
            for (final String id in desired.keys)
              if (_manifest[id] case final FavoritesManifestItem item) id: item,
          };
      final Set<String> present = await _existingFiles(root, checked.values);
      if (generation != _generation) {
        return;
      }
      final List<String> queue = <String>[];
      for (final MapEntry<String, FavoritesCopiesSyncItem> entry
          in desired.entries) {
        final FavoritesManifestItem? existing = _manifest[entry.key];
        final String? existingFile = existing?.file;
        if (existingFile != null &&
            (present.contains(entry.key) ||
                !identical(existing, checked[entry.key]))) {
          _manifest[entry.key] = entry.value.item.withFile(
            existingFile,
            sha256: existing!.sha256,
            size: existing.size,
          );
          continue;
        }
        _manifest[entry.key] = entry.value.item.withFile(null);
        if (entry.value.item.kind != 'link' &&
            entry.value.fetchUrl != null &&
            !_failed.contains(entry.key)) {
          queue.add(entry.key);
        }
      }
      _queue = <String>[
        for (final String id in queue)
          if (!_active.contains(id)) id,
      ];
      _batchDone = 0;
      _batchTotal = _queue.length + _active.length;
      _scheduleManifestWrite();
    } on Object catch (error) {
      _stopFor(error);
      return;
    }
    _emit();
    _startPump();
  }

  String _absolute(String root, String safe) =>
      p.joinAll(<String>[root, ...safe.split('/')]);

  Future<Set<String>> _existingFiles(
    String root,
    Iterable<FavoritesManifestItem> items,
  ) {
    final Map<String, String> paths = <String, String>{
      for (final FavoritesManifestItem item in items)
        if (item.file case final String file)
          if (safeCopierRelativePath(file, root) case final String safe)
            item.id: _absolute(root, safe),
    };
    return paths.isEmpty
        ? Future<Set<String>>.value(<String>{})
        : _existingIdsInBackground(paths);
  }

  Future<void> _moveToRemoved(String root, String relative) async {
    final String? safe = safeCopierRelativePath(relative, root);
    if (safe == null) {
      return;
    }
    final File from = File(_absolute(root, safe));
    final String to = p.joinAll(<String>[
      root,
      kFavoritesRemovedFolder,
      _day(_clock()),
      ...safe.split('/'),
    ]);
    await Directory(p.dirname(to)).create(recursive: true);
    try {
      await from.rename(to);
    } on FileSystemException {
      if (from.existsSync()) {
        rethrow;
      }
    }
  }

  Future<void> _sweepRemoved() async {
    final String? root = _root();
    if (root == null) {
      return;
    }
    final Directory removed = Directory(p.join(root, kFavoritesRemovedFolder));
    if (!removed.existsSync()) {
      return;
    }
    final DateTime cutoff = _clock().subtract(
      const Duration(days: kFavoritesRemovedKeepDays),
    );
    await for (final FileSystemEntity entity in removed.list()) {
      final String name = p.basename(entity.path);
      if (entity is! Directory || !_kDayFolder.hasMatch(name)) {
        continue;
      }
      final DateTime? day = DateTime.tryParse('${name}T00:00:00');
      if (day != null && day.isBefore(cutoff)) {
        await entity.delete(recursive: true);
      }
    }
  }

  bool _canRun() =>
      _root() != null &&
      !(_config?.paused ?? false) &&
      _online &&
      _error == null &&
      !_disposed;

  void _startPump() {
    if (_pumping) {
      return;
    }
    _pumpFuture = _pump();
  }

  Future<void> _pump() async {
    if (_pumping) {
      return;
    }
    _pumping = true;
    try {
      while (_canRun() && _queue.isNotEmpty) {
        final int take = min(_kConcurrency - _active.length, _queue.length);
        if (take <= 0) {
          break;
        }
        final List<String> batch = _queue.sublist(0, take);
        _queue = _queue.sublist(take);
        await Future.wait(<Future<void>>[
          for (final String id in batch) _copy(id),
        ]);
        if (_queue.isNotEmpty) {
          await Future<void>.delayed(batchPause);
        }
      }
    } finally {
      _pumping = false;
    }
    if (_disposed) {
      return;
    }
    if (_queue.isEmpty &&
        _active.isEmpty &&
        _error == null &&
        _online &&
        _root() != null &&
        !(_config?.paused ?? false) &&
        _desired != null) {
      _lastSyncedAt = _clock().toUtc().toIso8601String();
      _scheduleManifestWrite();
      await _flushManifest();
    }
    _emit();
  }

  Future<void> _copy(String id) async {
    final String? root = _root();
    final FavoritesCopiesSyncItem? entry = _desired?[id];
    final FavoritesManifestItem? item = _manifest[id];
    final String? fetchUrl = entry?.fetchUrl;
    if (root == null || entry == null || fetchUrl == null || item == null) {
      return;
    }
    final String? file = entry.item.file;
    final String? relative = file == null
        ? null
        : safeCopierRelativePath(file, root);
    if (relative == null) {
      _failed.add(id);
      return;
    }
    final int generation = _generation;
    _active.add(id);
    _emitProgress();
    final Directory partialDir = Directory(p.join(root, _kPartialFolder));
    final File partial = File(p.join(partialDir.path, '$id.part'));
    try {
      await _ensureRoot(root);
      await partialDir.create(recursive: true);
      await download(fetchUrl, partial.path);
      final String hash = await sha256HexOfFile(partial.path);
      final int size = await partial.length();
      final FavoritesManifestItem? current = _manifest[id];
      if (generation != _generation ||
          current == null ||
          !(_desired?.containsKey(id) ?? false)) {
        await _deleteQuietly(partial);
        return;
      }
      final String target = _absolute(root, relative);
      await Directory(p.dirname(target)).create(recursive: true);
      await partial.rename(target);
      _manifest[id] = current.withFile(relative, sha256: hash, size: size);
      _attempts.remove(id);
      _batchDone++;
      _scheduleManifestWrite();
      _emitProgress();
    } on Object catch (error) {
      await _deleteQuietly(partial);
      if (generation != _generation) {
        return;
      }
      final FavoritesCopiesError? stop = error is _CopierStop
          ? error.code
          : classifyCopierFsError(
              error,
              rootMissing: !FileSystemEntity.isDirectorySync(root),
            );
      if (stop != null) {
        _queue.insert(0, id);
        _error = stop;
        return;
      }
      if (isCopierNetworkError(error)) {
        _queue.insert(0, id);
        _goOffline();
        return;
      }
      final int attempts = (_attempts[id] ?? 0) + 1;
      _attempts[id] = attempts;
      if (attempts >= _kMaxAttempts) {
        _failed.add(id);
        _batchDone++;
      } else {
        _queue.add(id);
      }
    } finally {
      _active.remove(id);
    }
  }

  Future<void> _deleteQuietly(File file) async {
    try {
      await file.delete();
    } on FileSystemException {
      return;
    }
  }

  void _goOffline() {
    _online = false;
    _offlineTimer?.cancel();
    _offlineTimer = Timer(offlineRetry, () {
      _offlineTimer = null;
      unawaited(setOnline(true));
    });
  }

  void _stopFor(Object error) {
    _error = error is _CopierStop
        ? error.code
        : classifyCopierFsError(error, rootMissing: false) ??
              FavoritesCopiesError.noPermission;
    _emit();
  }

  void _scheduleManifestWrite() {
    if (_manifestTimer != null || _disposed) {
      return;
    }
    _manifestTimer = Timer(manifestDelay, () {
      _manifestTimer = null;
      unawaited(
        _enqueue(() async {
          try {
            await _writeManifest();
          } on Object catch (error) {
            _stopFor(error);
          }
        }),
      );
    });
  }

  Future<void> _flushManifest() async {
    final Timer? timer = _manifestTimer;
    if (timer == null) {
      return;
    }
    timer.cancel();
    _manifestTimer = null;
    try {
      await _writeManifest();
    } on Object catch (error) {
      talker.warning('[FavoritesCopier] Manifest write failed: $error');
    }
  }

  Future<void> _writeManifest() async {
    final String? root = _root();
    final String? account = _manifestAccount;
    if (root == null || account == null) {
      return;
    }
    final String target = p.join(root, kFavoritesManifestName);
    await _writeManifestInBackground(
      target: target,
      temporary: '$target.${_randomSuffix()}.tmp',
      items: _manifest.values.toList(),
      exportedAt: _lastSyncedAt ?? _clock().toUtc().toIso8601String(),
      accountId: account,
    );
  }

  String? locate(String id) {
    final String? root = _root();
    final String? file = _manifest[id]?.file;
    if (root == null || file == null) {
      return null;
    }
    final String? safe = safeCopierRelativePath(file, root);
    return safe == null ? null : _absolute(root, safe);
  }

  Future<FavoritesCopiesFile?> readFile(String id) async {
    final String? location = locate(id);
    if (location == null) {
      return null;
    }
    try {
      final Uint8List data = await File(location).readAsBytes();
      return FavoritesCopiesFile(
        data: data,
        name: p.basename(location),
        contentType: _manifest[id]?.contentType ?? 'application/octet-stream',
      );
    } on Object {
      return null;
    }
  }

  FavoritesCopierStatus status() {
    final FavoritesCopierConfig? config = _config;
    final Set<String> localIds = <String>{};
    int bytes = 0;
    for (final FavoritesManifestItem item in _manifest.values) {
      if (item.file == null) {
        continue;
      }
      localIds.add(item.id);
      bytes += item.size ?? 0;
    }
    FavoritesCopierState state = FavoritesCopierState.idle;
    if (config == null || !config.enabled) {
      state = FavoritesCopierState.off;
    } else if (_error != null) {
      state = FavoritesCopierState.error;
    } else if (config.paused) {
      state = FavoritesCopierState.paused;
    } else if (!_online) {
      state = FavoritesCopierState.offline;
    } else if (_queue.isNotEmpty || _active.isNotEmpty) {
      state = FavoritesCopierState.copying;
    }
    return FavoritesCopierStatus(
      state: state,
      error: _error,
      folder: config?.folder,
      files: localIds.length,
      bytes: bytes,
      done: _batchDone,
      total: max(_batchTotal, _batchDone),
      lastSyncedAt: _lastSyncedAt,
      localIds: localIds,
      failedIds: <String>{..._failed},
    );
  }

  void _emitProgress() {
    if (_progressTimer != null) {
      return;
    }
    _progressTimer = Timer(progressDelay, () {
      _progressTimer = null;
      _emit();
    });
  }

  void _emit() {
    _progressTimer?.cancel();
    _progressTimer = null;
    if (!_disposed) {
      onStatus(status());
    }
  }

  Future<void> dispose() async {
    _offlineTimer?.cancel();
    _progressTimer?.cancel();
    _disposed = true;
    _generation++;
    await _flushManifest();
  }
}
