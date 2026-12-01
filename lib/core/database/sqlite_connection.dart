import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/database/query_stats_interceptor.dart';
import 'package:fluxer_app/core/database/sqlite_pragmas.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/utils/move_file.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

const int kSqliteReadPoolSize = 2;

// Shared by every connection of this isolate: two moves of the same legacy
// database running at once would each take the other's claim for their own.
// A failed resolution is dropped so the next open tries again.
Future<File>? _databaseFile;

QueryExecutor openFluxerSqliteConnection({int readPool = kSqliteReadPoolSize}) {
  final QueryExecutor executor = LazyDatabase(() async {
    final Future<File> resolving = _databaseFile ??= _resolveDatabaseFile();
    final File file;
    try {
      file = await resolving;
    } on Object {
      if (identical(_databaseFile, resolving)) {
        _databaseFile = null;
      }
      rethrow;
    }
    await file.parent.create(recursive: true);
    return NativeDatabase.createInBackground(
      file,
      setup: driftSqliteSetup(isMobile: isFluxerNativeMobileOs),
      readPool: readPool,
    );
  });
  if (!kFluxerQueryStatsEnabled) {
    return executor;
  }
  return executor.interceptWith(QueryStatsInterceptor(log: talker.info));
}

const String _databaseFileName = 'fluxer.sqlite';
const List<String> _sqliteFileSuffixes = <String>[
  '-wal',
  '-shm',
  '-journal',
  '',
];

Future<File> _resolveDatabaseFile() async {
  if (Platform.isIOS || isFluxerDesktopClassOs) {
    final Directory support = await getApplicationSupportDirectory();
    final File target = File(
      p.join(support.path, 'database', _databaseFileName),
    );
    if (Platform.isLinux) {
      // The Linux client never kept data in Documents, and resolving that
      // folder runs xdg-user-dir, which minimal setups lack.
      return target;
    }
    final Directory documents = await getApplicationDocumentsDirectory();
    final List<File> legacyFiles = Platform.isIOS
        ? <File>[File(p.join(documents.path, _databaseFileName))]
        : <File>[
            File(p.join(documents.path, 'fluxer_app', 'fluxer.db')),
            File(p.join(documents.path, _databaseFileName)),
          ];
    return await _migrateLegacyDatabase(
      legacyFiles: legacyFiles,
      target: target,
      legacyRoot: documents,
    );
  }
  final Directory dir = await getApplicationDocumentsDirectory();
  return File(p.join(dir.path, _databaseFileName));
}

Future<File> _migrateLegacyDatabase({
  required List<File> legacyFiles,
  required File target,
  required Directory legacyRoot,
}) async {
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
      // A claimed database that could not be put back has no complete file
      // to open. The next start of this channel finishes the move.
      if (!target.existsSync() && !legacy.existsSync()) {
        rethrow;
      }
      return target.existsSync() ? target : legacy;
    }
  }
  return target;
}

// Channels with different application ids have different application support
// directories, so the claim names the channel that may finish the move.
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
    for (final String suffix in _sqliteFileSuffixes) {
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
      for (final String suffix in _sqliteFileSuffixes) {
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
