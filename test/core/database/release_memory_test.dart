import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/sqlite_connection.dart';
import 'package:path/path.dart' as p;

void main() {
  test('releasing memory leaves every pooled connection usable', () async {
    final Directory root = Directory.systemTemp.createTempSync('fluxer_db_');
    addTearDown(() => root.deleteSync(recursive: true));
    final FluxerDatabase database = FluxerDatabase.forTesting(
      openSqliteFile(
        File(p.join(root.path, 'account.sqlite')),
        readPool: kSqliteReadPoolSize,
      ),
    );
    addTearDown(database.close);
    await database.userDao.upsertUser(
      UsersCompanion.insert(id: '1', username: 'a'),
    );

    await database.releaseMemory();

    final List<User?> rows = await Future.wait(<Future<User?>>[
      for (int i = 0; i < kSqliteReadPoolSize; i++)
        database.userDao.getUserById('1'),
    ]);
    expect(rows.map((User? row) => row?.username), <String>['a', 'a']);
  });
}
