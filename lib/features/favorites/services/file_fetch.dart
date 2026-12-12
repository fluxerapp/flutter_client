import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/attachment_request_auth.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const List<String> _kPreferredFormats = <String>['mp4', 'webm', 'gif'];

final Provider<FavoritesFileFetcher> favoritesFileFetcherProvider =
    Provider<FavoritesFileFetcher>((Ref ref) => FavoritesFileFetcher());

class FavoritesFileFetcher {
  FavoritesFileFetcher({Dio? dio})
    : _dio =
          dio ??
          (Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 30),
              receiveTimeout: const Duration(minutes: 2),
            ),
          )..interceptors.add(AttachmentAuthInterceptor()));

  final Dio _dio;

  Dio get dio => _dio;

  Future<String?> fileUrl(FavoriteItemWire wire) async {
    if (wire.kind == sdk.FavoriteKind.link) {
      return wire.proxyUrl;
    }
    final Map<String, sdk.GifMediaFormat>? media = wire.media;
    if (media != null) {
      for (final String key in _kPreferredFormats) {
        final String? src = media[key]?.proxySrc;
        if (src != null && src.isNotEmpty) {
          return src;
        }
      }
    }
    final sdk.FavoriteItemResponseSourceTypeType type = wire.source.type;
    if (wire.stored ||
        type == sdk.FavoriteItemResponseSourceTypeType.attachment ||
        type == sdk.FavoriteItemResponseSourceTypeType.embed) {
      return await AttachmentRequestAuth.fileTokenUrl(wire.url);
    }
    return wire.proxyUrl ?? wire.url;
  }

  Future<bool> downloadTo(FavoriteItemWire wire, String target) async {
    final String? url = await fileUrl(wire);
    if (url == null || url.isEmpty) {
      return false;
    }
    await _dio.download(url, target);
    return true;
  }
}
