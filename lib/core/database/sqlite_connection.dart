import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/database/account_files.dart';
import 'package:fluxer_app/core/database/query_stats_interceptor.dart';
import 'package:fluxer_app/core/database/split_migration.dart';
import 'package:fluxer_app/core/database/sqlite_pragmas.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/utils/move_file.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

const int kSqliteReadPoolSize = 2;

const int kDeviceSqliteCacheSizeKib = 1000;

Future<DatabaseFiles>? _databaseFiles;

Future<DatabaseFiles> resolveDatabaseFiles() async {
  final Future<DatabaseFiles> resolving = _databaseFiles ??=
      _resolveDatabaseFile().then(
        (File legacy) => DatabaseFiles(legacy.parent),
      );
  try {
    return await resolving;
  } on Object {
    if (identical(_databaseFiles, resolving)) {
      _databaseFiles = null;
    }
    rethrow;
  }
}

Future<void>? _split;

LegacyTokenSaver? legacyTokenSaver;

Future<void> ensureDatabaseSplit() async {
  final Future<void> running = _split ??= _splitDatabase();
  try {
    await running;
  } on Object {
    if (identical(_split, running)) {
      _split = null;
    }
    rethrow;
  }
}

Future<void> _splitDatabase() async => await splitLegacyDatabase(
  files: await resolveDatabaseFiles(),
  open: openSqliteFile,
  saveLegacyToken: legacyTokenSaver,
);

QueryExecutor openAccountSqliteConnection(String userId) => _openLazily(
  (DatabaseFiles files) => files.account(userId),
  readPool: kSqliteReadPoolSize,
);

QueryExecutor openDeviceSqliteConnection() => _openLazily(
  (DatabaseFiles files) => files.device,
  readPool: 0,
  cacheSizeKib: kDeviceSqliteCacheSizeKib,
);

QueryExecutor openShortLivedSqliteConnection(File file) =>
    openSqliteFile(file, cacheSizeKib: kDeviceSqliteCacheSizeKib);

QueryExecutor openSqliteFile(
  File file, {
  int readPool = 0,
  int? cacheSizeKib,
}) => NativeDatabase.createInBackground(
  file,
  setup: driftSqliteSetup(
    isMobile: isFluxerNativeMobileOs,
    cacheSizeKib: cacheSizeKib,
  ),
  readPool: readPool,
);

QueryExecutor _openLazily(
  File Function(DatabaseFiles files) select, {
  required int readPool,
  int? cacheSizeKib,
}) {
  final QueryExecutor executor = LazyDatabase(() async {
    await ensureDatabaseSplit();
    final File file = select(await resolveDatabaseFiles());
    await file.parent.create(recursive: true);
    return openSqliteFile(file, readPool: readPool, cacheSizeKib: cacheSizeKib);
  });
  if (!kFluxerQueryStatsEnabled) {
    return executor;
  }
  return executor.interceptWith(QueryStatsInterceptor(log: talker.info));
}

Future<File> _resolveDatabaseFile() async {
  if (Platform.isIOS || isFluxerDesktopClassOs) {
    final Directory support = await getApplicationSupportDirectory();
    final File target = File(
      p.join(support.path, 'database', kLegacyDatabaseFileName),
    );
    if (Platform.isLinux) {
      // The Linux client never kept data in Documents, and resolving that
      // folder runs xdg-user-dir, which minimal setups lack.
      return target;
    }
    final Directory documents = await getApplicationDocumentsDirectory();
    final List<File> legacyFiles = Platform.isIOS
        ? <File>[File(p.join(documents.path, kLegacyDatabaseFileName))]
        : <File>[
            File(p.join(documents.path, 'fluxer_app', 'fluxer.db')),
            File(p.join(documents.path, kLegacyDatabaseFileName)),
          ];
    return await migrateLegacyDatabase(
      legacyFiles: legacyFiles,
      target: target,
      legacyRoot: documents,
    );
  }
  final Directory dir = await getApplicationDocumentsDirectory();
  return File(p.join(dir.path, kLegacyDatabaseFileName));
}

@visibleForTesting
Future<File> migrateLegacyDatabase({
  required List<File> legacyFiles,
  required File target,
  required Directory legacyRoot,
}) async {
  await _removeCopiedLegacyDatabase(
    legacyFiles: legacyFiles,
    target: target,
    legacyRoot: legacyRoot,
  );
  for (final File legacy in legacyFiles) {
    if (!legacy.existsSync() && !_legacyClaim(legacy, target).existsSync()) {
      continue;
    }
    try {
      final File moved = await moveLegacyDatabase(
        legacy: legacy,
        target: target,
      );
      if (!p.equals(legacy.parent.path, legacyRoot.path)) {
        await deleteDirectoryIfEmpty(legacy.parent);
      }
      return moved;
    } on Object catch (error, stackTrace) {
      talker.error(
        '[Database] Failed to move legacy database',
        error,
        stackTrace,
      );
      // Opening the legacy file would keep writing into Documents. When the
      // copy fails too, the open fails and the startup retry tries again.
      await _copyLegacyDatabase(legacy: legacy, target: target);
      await _removeCopiedLegacyDatabase(
        legacyFiles: legacyFiles,
        target: target,
        legacyRoot: legacyRoot,
      );
      return target;
    }
  }
  return target;
}

