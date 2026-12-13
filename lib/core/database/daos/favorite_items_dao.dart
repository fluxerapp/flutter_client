import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/tables/favorite_items.dart';

part 'favorite_items_dao.g.dart';

const int _kDeleteChunk = 500;

typedef FavoriteItemsCacheRecord = ({String version, List<String> items});

@DriftAccessor(tables: [FavoriteItemsTable, FavoriteItemsVersionTable])
class FavoriteItemsDao extends DatabaseAccessor<FluxerDatabase>
    with _$FavoriteItemsDaoMixin {
  FavoriteItemsDao(super.attachedDatabase);

  Future<FavoriteItemsCacheRecord?> read(String userId) async {
    final FavoriteItemsVersionTableData? version = await (select(
      favoriteItemsVersionTable,
    )..where((t) => t.userId.equals(userId))).getSingleOrNull();
    if (version == null) {
      return null;
    }
    final List<FavoriteItemsTableData> rows = await select(
      favoriteItemsTable,
    ).get();
    return (
      version: version.version,
      items: <String>[for (final FavoriteItemsTableData row in rows) row.data],
    );
  }

  Future<void> write({
    required String userId,
    required String version,
    required Map<String, String> items,
  }) => transaction(() async {
    await delete(favoriteItemsVersionTable).go();
    await delete(favoriteItemsTable).go();
    await batch((Batch b) {
      b
        ..insertAll(favoriteItemsTable, <FavoriteItemsTableCompanion>[
          for (final MapEntry<String, String> entry in items.entries)
            FavoriteItemsTableCompanion.insert(
              id: entry.key,
              data: entry.value,
            ),
        ])
        ..insert(
          favoriteItemsVersionTable,
          FavoriteItemsVersionTableCompanion.insert(
            userId: userId,
            version: version,
          ),
        );
    });
  });

  Future<bool> apply({
    required String userId,
    required String version,
    required Map<String, String> upserts,
    required List<String> deletes,
  }) => transaction(() async {
    final FavoriteItemsVersionTableData? current = await (select(
      favoriteItemsVersionTable,
    )..where((t) => t.userId.equals(userId))).getSingleOrNull();
    if (current == null) {
      return false;
    }
    await batch((Batch b) {
      for (int start = 0; start < deletes.length; start += _kDeleteChunk) {
        final int end = start + _kDeleteChunk > deletes.length
            ? deletes.length
            : start + _kDeleteChunk;
        final List<String> chunk = deletes.sublist(start, end);
        b.deleteWhere(favoriteItemsTable, (t) => t.id.isIn(chunk));
      }
      b
        ..insertAllOnConflictUpdate(
          favoriteItemsTable,
          <FavoriteItemsTableCompanion>[
            for (final MapEntry<String, String> entry in upserts.entries)
              FavoriteItemsTableCompanion.insert(
                id: entry.key,
                data: entry.value,
              ),
          ],
        )
        ..update(
          favoriteItemsVersionTable,
          FavoriteItemsVersionTableCompanion(version: Value(version)),
          where: (t) => t.userId.equals(userId),
        );
    });
    return true;
  });

  Future<void> clearAll() => transaction(() async {
    await delete(favoriteItemsVersionTable).go();
    await delete(favoriteItemsTable).go();
  });
}
