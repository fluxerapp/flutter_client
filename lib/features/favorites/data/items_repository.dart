import 'dart:convert';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fluxer_app/core/database/daos/favorite_items_dao.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/utils/request_retry.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const int _kExportPageSize = 500;
const int _kBackgroundCodecThreshold = 256;
const int _kRestoreRetries = 4;
const Duration _kRestoreRetryDelay = Duration(seconds: 1);

typedef FavoriteItemsPage = ({
  List<FavoriteItemWire> items,
  String? nextCursor,
});

typedef FavoritesSearchPage = ({
  List<FavoriteItemWire> items,
  bool partial,
  int scanned,
});

typedef FavoriteUploadResult = ({FavoriteItemWire item, bool created});

typedef FavoritesCacheSnapshot = ({
  String version,
  List<FavoriteItemWire> items,
});

class FavoriteItemsRepository {
  FavoriteItemsRepository({
    required this._client,
    required this._dio,
    required this._database,
  });

  final sdk.FluxerClient _client;
  final Dio _dio;
  final FluxerDatabase _database;

  sdk.FavoritesApi get _api => _client.favorites;

  Future<sdk.FavoritesStateResponse> fetchState() => _api.getFavoritesState();

  Future<List<FavoriteItemWire>> fetchBootItems() async {
    final List<FavoriteItemWire> items = <FavoriteItemWire>[];
    String? cursor;
    do {
      final sdk.FavoriteItemListResponse page = await _api.bootFavoriteItems(
        cursor: cursor,
      );
      items.addAll(page.items);
      cursor = page.nextCursor;
    } while (cursor != null);
    return items;
  }

  Future<FavoriteItemsPage> fetchPage({
    sdk.FavoriteKind? kind,
    String? cursor,
    int limit = 200,
  }) async {
    final sdk.AnyFavoriteItemListResponse response = await _api
        .listFavoriteItems(cursor: cursor, limit: limit, kind: kind?.json);
    final sdk.AnyFavoriteItemListResponseFavoriteItemListResponse page =
        response.toFavoriteItemListResponse();
    return (items: page.items, nextCursor: page.nextCursor);
  }

  Future<List<FavoriteItemWire>> fetchAll() async {
    final List<FavoriteItemWire> items = <FavoriteItemWire>[];
    String? cursor;
    do {
      final FavoriteItemsPage page = await fetchPage(
        cursor: cursor,
        limit: _kExportPageSize,
      );
      items.addAll(page.items);
      cursor = page.nextCursor;
    } while (cursor != null);
    return items;
  }

  Future<FavoritesSearchPage> search(
    String query, {
    required int limit,
    sdk.FavoriteKind? kind,
  }) async {
    final sdk.AnyFavoritesSearchResponse response = await _api
        .searchFavoriteItems(q: query, kind: kind?.json, limit: limit);
    final sdk.AnyFavoritesSearchResponseFavoritesSearchResponse page = response
        .toFavoritesSearchResponse();
    return (items: page.items, partial: page.partial, scanned: page.scanned);
  }

  Future<FavoriteItemWire> favorite(
    FavoriteTarget target,
    String nonce, {
    DateTime? favoritedAt,
  }) async {
    final sdk.AnyFavoriteItemResponse response = await _api.favoriteItem(
      body: buildFavoriteRequest(target, nonce, favoritedAt: favoritedAt),
    );
    return favoriteWireFromJson(response.toJson());
  }

  Future<({FavoriteItemWire wire, bool created})> addLink(
    FavoriteTarget target,
    String nonce, {
    CancelToken? cancelToken,
  }) async {
    for (int attempt = 0; ; attempt++) {
      try {
        final Response<Map<String, dynamic>> response = await _dio
            .post<Map<String, dynamic>>(
              '/users/@me/favorites',
              data: buildFavoriteRequest(target, nonce).toJson(),
              cancelToken: cancelToken,
            );
        return (
          wire: favoriteWireFromJson(response.data!),
          created: response.statusCode != 200,
        );
      } on Object catch (error) {
        if (attempt >= _kRestoreRetries ||
            !isRetryableRequestError(error) ||
            (cancelToken?.isCancelled ?? false)) {
          rethrow;
        }
        await Future.any(<Future<Object?>>[
          Future<void>.delayed(retryBackoff(_kRestoreRetryDelay, attempt)),
          ?cancelToken?.whenCancel,
        ]);
      }
    }
  }

  Future<({FavoriteItemWire wire, bool created})> importItem(
    Map<String, Object?> body,
  ) async {
    final Response<Map<String, dynamic>> response = await _dio
        .post<Map<String, dynamic>>('/users/@me/favorites', data: body);
    return (
      wire: favoriteWireFromJson(response.data!),
      created: response.statusCode != 200,
    );
  }

