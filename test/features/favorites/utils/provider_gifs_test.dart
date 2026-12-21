import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/utils/provider_gifs.dart';

import '../support/favorite_fixtures.dart';

FavoriteItem _gif({
  String url = 'https://cdn.example.com/a.gif',
  String? provider,
}) => FavoriteItem(
  favoriteWireFromJson(
    favoriteWireJsonFixture(
      id: '1',
      kind: 'gif',
      url: url,
      source: <String, Object?>{
        'type': provider == null ? 'url' : 'provider',
        'channel_id': null,
        'message_id': null,
        'attachment_id': null,
        'embed_index': null,
        'embed_media': null,
        'provider': provider,
        'slug': provider == null ? null : 'wave',
        'url': url,
      },
    ),
  ),
);

void main() {
  test('Klipy and Tenor GIFs count as provider GIFs', () {
    expect(isProviderGif(_gif(provider: 'klipy')), isTrue);
    expect(isProviderGif(_gif(provider: 'Tenor')), isTrue);
  });

  test('GIFs hosted by a provider count by their address', () {
    expect(isProviderGif(_gif(url: 'https://media.tenor.com/a.gif')), isTrue);
    expect(isProviderGif(_gif(url: 'https://static.klipy.com/a.gif')), isTrue);
    expect(isProviderGif(_gif(url: 'https://notklipy.com/a.gif')), isFalse);
  });

  test('other GIFs and other kinds do not count', () {
    expect(isProviderGif(_gif()), isFalse);
    expect(
      isProviderGif(
        FavoriteItem(
          favoriteWireFixture(id: '2', url: 'https://media.tenor.com/a.png'),
        ),
      ),
      isFalse,
    );
    expect(
      withoutProviderGifs(<FavoriteItem>[
        _gif(),
        _gif(provider: 'klipy'),
      ]).length,
      1,
    );
  });
}
