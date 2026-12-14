import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/domain/gif_selection.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/utils/gif_targets.dart';
import 'package:fluxer_dart/export.dart' as sdk;

import '../support/favorite_fixtures.dart';

const GifPickerGif _gif = GifPickerGif(
  provider: GifProviderKind.klipy,
  id: 'dancing-cat',
  title: 'Dancing cat',
  url: 'https://klipy.com/gifs/dancing-cat',
  src: 'https://static.klipy.com/dancing-cat.mp4',
  proxySrc: 'https://media.example.com/dancing-cat.mp4',
  width: 200,
  height: 150,
  slug: 'dancing-cat',
);

FavoriteItem _item({
  required String id,
  required String kind,
  String favoritedAt = '2026-12-01T10:00:00.000Z',
  Map<String, Object?>? source,
}) => FavoriteItem(
  favoriteWireFromJson(
    favoriteWireJsonFixture(
      id: id,
      kind: kind,
      favoritedAt: favoritedAt,
      url: 'https://cdn.example.com/$id.mp4',
      source: source,
    ),
  ),
);

void main() {
  test('gifPickerFavoriteTarget uses a provider source and key', () {
    final FavoriteTarget target = gifPickerFavoriteTarget(_gif);
    final FavoriteProviderSource source =
        target.source as FavoriteProviderSource;
    expect(source.provider, 'klipy');
    expect(source.slug, 'dancing-cat');
    expect(target.kind, sdk.FavoriteKind.gif);
    expect(target.proxyUrl, 'https://media.example.com/dancing-cat.mp4');
    expect(target.keys.first, 'p:klipy:dancing-cat');
  });

  test('a provider gif favorite maps back to a matching picker gif', () {
    final FavoriteItem item = _item(
      id: '9',
      kind: 'gif',
      source: <String, Object?>{
        'type': 'provider',
        'provider': 'klipy',
        'slug': 'dancing-cat',
        'url': 'https://klipy.com/gifs/dancing-cat',
      },
    );
    final GifPickerGif gif = gifPickerGifFromFavorite(item);
    expect(gif.provider, GifProviderKind.klipy);
    expect(gif.slug, 'dancing-cat');
    expect(item.keys.contains(gifPickerFavoriteTarget(gif).keys.first), isTrue);
  });
}
