import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart'
    show OpeningDetails, QueryExecutor, QueryExecutorUser;
import 'package:drift/native.dart' show NativeDatabase;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/sqlite_connection.dart';
import 'package:fluxer_app/core/database/sqlite_pragmas.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

void main() {
  late Directory root;

  setUp(() {
    root = Directory.systemTemp.createTempSync('fluxer_db_move_');
  });

  tearDown(() {
    root.deleteSync(recursive: true);
  });

  test('moves the iOS database and its WAL out of Documents once', () async {
    final Directory documents = Directory(p.join(root.path, 'Documents'))
      ..createSync();
    final Directory databaseDirectory = Directory(
      p.join(root.path, 'Library', 'Application Support', 'database'),
    );
    final List<int> mainBytes = <int>[1, 2, 3, 4];
    final List<int> walBytes = <int>[5, 6, 7];
    File(p.join(documents.path, 'fluxer.sqlite')).writeAsBytesSync(mainBytes);
    File(
      p.join(documents.path, 'fluxer.sqlite-wal'),
    ).writeAsBytesSync(walBytes);

    final File legacy = File(p.join(documents.path, 'fluxer.sqlite'));
    final File target = File(p.join(databaseDirectory.path, 'fluxer.sqlite'));

    final File moved = await moveLegacyDatabase(legacy: legacy, target: target);

    expect(moved.path, p.join(databaseDirectory.path, 'fluxer.sqlite'));
    expect(moved.readAsBytesSync(), mainBytes);
    expect(File('${moved.path}-wal').readAsBytesSync(), walBytes);
    expect(File(p.join(documents.path, 'fluxer.sqlite')).existsSync(), isFalse);
    expect(
      File(p.join(documents.path, 'fluxer.sqlite-wal')).existsSync(),
      isFalse,
    );

    final File again = await moveLegacyDatabase(legacy: legacy, target: target);

    expect(again.path, moved.path);
    expect(again.readAsBytesSync(), mainBytes);
    expect(File('${again.path}-wal').readAsBytesSync(), walBytes);
    expect(documents.listSync(), isEmpty);
  });

  test(
    'moves the desktop database out of Documents under a new name',
    () async {
      final Directory legacyDirectory = Directory(
        p.join(root.path, 'Documents', 'fluxer_app'),
      )..createSync(recursive: true);
      final File legacy = File(p.join(legacyDirectory.path, 'fluxer.db'))
        ..writeAsBytesSync(<int>[9, 8, 7]);
      File('${legacy.path}-shm').writeAsBytesSync(<int>[1]);
      final File target = File(
        p.join(root.path, 'AppData', 'database', 'fluxer.sqlite'),
      );

      final File moved = await moveLegacyDatabase(
        legacy: legacy,
        target: target,
      );

      expect(moved.path, target.path);
      expect(moved.readAsBytesSync(), <int>[9, 8, 7]);
      expect(File('${target.path}-shm').readAsBytesSync(), <int>[1]);
      expect(legacyDirectory.listSync(), isEmpty);
    },
  );

  test('keeps an existing target and leaves the legacy file alone', () async {
    final File legacy = File(p.join(root.path, 'legacy.db'))
      ..writeAsBytesSync(<int>[1]);
    final File target = File(p.join(root.path, 'database', 'fluxer.sqlite'))
      ..createSync(recursive: true)
      ..writeAsBytesSync(<int>[2]);

    final File resolved = await moveLegacyDatabase(
      legacy: legacy,
      target: target,
    );

    expect(resolved.readAsBytesSync(), <int>[2]);
    expect(legacy.readAsBytesSync(), <int>[1]);
  });

  group('moveLegacyDatabase', () {
    late String legacyDirectory;
    late String legacyPath;
    late String canaryTarget;
    late String stableTarget;

    setUp(() {
      legacyDirectory = p.join(root.path, 'Documents', 'fluxer_app');
      Directory(legacyDirectory).createSync(recursive: true);
      legacyPath = p.join(legacyDirectory, 'fluxer.db');
      canaryTarget = p.join(root.path, 'canary', 'database', 'fluxer.sqlite');
      stableTarget = p.join(root.path, 'stable', 'database', 'fluxer.sqlite');
      _writeDatabaseWithWal(p.join(root.path, 'scratch'), legacyPath);
    });

    test(
      'gives the whole database to the channel that claims it while another channel is midway',
      () async {
        final Completer<void> paused = Completer<void>();
        final Completer<void> resume = Completer<void>();
        final Future<File> canary = _moveWithPausedRename(
          legacyPath: legacyPath,
          targetPath: canaryTarget,
          pausedPath: legacyPath,
          paused: paused,
          resume: resume.future,
        );
        await paused.future;

        final File stable = await moveLegacyDatabase(
          legacy: File(legacyPath),
          target: File(stableTarget),
        );

        expect(
          _entries(p.dirname(stableTarget)),
          <String>['fluxer.sqlite', 'fluxer.sqlite-wal'],
          reason: 'the channel that took the main file must also hold its WAL',
        );
        expect(_notes(stable.path), <String>[
          'checkpointed',
          'only in wal',
        ], reason: 'rows committed only to the WAL must survive the move');

        resume.complete();
        final File canaryFile = await canary;

        expect(
          canaryFile.existsSync(),
          isFalse,
          reason: 'the channel that lost the claim starts with a new database',
        );
        expect(
          _entries(p.dirname(canaryTarget)),
          <String>[],
          reason:
              'the losing channel must not keep a WAL without its main file',
        );
      },
    );

    test(
      'keeps the database with the channel that claimed it while another channel starts',
      () async {
        final Completer<void> paused = Completer<void>();
        final Completer<void> resume = Completer<void>();
        final Future<File> canary = _moveWithPausedRename(
          legacyPath: legacyPath,
          targetPath: canaryTarget,
          pausedPath: '$legacyPath-wal',
          paused: paused,
          resume: resume.future,
        );
        await paused.future;

        final File stable = await moveLegacyDatabase(
          legacy: File(legacyPath),
          target: File(stableTarget),
        );
        resume.complete();
        final File canaryFile = await canary;

        expect(
          stable.existsSync(),
          isFalse,
          reason: 'a channel that finds the database claimed starts empty',
        );
        expect(_entries(p.dirname(canaryTarget)), <String>[
          'fluxer.sqlite',
          'fluxer.sqlite-wal',
        ], reason: 'the claiming channel must end with the main file and WAL');
        expect(_notes(canaryFile.path), <String>[
          'checkpointed',
          'only in wal',
        ], reason: 'rows committed only to the WAL must survive the move');
      },
    );

    test('leaves an interrupted move of another channel where it is', () async {
      final Completer<void> paused = Completer<void>();
      unawaited(
        _moveWithPausedRename(
          legacyPath: legacyPath,
          targetPath: canaryTarget,
          pausedPath: '$legacyPath-wal',
          paused: paused,
          resume: Completer<void>().future,
        ),
      );
      await paused.future;

      final File stable = await moveLegacyDatabase(
        legacy: File(legacyPath),
        target: File(stableTarget),
      );

      expect(
        stable.existsSync(),
        isFalse,
        reason: 'the other channel starts with a new database',
      );
      expect(_entries(legacyDirectory), <String>[
        'fluxer.db-wal',
        'fluxer.db.moving-to-canary',
      ], reason: 'only the claiming channel may finish its move');
    });

    test(
      'finishes the move for a process of the same channel that claimed it first',
      () async {
        final Completer<void> secondPaused = Completer<void>();
        final Completer<void> resumeSecond = Completer<void>();
        final Future<File> second = _moveWithPausedRename(
          legacyPath: legacyPath,
          targetPath: canaryTarget,
          pausedPath: legacyPath,
          paused: secondPaused,
          resume: resumeSecond.future,
        );
        await secondPaused.future;
        final Completer<void> firstPaused = Completer<void>();
        final Completer<void> resumeFirst = Completer<void>();
        final Future<File> first = _moveWithPausedRename(
          legacyPath: legacyPath,
          targetPath: canaryTarget,
          pausedPath: '$legacyPath-wal',
          paused: firstPaused,
          resume: resumeFirst.future,
        );
        await Future.any(<Future<Object?>>[firstPaused.future, first]);

        resumeSecond.complete();
        final File secondFile = await second;

        expect(_entries(p.dirname(secondFile.path)), <String>[
          'fluxer.sqlite',
          'fluxer.sqlite-wal',
        ], reason: 'a process opens its target only once the move is complete');

        resumeFirst.complete();
        await first;

        expect(_notes(secondFile.path), <String>[
          'checkpointed',
          'only in wal',
        ], reason: 'rows committed only to the WAL must survive the move');
        expect(
          _entries(legacyDirectory),
          <String>[],
          reason: 'nothing of the claimed database stays in Documents',
        );
      },
    );

    test('finishes its own interrupted move on the next start', () async {
      File(legacyPath).renameSync('$legacyPath.moving-to-canary');

      final File canary = await moveLegacyDatabase(
        legacy: File(legacyPath),
        target: File(canaryTarget),
      );

      expect(_entries(p.dirname(canaryTarget)), <String>[
        'fluxer.sqlite',
        'fluxer.sqlite-wal',
      ], reason: 'the claim and the WAL left behind must arrive together');
      expect(
        _entries(legacyDirectory),
        <String>[],
        reason: 'nothing of the claimed database stays in Documents',
      );
      expect(_notes(canary.path), <String>[
        'checkpointed',
        'only in wal',
      ], reason: 'rows committed only to the WAL must survive the move');
    });

    test(
      'puts the database back under its legacy name when the move fails midway',
      () async {
        File(
          p.join(canaryTarget, 'blocks the main file'),
        ).createSync(recursive: true);

        await expectLater(
          moveLegacyDatabase(
            legacy: File(legacyPath),
            target: File(canaryTarget),
          ),
          throwsA(isA<FileSystemException>()),
          reason: 'a directory in place of the target makes the main move fail',
        );

        expect(_entries(legacyDirectory), <String>[
          'fluxer.db',
          'fluxer.db-wal',
        ], reason: 'the in-place fallback needs the main file with its WAL');
        expect(_notes(legacyPath), <String>[
          'checkpointed',
          'only in wal',
        ], reason: 'rows committed only to the WAL must still be readable');
      },
    );
  });

  group('migrateLegacyDatabase', () {
    late String documents;
    late String legacyDirectory;
    late String legacyPath;
    late String targetDirectory;
    late String targetPath;

    setUp(() {
      documents = p.join(root.path, 'Documents');
      legacyDirectory = p.join(documents, 'fluxer_app');
      Directory(legacyDirectory).createSync(recursive: true);
      legacyPath = p.join(legacyDirectory, 'fluxer.db');
      targetDirectory = p.join(root.path, 'support', 'database');
      targetPath = p.join(targetDirectory, 'fluxer.sqlite');
      _writeDatabaseWithWal(p.join(root.path, 'scratch'), legacyPath);
    });

    Future<File> migrate(List<File> legacyFiles) => migrateLegacyDatabase(
      legacyFiles: legacyFiles,
      target: File(targetPath),
      legacyRoot: Directory(documents),
    );

    test('opens a copy under the target when the move fails', () async {
      final File resolved = await migrate(<File>[
        _LockedOnceFile(File(legacyPath)),
      ]);

      expect(resolved.path, targetPath);
      expect(_entries(targetDirectory), <String>[
        'fluxer.sqlite',
        'fluxer.sqlite-wal',
      ], reason: 'the copy is in place with no staged pieces left');
      final NativeDatabase database = NativeDatabase(
        resolved,
        setup: driftSqliteSetup(isMobile: false),
      );
      try {
        await database.ensureOpen(const _OpenOnly());
        final List<Map<String, Object?>> integrity = await database.runSelect(
          'PRAGMA integrity_check',
          const <Object?>[],
        );
        final List<Map<String, Object?>> notes = await database.runSelect(
          'SELECT COUNT(*) AS count FROM notes',
          const <Object?>[],
        );
        expect(integrity.single.values.single, 'ok');
        expect(
          notes.single['count'],
          2,
          reason: 'rows committed only to the WAL must survive the copy',
        );
      } finally {
        await database.close();
      }
    });

    test('removes the copied legacy files from Documents', () async {
      await migrate(<File>[_LockedOnceFile(File(legacyPath))]);

      expect(_entries(documents), <String>[]);
    });

    test('retries removing the legacy files on the next start', () async {
      Process.runSync('chmod', <String>['a-w', legacyDirectory]);
      addTearDown(
        () => Process.runSync('chmod', <String>['u+w', legacyDirectory]),
      );

      final File first = await migrate(<File>[File(legacyPath)]);

      expect(first.path, targetPath);
      expect(_entries(legacyDirectory), <String>[
        'fluxer.db',
        'fluxer.db-wal',
      ], reason: 'a read-only folder blocks the move and the removal');
      sqlite3.open(targetPath)
        ..execute("INSERT INTO notes VALUES ('after copy')")
        ..close();
      Process.runSync('chmod', <String>['u+w', legacyDirectory]);

      final File second = await migrate(<File>[File(legacyPath)]);

      expect(second.path, targetPath);
      expect(_entries(documents), <String>[]);
      expect(_notes(targetPath), <String>[
        'checkpointed',
        'only in wal',
        'after copy',
      ], reason: 'the next start must not copy over the opened database');
    });

    test(
      'never deletes a legacy database the target was not copied from',
      () async {
        final String otherPath = p.join(documents, 'fluxer.sqlite');
        _writeDatabaseWithWal(p.join(root.path, 'other scratch'), otherPath);

        final File first = await migrate(<File>[
          _LockedOnceFile(File(legacyPath)),
          File(otherPath),
        ]);
        await migrate(<File>[File(legacyPath), File(otherPath)]);

        expect(first.path, targetPath, reason: 'the copy fallback ran');
        expect(_entries(documents), <String>[
          'fluxer.sqlite',
          'fluxer.sqlite-wal',
        ]);
      },
    );

    test(
      'fails the open and keeps the legacy database when the copy fails',
      () async {
        Directory(
          p.join(targetDirectory, 'fluxer.sqlite.partial'),
        ).createSync(recursive: true);

        await expectLater(
          migrate(<File>[_LockedOnceFile(File(legacyPath))]),
          throwsA(isA<FileSystemException>()),
          reason: 'a directory in place of the staged main file fails the copy',
        );

        expect(_entries(targetDirectory), <String>[
          'fluxer.sqlite.copied-from',
          'fluxer.sqlite.partial',
        ], reason: 'the WAL placed before the failure is taken back');
        expect(File('$targetPath.copied-from').readAsStringSync(), isEmpty);
        expect(_entries(legacyDirectory), <String>[
          'fluxer.db',
          'fluxer.db-wal',
        ]);
      },
    );
  });
}

