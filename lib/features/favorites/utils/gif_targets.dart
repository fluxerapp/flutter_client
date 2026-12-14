import 'package:fluxer_app/features/chat/data/favorite_media_repository.dart';
import 'package:fluxer_app/features/chat/domain/gif_selection.dart';
import 'package:fluxer_app/features/chat/utils/media/gif_media_selection.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const String _kGifContentType = 'video/mp4';

FavoriteTarget gifPickerFavoriteTarget(GifPickerGif gif) {
  final String slug = gifShareId(gif).trim();
  final String proxyUrl = gif.proxySrc.trim().isNotEmpty
      ? gif.proxySrc
      : gif.src.trim().isNotEmpty
      ? gif.src
      : gif.url;
  return FavoriteTarget(
    source: slug.isEmpty
        ? const FavoriteUrlSource()
        : FavoriteProviderSource(provider: gif.provider.name, slug: slug),
    url: gif.url,
    proxyUrl: proxyUrl,
    width: gif.width,
    height: gif.height,
    contentType: _kGifContentType,
    name: gif.title,
    isGifv: true,
    media: gif.media,
  );
}

GifPickerGif gifPickerGifFromFavorite(FavoriteItem item) {
  final String? provider = item.source.provider?.toLowerCase();
  final String slug = item.source.slug?.trim() ?? '';
  final String proxyUrl = item.proxyUrl ?? item.url;
  final int width = item.width ?? 0;
  final int height = item.height ?? 0;
  final sdk.GifMediaFormat preview = gifPreviewMediaForPicker(
    src: proxyUrl,
    proxySrc: proxyUrl,
    width: width,
    height: height,
    media: item.media,
  );
  return GifPickerGif(
    provider: provider == GifProviderKind.klipy.name
        ? GifProviderKind.klipy
        : GifProviderKind.tenor,
    id: slug,
    title: item.name,
    url: favoriteItemLink(item),
    src: preview.src,
    proxySrc: preview.proxySrc,
    width: preview.width > 0 ? preview.width : width,
    height: preview.height > 0 ? preview.height : height,
    slug: slug,
    media: item.media,
    placeholder: item.placeholder,
  );
}
