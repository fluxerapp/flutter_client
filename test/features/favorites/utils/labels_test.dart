import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/utils/labels.dart';
import 'package:fluxer_app/features/favorites/utils/media.dart';

import '../../../helpers/test_l10n.dart';
import '../support/favorite_fixtures.dart';

void main() {
  test('meta line shows kind and size, or file missing', () {
    final FavoriteItem item = FavoriteItem(
      favoriteWireFixture(id: '1', size: 40000),
    );
    expect(
      favoriteMetaLine(testL10n, item),
      testL10n.favoriteItemsMeta(testL10n.favoriteItemsKindImage, '39.1 kB'),
    );
    final FavoriteItem missing = FavoriteItem(
      favoriteWireFixture(id: '2', status: 'unavailable'),
    );
    expect(
      favoriteMetaLine(testL10n, missing),
      testL10n.favoriteItemsFileMissing,
    );
  });

  test('picker meta line lists up to three tags', () {
    final FavoriteItem item = FavoriteItem(
      favoriteWireFixture(id: '1', tags: <String>['a', 'b', 'c', 'd']),
    );
    expect(
      favoritePickerMetaLine(testL10n, item),
      testL10n.favoriteItemsMeta(testL10n.favoriteItemsKindImage, 'a, b, c'),
    );
  });

  test('host strips www', () {
    expect(favoriteHost('https://www.youtube.com/watch?v=1'), 'youtube.com');
    expect(favoriteHost(null), isNull);
  });

  test('tile source asks the media proxy for a snapped webp width', () {
    final FavoriteItem item = FavoriteItem(favoriteWireFixture(id: '1'));
    final String src = favoriteTileSrc(item, cssWidth: 150);
    expect(Uri.parse(src).queryParameters['format'], 'webp');
    expect(Uri.parse(src).queryParameters['width'], '160');
  });

  test('tile aspect is clamped', () {
    final FavoriteItem item = FavoriteItem(favoriteWireFixture(id: '1'));
    expect(favoriteTileAspect(item), closeTo(0.75, 0.001));
  });
}