// Holds the path of the legacy database the target was copied from, until
// that database is removed. Also the lock of processes sharing the target.
File _copiedFromMarker(File target) => File('${target.path}.copied-from');

Future<void> _copyLegacyDatabase({
  required File legacy,
  required File target,
}) async {
  final File source = legacy.existsSync()
      ? File(legacy.path)
      : _legacyClaim(legacy, target);
  final List<File> placed = <File>[];
  final RandomAccessFile marker = await _copiedFromMarker(
    target,
  ).open(mode: FileMode.append);
  try {
    await marker.lock(FileLock.blockingExclusive);
    if (target.existsSync()) {
      return;
    }
    await marker.truncate(0);
    await marker.writeString(legacy.path);
    await marker.flush();
    // The main file goes last: the copy counts as complete once it exists.
    for (final String suffix in <String>['-wal', '-journal', '']) {
      final File piece = File(
        suffix.isEmpty ? source.path : '${legacy.path}$suffix',
      );
      if (suffix.isNotEmpty && !piece.existsSync()) {
        continue;
      }
      final File partial = await piece.copy('${target.path}$suffix.partial');
      placed.add(await partial.rename('${target.path}$suffix'));
    }
  } on Object {
    for (final String suffix in <String>['-wal', '-journal', '']) {
      final File partial = File('${target.path}$suffix.partial');
      if (partial.existsSync()) {
        await partial.delete();
      }
    }
    for (final File file in placed) {
      await file.delete();
    }
    await marker.truncate(0);
    rethrow;
  } finally {
    await marker.close();
  }
}

Future<void> _removeCopiedLegacyDatabase({
  required List<File> legacyFiles,
  required File target,
  required Directory legacyRoot,
}) async {
  final File marker = _copiedFromMarker(target);
  if (!target.existsSync() || !marker.existsSync()) {
    return;
  }
  try {
    final String copiedFrom = await marker.readAsString();
    for (final File legacy in legacyFiles) {
      if (!p.equals(legacy.path, copiedFrom)) {
        continue;
      }
      // Claimed first, so a channel moving the same database never loses its
      // WAL. Without a main file or claim, another channel owns the rest.
      final File claim = _legacyClaim(legacy, target);
      if (legacy.existsSync()) {
        await legacy.rename(claim.path);
      }
      if (claim.existsSync()) {
        for (final String suffix in <String>['-wal', '-shm', '-journal']) {
          final File piece = File('${legacy.path}$suffix');
          if (piece.existsSync()) {
            await piece.delete();
          }
        }
        await claim.delete();
      }
      if (!p.equals(legacy.parent.path, legacyRoot.path)) {
        await deleteDirectoryIfEmpty(legacy.parent);
      }
    }
    await marker.delete();
  } on FileSystemException catch (error, stackTrace) {
    talker.error(
      '[Database] Failed to remove copied legacy database',
      error,
      stackTrace,
    );
  }
}

// Named after the target's support directory, shared by all Windows channels.
File _legacyClaim(File legacy, File target) =>
    File('${legacy.path}.moving-to-${p.basename(target.parent.parent.path)}');

@visibleForTesting
Future<File> moveLegacyDatabase({
  required File legacy,
  required File target,
}) async {
  final File claim = _legacyClaim(legacy, target);
  if (target.existsSync() || !(legacy.existsSync() || claim.existsSync())) {
    return target;
  }
  await target.parent.create(recursive: true);
  if (!claim.existsSync()) {
    // Renaming the main file is atomic on one volume, so exactly one channel
    // wins. A loser finds no legacy main file and never touches its WAL,
    // unless the winner shares its target and so its claim.
    try {
      await legacy.rename(claim.path);
    } on FileSystemException {
      if (legacy.existsSync()) {
        rethrow;
      }
      if (!claim.existsSync()) {
        return target;
      }
    }
  }
  try {
    for (final String suffix in kSqliteFileSuffixes) {
      final File source = File(
        suffix.isEmpty ? claim.path : '${legacy.path}$suffix',
      );
      if (source.existsSync()) {
        try {
          await moveFile(source, '${target.path}$suffix');
        } on FileSystemException {
          // A process sharing this target moved the piece first.
          if (source.existsSync()) {
            rethrow;
          }
        }
      }
    }
  } on Object {
    if (!target.existsSync()) {
      // Back under the legacy names, so the in-place fallback opens a whole
      // database and another channel may claim it later.
      for (final String suffix in kSqliteFileSuffixes) {
        final File moved = File('${target.path}$suffix');
        if (suffix.isEmpty || !moved.existsSync()) {
          continue;
        }
        if (File('${legacy.path}$suffix').existsSync()) {
          await moved.delete();
        } else {
          await moveFile(moved, '${legacy.path}$suffix');
        }
      }
      await claim.rename(legacy.path);
    }
    rethrow;
  }
  return target;
}
