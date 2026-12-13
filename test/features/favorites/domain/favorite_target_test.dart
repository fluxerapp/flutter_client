import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_dart/export.dart' as sdk;

import '../support/favorite_fixtures.dart';

Map<String, Object?> _wire(FavoriteTarget target, String nonce) =>
    jsonDecode(jsonEncode(buildFavoriteRequest(target, nonce).toJson()))
        as Map<String, Object?>;

const AutoFavoriteName _name = AutoFavoriteName(
  name: 'Happy cat',
  nameGenerated: false,
  tagHints: <String>[],
);

void main() {
  test('attachment targets send an attachment source with a preview', () {
    final FavoriteTarget target = attachmentFavoriteTarget(
      attachmentId: '30',
      url: 'https://cdn.example.com/attachments/1/2/cat.png?ex=1&is=2&hm=3',
      proxyUrl: 'https://media.example.com/cat.png',
      contentType: 'image/png',
      width: 640,
      height: 480,
      placeholder: 'abc',
      isGifv: false,
      name: _name,
      forwarded: false,
      channelId: '10',
      messageId: '20',
    )!;
    final Map<String, Object?> json = _wire(target, '99');
    expect(json['source'], <String, Object?>{
      'type': 'attachment',
      'channel_id': '10',
      'message_id': '20',
      'attachment_id': '30',
    });
    expect(json['name'], 'Happy cat');
    expect(json['tags'], <String>['happy', 'cat']);
    expect(json['nonce'], '99');
    expect((json['preview']! as Map)['width'], 640);
    expect(target.keys, <String>[
      'u:https://cdn.example.com/attachments/1/2/cat.png',
    ]);
  });

  test('forwarded attachments fall back to a url source', () {
    final FavoriteTarget target = attachmentFavoriteTarget(
      attachmentId: '30',
      url: 'https://cdn.example.com/cat.png',
      proxyUrl: null,
      contentType: 'image/png',
      width: null,
      height: null,
      placeholder: null,
      isGifv: false,
      name: _name,
      forwarded: true,
      channelId: '10',
      messageId: '20',
    )!;
    expect(_wire(target, '1')['source'], <String, Object?>{
      'type': 'url',
      'url': 'https://cdn.example.com/cat.png',
    });
  });

  test('provider GIF embeds send the provider source and key', () {
    final FavoriteTarget target = embedFavoriteTarget(
      kind: sdk.FavoriteKind.gif,
      name: _name,
      isGifv: true,
      channelId: '10',
      messageId: '20',
      embedIndex: 0,
      url: 'https://klipy.com/gifs/happy-cat-123',
      provider: 'Klipy',
      slug: 'happy-cat-123',
    )!;
    expect(_wire(target, '1')['source'], <String, Object?>{
      'type': 'provider',
      'provider': 'klipy',
      'slug': 'happy-cat-123',
    });
    expect(target.keys.first, 'p:klipy:happy-cat-123');
    expect(target.kind, sdk.FavoriteKind.gif);
  });

  test('embed targets and items share a key by message and embed', () {
    final FavoriteTarget target = embedFavoriteTarget(
      kind: sdk.FavoriteKind.gif,
      name: _name,
      isGifv: true,
      channelId: '10',
      messageId: '20',
      embedIndex: 2,
      url: 'https://example.com/cat.mp4',
    )!;
    expect(target.keys.first, 'e:10:20:2');
    final Map<String, Object?> json = favoriteWireJsonFixture(
      id: '1',
      kind: 'gif',
      url: 'https://other.example.com/cat.mp4',
      source: <String, Object?>{
        'type': 'embed',
        'channel_id': '10',
        'message_id': '20',
        'attachment_id': null,
        'embed_index': 2,
        'embed_media': 'video',
        'provider': null,
        'slug': null,
        'url': 'https://other.example.com/cat.mp4',
      },
    );
    final FavoriteItem item = FavoriteItem(favoriteWireFromJson(json));
    expect(item.keys.first, 'e:10:20:2');
  });

  test('sticker hints set the kind', () {
    final FavoriteTarget target = embedFavoriteTarget(
      kind: sdk.FavoriteKind.image,
      name: _name,
      isGifv: false,
      channelId: '10',
      messageId: '20',
      url: 'https://cdn.example.com/stickers/1.webp',
      kindHint: FavoriteKindHint.sticker,
    )!;
    expect(target.kind, sdk.FavoriteKind.sticker);
    expect(_wire(target, '1')['kind'], 'sticker');
  });

  test('optimistic wires look like resolving items', () {
    final FavoriteTarget target = embedFavoriteTarget(
      kind: sdk.FavoriteKind.video,
      name: _name,
      isGifv: false,
      channelId: '10',
      messageId: '20',
      embedIndex: 2,
      url: 'https://cdn.example.com/clip.mp4',
    )!;
    final FavoriteItem item = FavoriteItem(
      buildOptimisticWire(target, '77', DateTime.utc(2026, 12, 12)),
      optimistic: true,
    );
    expect(item.id, '77');
    expect(item.kind, sdk.FavoriteKind.video);
    expect(item.isResolving, isTrue);
    expect(item.source.embedIndex, 2);
  });

  test('targets rebuilt from items keep their source', () {
    final FavoriteItemWire wire = favoriteWireFromJson(
      favoriteWireJsonFixture(
        id: '5',
        source: <String, Object?>{
          'type': 'attachment',
          'channel_id': '10',
          'message_id': '20',
          'attachment_id': '30',
          'embed_index': null,
          'embed_media': null,
          'provider': null,
          'slug': null,
          'url': 'https://cdn.example.com/cat.png',
        },
      ),
    );
    final FavoriteTarget target = favoriteTargetFromItem(wire);
    expect(target.source, isA<FavoriteAttachmentSource>());
    expect(target.url, 'https://cdn.example.com/cat.png');
  });
}
