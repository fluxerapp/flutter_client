import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/sqlite_connection.dart';
import 'package:path/path.dart' as p;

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
}
