import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../features/bookmarks/bookmark_fixtures.dart';
import '../../features/favorites/support/favorite_fixtures.dart';
import '../../helpers/open_test_database.dart';

void main() {
  test('favorite item events reach their callbacks', () async {
    final List<String> calls = <String>[];
    final GatewayEventHandler handler = GatewayEventHandler(
      database: openTestDatabase(),
      onFavoriteItemCreate: (FavoriteItemCreateEvent event) =>
          calls.add('create ${event.item.id} ${event.nonce}'),
      onFavoriteItemsChange:
          (List<FavoriteItemResponse> items, String? version) =>
              calls.add('change ${items.length} $version'),
      onFavoriteItemDelete: (FavoriteItemDeleteEvent event) =>
          calls.add('delete ${event.itemIds.join(',')}'),
      onFavoritesStateUpdate: (FavoritesStateUpdateEvent event) =>
          calls.add('state ${event.state.version} ${event.resync}'),
    );
    await handler.handle(
      FavoriteItemCreateEvent(
        item: favoriteWireFixture(id: '1'),
        nonce: 'n',
      ),
    );
    await handler.handle(
      FavoriteItemUpdateEvent(
        item: favoriteWireFixture(id: '1'),
        version: '2',
      ),
    );
    await handler.handle(
      FavoriteItemsUpdateEvent(
        items: <FavoriteItemResponse>[
          favoriteWireFixture(id: '1'),
          favoriteWireFixture(id: '3'),
        ],
        version: '3',
      ),
    );
    await handler.handle(
      const FavoriteItemDeleteEvent(itemIds: <String>['1', '3']),
    );
    await handler.handle(
      FavoritesStateUpdateEvent(
        state: favoritesStateFixture(version: '4'),
        resync: true,
      ),
    );
    await pumpEventQueue();

    expect(calls, <String>[
      'create 1 n',
      'change 1 2',
      'change 2 3',
      'delete 1,3',
      'state 4 true',
    ]);
  });

  test('bookmark item events keep the saved message rows in sync', () async {
    final database = openTestDatabase();
    final List<String> calls = <String>[];
    final GatewayEventHandler handler = GatewayEventHandler(
      database: database,
      onSavedMessageItemCreate: (SavedMessageItemResponse item) =>
          calls.add('create ${item.id}'),
      onSavedMessageItemDelete: (SavedMessageItemDeleteEvent event) =>
          calls.add('delete ${event.itemIds.single}'),
    );
    await handler.handle(
      SavedMessageItemCreateEvent(
        item: bookmarkFixture(id: '700', messageId: '50'),
      ),
    );
    expect(await database.savedMessageDao.isSaved('50'), isTrue);

    await handler.handle(
      const SavedMessageItemDeleteEvent(
        itemIds: <String>['700'],
        messageIds: <String>['50'],
      ),
    );
    await pumpEventQueue();
    expect(await database.savedMessageDao.isSaved('50'), isFalse);
    expect(calls, <String>['create 700', 'delete 700']);
  });

  test('a bookmark resync forgets every saved message row', () async {
    final database = openTestDatabase();
    await database.savedMessageDao.addSavedMessage('51');
    await GatewayEventHandler(database: database).handle(
      const SavedMessageItemDeleteEvent(
        itemIds: <String>[],
        messageIds: <String>[],
        resync: true,
      ),
    );
    expect(await database.savedMessageDao.isSaved('51'), isFalse);
  });
}
