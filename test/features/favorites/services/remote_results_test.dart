import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/data/items_repository.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/services/remote_results.dart';
import 'package:fluxer_dart/export.dart' as sdk;

import '../support/favorite_fixtures.dart';

class _PagingRepository extends FakeFavoriteItemsRepository {
  final List<String?> cursors = <String?>[];
  final List<String> queries = <String>[];

  @override
  Future<FavoriteItemsPage> fetchPage({
    sdk.FavoriteKind? kind,
    String? cursor,
    int limit = 200,
  }) async {
    cursors.add(cursor);
    if (cursor == '10') {
      return (
        items: <FavoriteItemWire>[favoriteWireFixture(id: '9')],
        nextCursor: '9',
      );
    }
    return (items: <FavoriteItemWire>[], nextCursor: null);
  }

  @override
  Future<FavoritesSearchPage> search(
    String query, {
    sdk.FavoriteKind? kind,
    int limit = 25,
  }) async {
    queries.add(query);
    return (
      items: <FavoriteItemWire>[favoriteWireFixture(id: '42', name: query)],
      partial: true,
      scanned: 5000,
    );
  }
}

void main() {
  test('paging starts from the oldest held item and stops at the end', () {
    fakeAsync((FakeAsync async) {
      final _PagingRepository repository = _PagingRepository();
      final FavoritesRemoteResults remote = FavoritesRemoteResults(
        () => repository,
      )..update(enabled: true, query: '', kind: null, oldestHeldId: '10');
      expect(remote.exhausted, isFalse);
      remote.loadMore();
      async.flushMicrotasks();
      expect(remote.items.map((FavoriteItem item) => item.id), <String>['9']);
      remote.loadMore();
      async.flushMicrotasks();
      expect(repository.cursors, <String?>['10', '9']);
      expect(remote.exhausted, isTrue);
      remote.dispose();
    });
  });

  test('search is debounced and reports partial scans', () {
    fakeAsync((FakeAsync async) {
      final _PagingRepository repository = _PagingRepository();
      final FavoritesRemoteResults remote =
          FavoritesRemoteResults(() => repository)
            ..update(enabled: true, query: 'ca', kind: null, oldestHeldId: null)
            ..update(
              enabled: true,
              query: 'cat',
              kind: null,
              oldestHeldId: null,
            );
      expect(remote.pending, isTrue);
      async.elapse(const Duration(milliseconds: 200));
      expect(repository.queries, <String>['cat']);
      expect(remote.items.single.id, '42');
      expect(remote.partial, isTrue);
      expect(remote.scanned, 5000);
      expect(remote.pending, isFalse);
      remote.dispose();
    });
  });

  test('a one letter query or a complete collection does not search', () {
    fakeAsync((FakeAsync async) {
      final _PagingRepository repository = _PagingRepository();
      final FavoritesRemoteResults remote = FavoritesRemoteResults(
        () => repository,
      )..update(enabled: true, query: 'c', kind: null, oldestHeldId: null);
      async.elapse(const Duration(milliseconds: 200));
      remote.update(
        enabled: false,
        query: 'cat',
        kind: null,
        oldestHeldId: null,
      );
      async.elapse(const Duration(milliseconds: 200));
      expect(repository.queries, isEmpty);
      expect(remote.items, isEmpty);
      remote.dispose();
    });
  });
}