  Future<FavoriteItemWire> edit(
    String itemId, {
    String? name,
    String? Function()? altText,
    List<String>? tags,
  }) async {
    final sdk.AnyFavoriteItemResponse response = await _api.updateFavoriteItem(
      itemId: itemId,
      body: sdk.UpdateFavoriteItemRequest.patch(<String, Object?>{
        'name': ?name,
        if (altText != null) 'alt_text': altText(),
        'tags': ?tags,
      }),
    );
    return favoriteWireFromJson(response.toJson());
  }

  Future<void> unfavorite(String itemId) => _api.unfavoriteItem(itemId: itemId);

  Future<void> bulkUnfavorite(List<String> itemIds) => _api.bulkUnfavoriteItems(
    body: sdk.BulkUnfavoriteRequest(itemIds: itemIds),
  );

  Future<FavoriteItemWire> restoreFile(
    String itemId, {
    required Uint8List data,
    required String contentType,
    required String filename,
  }) async {
    for (int attempt = 0; ; attempt++) {
      try {
        final Response<Map<String, dynamic>> response = await _dio
            .put<Map<String, dynamic>>(
              '/users/@me/favorites/$itemId/file',
              data: Stream<List<int>>.value(data),
              options: Options(
                contentType: contentType,
                headers: <String, Object>{
                  Headers.contentLengthHeader: data.length,
                  'X-Filename': Uri.encodeComponent(filename),
                },
              ),
            );
        return favoriteWireFromJson(response.data!);
      } on Object catch (error) {
        if (attempt >= _kRestoreRetries || !isRetryableRequestError(error)) {
          rethrow;
        }
        await Future<void>.delayed(retryBackoff(_kRestoreRetryDelay, attempt));
      }
    }
  }

  Future<FavoriteUploadResult> uploadFile({
    required Stream<List<int>> data,
    required int length,
    required String contentType,
    required String filename,
    CancelToken? cancelToken,
    void Function(int sent)? onProgress,
  }) async {
    final Response<Map<String, dynamic>> response = await _dio
        .post<Map<String, dynamic>>(
          '/users/@me/favorites/upload',
          data: data,
          cancelToken: cancelToken,
          onSendProgress: onProgress == null
              ? null
              : (int sent, int _) => onProgress(sent),
          options: Options(
            contentType: contentType,
            headers: <String, Object>{
              Headers.contentLengthHeader: length,
              'X-Filename': Uri.encodeComponent(filename),
            },
          ),
        );
    return (
      item: favoriteWireFromJson(response.data!),
      created: response.statusCode == 201,
    );
  }

  Future<FavoritesCacheSnapshot?> readCache(String userId) async {
    final FavoriteItemsCacheRecord? record = await _database.favoriteItemsDao
        .read(userId);
    if (record == null) {
      return null;
    }
    final List<FavoriteItemWire> items =
        record.items.length < _kBackgroundCodecThreshold
        ? _decodeWires(record.items)
        : await _decodeWiresInBackground(record.items);
    return (version: record.version, items: items);
  }

  Future<void> writeCache({
    required String userId,
    required String version,
    required Map<String, FavoriteItemWire> items,
    Map<String, FavoriteItemWire>? previous,
  }) async {
    if (previous != null) {
      final List<FavoriteItemWire> changed = <FavoriteItemWire>[
        for (final MapEntry<String, FavoriteItemWire> entry in items.entries)
          if (!identical(previous[entry.key], entry.value)) entry.value,
      ];
      final bool applied = await _database.favoriteItemsDao.apply(
        userId: userId,
        version: version,
        upserts: await _encodeWires(changed),
        deletes: <String>[
          for (final String id in previous.keys)
            if (!items.containsKey(id)) id,
        ],
      );
      if (applied) {
        return;
      }
    }
    await _database.favoriteItemsDao.write(
      userId: userId,
      version: version,
      items: await _encodeWires(items.values.toList()),
    );
  }
}

List<FavoriteItemWire> _decodeWires(List<String> rows) => <FavoriteItemWire>[
  for (final String row in rows)
    favoriteWireFromJson(jsonDecode(row) as Map<String, Object?>),
];

Future<List<FavoriteItemWire>> _decodeWiresInBackground(List<String> rows) =>
    Isolate.run(() => _decodeWires(rows), debugName: 'favorites-cache-read');

Map<String, String> _encodeWireMap(
  List<FavoriteItemWire> wires,
) => <String, String>{
  for (final FavoriteItemWire wire in wires) wire.id: jsonEncode(wire.toJson()),
};

Future<Map<String, String>> _encodeWires(List<FavoriteItemWire> wires) =>
    wires.length < _kBackgroundCodecThreshold
    ? Future<Map<String, String>>.value(_encodeWireMap(wires))
    : Isolate.run(
        () => _encodeWireMap(wires),
        debugName: 'favorites-cache-write',
      );
