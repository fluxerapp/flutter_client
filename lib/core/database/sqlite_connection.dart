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

QueryExecutor openFluxerSqliteConnection({int readPool = kSqliteReadPoolSize}) {
  final QueryExecutor executor = LazyDatabase(() async {
    final File file = await _resolveDatabaseFile();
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
    final Directory documents = await getApplicationDocumentsDirectory();
    final File target = File(
      p.join(support.path, 'database', _databaseFileName),
    );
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
    if (!legacy.existsSync()) {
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
      return target.existsSync() ? target : legacy;
    }
  }
  return target;
}

@visibleForTesting
Future<File> moveLegacyDatabase({
  required File legacy,
  required File target,
}) async {
  if (target.existsSync() || !legacy.existsSync()) {
    return target;
  }
  await target.parent.create(recursive: true);
  for (final String suffix in _sqliteFileSuffixes) {
    final File source = File('${legacy.path}$suffix');
    if (source.existsSync()) {
      await moveFile(source, '${target.path}$suffix');
    }
  }
  return target;
}
