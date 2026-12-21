import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fluxer_app/features/favorites/data/items_repository.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_dart/export.dart' as sdk;

Map<String, Object?> favoriteWireJsonFixture({
  required String id,
  String kind = 'image',
  String name = 'Cat',
  List<String> tags = const <String>[],
  String? altText,
  String url = 'https://cdn.example.com/cat.png',
  String favoritedAt = '2026-12-01T10:00:00.000Z',
  String? lastUsedAt,
  int size = 1024,
  String status = 'ready',
  Map<String, Object?>? source,
}) => <String, Object?>{
  'id': id,
  'kind': kind,
  'name': name,
  'alt_text': altText,
  'tags': tags,
  'url': url,
  'proxy_url': url,
  'width': 320,
  'height': 240,
  'duration': null,
  'content_type': kind == 'gif' ? 'image/gif' : 'image/png',
  'content_hash': null,
  'placeholder': null,
  'nsfw': false,
  'is_gifv': kind == 'gif',
  'media': null,
  'source':
      source ??
      <String, Object?>{
        'type': 'url',
        'channel_id': null,
        'message_id': null,
        'attachment_id': null,
        'embed_index': null,
        'embed_media': null,
        'provider': null,
        'slug': null,
        'url': url,
      },
  'send_as': 'attachment',
  'status': status,
  'stored': false,
  'size': size,
  'favorited_at': favoritedAt,
  'last_used_at': lastUsedAt,
};

FavoriteItemWire favoriteWireFixture({
  required String id,
  String kind = 'image',
  String name = 'Cat',
  List<String> tags = const <String>[],
  String? altText,
  String? url,
  String favoritedAt = '2026-12-01T10:00:00.000Z',
  String? lastUsedAt,
  int size = 1024,
  String status = 'ready',
}) => favoriteWireFromJson(
  favoriteWireJsonFixture(
    id: id,
    kind: kind,
    name: name,
    tags: tags,
    altText: altText,
    url: url ?? 'https://cdn.example.com/$id.png',
    favoritedAt: favoritedAt,
    lastUsedAt: lastUsedAt,
    size: size,
    status: status,
  ),
);

sdk.FavoritesStateResponse favoritesStateFixture({
  String version = '10',
  bool ready = true,
  String mode = 'local',
  int total = 0,
}) => sdk.FavoritesStateResponse.fromJson(<String, Object?>{
  'version': version,
  'mode': mode,
  'total': total,
  'ram_limit': 5000,
  'ready': ready,
});

class FakeFavoriteItemsRepository implements FavoriteItemsRepository {
  FakeFavoriteItemsRepository({this.state, List<FavoriteItemWire>? bootItems})
    : bootItems = bootItems ?? <FavoriteItemWire>[];

  sdk.FavoritesStateResponse? state;
  List<FavoriteItemWire> bootItems;
  final List<String> unfavorited = <String>[];
  final List<List<String>> bulkUnfavorited = <List<String>>[];
  final List<({String nonce, FavoriteTarget target})> favorited =
      <({String nonce, FavoriteTarget target})>[];
  final List<({String id, String? name, List<String>? tags})> edits =
      <({String id, String? name, List<String>? tags})>[];
  FavoriteItemWire Function(FavoriteTarget target, String nonce)? onFavorite;
  Exception? failUnfavorite;
  Exception? failFavorite;
  int bootCalls = 0;
  Completer<void>? bootGate;
  FavoritesCacheSnapshot? cache;
  final List<
    ({
      Map<String, FavoriteItemWire> items,
      Map<String, FavoriteItemWire>? previous,
    })
  >
  cacheWrites =
      <
        ({
          Map<String, FavoriteItemWire> items,
          Map<String, FavoriteItemWire>? previous,
        })
      >[];

  @override
  Future<sdk.FavoritesStateResponse> fetchState() async => state!;

  @override
  Future<List<FavoriteItemWire>> fetchBootItems() async {
    bootCalls++;
    await bootGate?.future;
    return bootItems;
  }

  @override
  Future<FavoriteItemsPage> fetchPage({
    sdk.FavoriteKind? kind,
    String? cursor,
    int limit = 200,
  }) async => (items: bootItems, nextCursor: null);

  @override
  Future<List<FavoriteItemWire>> fetchAll() async => bootItems;

