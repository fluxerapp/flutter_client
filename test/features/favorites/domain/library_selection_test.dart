import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/library_selection.dart';

import '../support/favorite_fixtures.dart';

void main() {
  final List<FavoriteItem> items = <FavoriteItem>[
    for (final String id in <String>['1', '2', '3', '4', '5'])
      FavoriteItem(favoriteWireFixture(id: id)),
  ];

  FavoritesLibrarySelection selection() {
    final FavoritesLibrarySelection value = FavoritesLibrarySelection()
      ..sync(visible: items, known: items)
      ..start();
    addTearDown(value.dispose);
    return value;
  }

  test('shift selects the range from the last toggled item', () {
    final FavoritesLibrarySelection value = selection()
      ..toggle(items[1])
      ..toggle(items[3], shift: true);
    expect(value.ids, <String>{'2', '3', '4'});
    expect(value.someChecked, isTrue);
    expect(value.allChecked, isFalse);
  });

  test('toggle all selects every visible item, then clears', () {
    final FavoritesLibrarySelection value = selection()..toggleAll();
    expect(value.allChecked, isTrue);
    value.toggleAll();
    expect(value.count, 0);
  });

  test('sync drops items that are gone', () {
    final FavoritesLibrarySelection value = selection()
      ..toggle(items[0])
      ..toggle(items[4]);
    expect(
      value.sync(visible: items.sublist(1), known: items.sublist(1)),
      isTrue,
    );
    expect(value.ids, <String>{'5'});
    expect(value.selectedItems.single.id, '5');
  });

  test('stop clears the selection', () {
    final FavoritesLibrarySelection value = selection()
      ..toggle(items[0])
      ..stop();
    expect(value.selecting, isFalse);
    expect(value.count, 0);
  });
}
