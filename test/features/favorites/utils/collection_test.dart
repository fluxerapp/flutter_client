import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/utils/collection.dart';
import 'package:fluxer_dart/export.dart' as sdk;

import '../support/favorite_fixtures.dart';

FavoriteItem _item(
  String id, {
  String name = 'Cat',
  String kind = 'image',
  List<String> tags = const <String>[],
  String favoritedAt = '2026-12-01T10:00:00.000Z',
  String? lastUsedAt,
  int size = 1024,
}) => FavoriteItem(
  favoriteWireFixture(
    id: id,
    name: name,
    kind: kind,
    tags: tags,
    favoritedAt: favoritedAt,
    lastUsedAt: lastUsedAt,
    size: size,
  ),
);

List<String> _ids(Iterable<FavoriteItem> items) =>
    items.map((FavoriteItem item) => item.id).toList();

void main() {
  final List<FavoriteItem> items = <FavoriteItem>[
    _item('1', name: 'Banana', size: 50),
    _item(
      '2',
      name: 'apple',
      kind: 'gif',
      favoritedAt: '2026-12-03T10:00:00.000Z',
      lastUsedAt: '2026-12-04T10:00:00.000Z',
      size: 10,
    ),
    _item(
      '3',
      name: 'Cherry pie',
      tags: <String>['dessert'],
      favoritedAt: '2026-12-02T10:00:00.000Z',
      size: 500,
    ),
  ];

  test('sorts by added, used, name and size', () {
    expect(_ids(sortFavoriteItems(items, FavoriteSort.added)), <String>[
      '2',
      '3',
      '1',
    ]);
    expect(_ids(sortFavoriteItems(items, FavoriteSort.used)), <String>[
      '2',
      '3',
      '1',
    ]);
    expect(_ids(sortFavoriteItems(items, FavoriteSort.name)), <String>[
      '2',
      '1',
      '3',
    ]);
    expect(_ids(sortFavoriteItems(items, FavoriteSort.size)), <String>[
      '3',
      '1',
      '2',
    ]);
  });

  test('filters by kind and ranks name matches above tag matches', () {
    expect(
      _ids(filterFavoriteItems(items, kind: sdk.FavoriteKind.gif, query: '')),
      <String>['2'],
    );
    final List<FavoriteItem> extra = <FavoriteItem>[
      ...items,
      _item('4', name: 'Dessert', favoritedAt: '2026-11-01T10:00:00.000Z'),
    ];
    expect(
      _ids(filterFavoriteItems(extra, kind: null, query: 'dessert')),
      <String>['4', '3'],
    );
    expect(_ids(filterFavoriteItems(items, kind: null, query: 'pie')), <String>[
      '3',
    ]);
  });

  test('merges remote results without duplicates or removed items', () {
    final List<FavoriteItem> merged = mergeFavoritesResults(
      <FavoriteItem>[items[0]],
      <FavoriteItem>[items[0], items[1], items[2]],
      removedIds: <String>{'3'},
    );
    expect(_ids(merged), <String>['1', '2']);
  });
}