  @override
  Future<FavoritesSearchPage> search(
    String query, {
    required int limit,
    sdk.FavoriteKind? kind,
  }) async => (items: <FavoriteItemWire>[], partial: false, scanned: 0);

  @override
  Future<FavoriteItemWire> favorite(
    FavoriteTarget target,
    String nonce, {
    DateTime? favoritedAt,
  }) async {
    favorited.add((nonce: nonce, target: target));
    final Exception? failure = failFavorite;
    if (failure != null) {
      throw failure;
    }
    return onFavorite!(target, nonce);
  }

  final List<String> addedLinks = <String>[];
  ({FavoriteItemWire wire, bool created}) Function(String url)? onAddLink;
  Completer<void>? addLinkGate;

  @override
  Future<({FavoriteItemWire wire, bool created})> addLink(
    FavoriteTarget target,
    String nonce, {
    CancelToken? cancelToken,
  }) async {
    addedLinks.add(target.url);
    await addLinkGate?.future;
    return onAddLink!(target.url);
  }

  final List<Map<String, Object?>> imported = <Map<String, Object?>>[];
  ({FavoriteItemWire wire, bool created}) Function(Map<String, Object?> body)?
  onImport;
  final List<({String id, String filename, int length})> restored =
      <({String id, String filename, int length})>[];

  @override
  Future<({FavoriteItemWire wire, bool created})> importItem(
    Map<String, Object?> body,
  ) async {
    imported.add(body);
    return onImport!(body);
  }

  @override
  Future<FavoriteItemWire> edit(
    String itemId, {
    String? name,
    String? Function()? altText,
    List<String>? tags,
  }) async {
    edits.add((id: itemId, name: name, tags: tags));
    final FavoriteItemWire current = bootItems.firstWhere(
      (FavoriteItemWire wire) => wire.id == itemId,
      orElse: () => favoriteWireFixture(id: itemId),
    );
    return favoriteWireWith(current, name: name, altText: altText, tags: tags);
  }

  @override
  Future<void> unfavorite(String itemId) async {
    final Exception? failure = failUnfavorite;
    if (failure != null) {
      throw failure;
    }
    unfavorited.add(itemId);
  }

  @override
  Future<void> bulkUnfavorite(List<String> itemIds) async {
    bulkUnfavorited.add(itemIds);
  }

  final List<({String filename, String contentType, int length})> uploads =
      <({String filename, String contentType, int length})>[];
  Future<FavoriteUploadResult> Function(String filename)? onUpload;

  @override
  Future<FavoriteUploadResult> uploadFile({
    required Stream<List<int>> data,
    required int length,
    required String contentType,
    required String filename,
    CancelToken? cancelToken,
    void Function(int sent)? onProgress,
  }) async {
    await data.drain<void>();
    uploads.add((filename: filename, contentType: contentType, length: length));
    onProgress?.call(length);
    final Future<FavoriteUploadResult> Function(String filename)? handler =
        onUpload;
    if (handler != null) {
      return await handler(filename);
    }
    return (
      item: favoriteWireFromJson(
        favoriteWireJsonFixture(
          id: '9${uploads.length}',
          name: filename,
          source: <String, Object?>{
            'type': 'upload',
            'channel_id': null,
            'message_id': null,
            'attachment_id': null,
            'embed_index': null,
            'embed_media': null,
            'provider': null,
            'slug': null,
            'url': null,
          },
        )..['stored'] = true,
      ),
      created: true,
    );
  }

  @override
  Future<FavoriteItemWire> restoreFile(
    String itemId, {
    required Uint8List data,
    required String contentType,
    required String filename,
  }) async {
    restored.add((id: itemId, filename: filename, length: data.length));
    return favoriteWireFromJson(
      favoriteWireJsonFixture(id: itemId)..['stored'] = true,
    );
  }

  @override
  Future<FavoritesCacheSnapshot?> readCache(String userId) async => cache;

  @override
  Future<void> writeCache({
    required String userId,
    required String version,
    required Map<String, FavoriteItemWire> items,
    Map<String, FavoriteItemWire>? previous,
  }) async {
    cacheWrites.add((items: items, previous: previous));
    cache = (version: version, items: items.values.toList());
  }
}
