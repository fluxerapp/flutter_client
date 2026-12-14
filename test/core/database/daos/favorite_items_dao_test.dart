import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/daos/favorite_items_dao.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';

void main() {
  late FluxerDatabase db;

  setUp(() {
    db = FluxerDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
  });

  test('apply updates only the changed rows and the version', () async {
    await db.favoriteItemsDao.write(
      userId: 'me',
      version: '1',
      items: <String, String>{'a': 'A1', 'b': 'B1', 'c': 'C1'},
    );
    final bool applied = await db.favoriteItemsDao.apply(
      userId: 'me',
      version: '2',
      upserts: <String, String>{'b': 'B2', 'd': 'D1'},
      deletes: <String>['a'],
    );
    expect(applied, isTrue);
    final FavoriteItemsCacheRecord? record = await db.favoriteItemsDao.read(
      'me',
    );
    expect(record?.version, '2');
    expect(record?.items, unorderedEquals(<String>['B2', 'C1', 'D1']));
  });

  test('apply refuses when the cache belongs to someone else', () async {
    await db.favoriteItemsDao.write(
      userId: 'other',
      version: '1',
      items: <String, String>{'a': 'A1'},
    );
    final bool applied = await db.favoriteItemsDao.apply(
      userId: 'me',
      version: '2',
      upserts: <String, String>{'b': 'B1'},
      deletes: const <String>[],
    );
    expect(applied, isFalse);
    expect(await db.favoriteItemsDao.read('me'), isNull);
    expect((await db.favoriteItemsDao.read('other'))?.items, <String>['A1']);
  });

  test('apply refuses after the cache was cleared', () async {
    await db.favoriteItemsDao.write(
      userId: 'me',
      version: '1',
      items: <String, String>{'a': 'A1'},
    );
    await db.favoriteItemsDao.clearAll();
    final bool applied = await db.favoriteItemsDao.apply(
      userId: 'me',
      version: '2',
      upserts: <String, String>{'b': 'B1'},
      deletes: const <String>[],
    );
    expect(applied, isFalse);
    expect(await db.favoriteItemsDao.read('me'), isNull);
  });
}
