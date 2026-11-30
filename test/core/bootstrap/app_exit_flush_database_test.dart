import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/bootstrap/app_exit_flush.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/sqlite_connection.dart';
import 'package:fluxer_app/core/database/sqlite_pragmas.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

void main() {
  group('flushAppForExit', () {
    test('settles the database so the main file alone holds rows written '
        'before the flush', () async {
      talker.disable();
      addTearDown(talker.enable);
      final Directory dir = Directory.systemTemp.createTempSync('fluxer_wal_');
      addTearDown(() => dir.deleteSync(recursive: true));
      final File file = File(p.join(dir.path, 'fluxer.db'));
      final FluxerDatabase database = FluxerDatabase.forTesting(
        NativeDatabase.createInBackground(
          file,
          setup: driftSqliteSetup(isMobile: false),
          readPool: kSqliteReadPoolSize,
        ),
      );
      addTearDown(database.close);
      final ProviderContainer container = ProviderContainer(
        overrides: [fluxerDatabaseProvider.overrideWithValue(database)],
      )..read(fluxerDatabaseProvider);
      addTearDown(container.dispose);
      for (final String key in <String>['a', 'b', 'c']) {
        await database
            .into(database.localSettingsTable)
            .insert(
              LocalSettingsTableCompanion.insert(
                scope: 'device',
                key: key,
                value: 'v',
              ),
            );
      }

      await flushAppForExit(container);

      final Directory copyDir = Directory(p.join(dir.path, 'copy'))
        ..createSync();
      final Database copy = sqlite3.open(
        file.copySync(p.join(copyDir.path, 'fluxer.db')).path,
      );
      addTearDown(copy.close);
      expect(
        copy
            .select('SELECT key FROM local_settings ORDER BY key')
            .map((Row row) => row['key']),
        <String>['a', 'b', 'c'],
        reason:
            'Tray Quit and SIGTERM exit without closing the database, so '
            'the main file alone must hold every row committed before.',
      );
    });
  });
}