void _writeDatabaseWithWal(String scratchDirectory, String path) {
  Directory(scratchDirectory).createSync();
  final String scratch = p.join(scratchDirectory, 'source.db');
  final Database database = sqlite3.open(scratch)
    ..execute('PRAGMA journal_mode = WAL')
    ..execute('PRAGMA wal_autocheckpoint = 0')
    ..execute('CREATE TABLE notes (body TEXT)')
    ..execute("INSERT INTO notes VALUES ('checkpointed')")
    ..execute('PRAGMA wal_checkpoint(TRUNCATE)')
    ..execute("INSERT INTO notes VALUES ('only in wal')");
  File(scratch).copySync(path);
  File('$scratch-wal').copySync('$path-wal');
  database.close();
}

List<String> _notes(String path) {
  final Database database = sqlite3.open(path);
  try {
    return database
        .select('SELECT body FROM notes ORDER BY rowid')
        .map((Row row) => row['body'] as String)
        .toList();
  } finally {
    database.close();
  }
}

List<String> _entries(String directory) {
  if (!Directory(directory).existsSync()) {
    return <String>[];
  }
  return Directory(directory)
      .listSync()
      .map((FileSystemEntity entity) => p.basename(entity.path))
      .toList()
    ..sort();
}

// Pausing the real rename of one path lets another channel run at exactly
// that point. A pause that never resumes stands for a process that died there.
Future<File> _moveWithPausedRename({
  required String legacyPath,
  required String targetPath,
  required String pausedPath,
  required Completer<void> paused,
  required Future<void> resume,
}) {
  return IOOverrides.runZoned(
    () =>
        moveLegacyDatabase(legacy: File(legacyPath), target: File(targetPath)),
    createFile: (String path) {
      final File file = Zone.root.run(() => File(path));
      return path == pausedPath
          ? _PausedRenameFile(file, paused, resume)
          : file;
    },
  );
}

final class _PausedRenameFile implements File {
  _PausedRenameFile(this._file, this._paused, this._resume);

  final File _file;
  final Completer<void> _paused;
  final Future<void> _resume;

  @override
  String get path => _file.path;

  @override
  bool existsSync() => _file.existsSync();

  @override
  Future<File> rename(String newPath) async {
    _paused.complete();
    await _resume;
    return await _file.rename(newPath);
  }

  @override
  Future<File> copy(String newPath) => _file.copy(newPath);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// Fails the first rename like a file another process holds open.
final class _LockedOnceFile implements File {
  _LockedOnceFile(this._file);

  final File _file;
  bool _locked = true;

  @override
  String get path => _file.path;

  @override
  Directory get parent => _file.parent;

  @override
  bool existsSync() => _file.existsSync();

  @override
  Future<File> rename(String newPath) async {
    if (_locked) {
      _locked = false;
      throw FileSystemException('locked', path);
    }
    return await _file.rename(newPath);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final class _OpenOnly implements QueryExecutorUser {
  const _OpenOnly();

  @override
  int get schemaVersion => 1;

  @override
  Future<void> beforeOpen(
    QueryExecutor executor,
    OpeningDetails details,
  ) async {}
}
