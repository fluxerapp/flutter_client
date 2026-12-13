import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/utils/media.dart';
import 'package:fluxer_app/features/ui/media_viewer/attachment_item.dart';
import 'package:fluxer_dart/export.dart' as sdk;

AttachmentMediaViewerItem? favoriteViewerItem(FavoriteItem item) {
  if (item.isUnavailable ||
      item.kind == sdk.FavoriteKind.audio ||
      item.kind == sdk.FavoriteKind.link) {
    return null;
  }
  final FavoritePreviewSource preview = favoritePreviewOf(item);
  final bool gif = item.kind == sdk.FavoriteKind.gif;
  final String src = gif ? preview.src : (item.proxyUrl ?? item.url);
  if (src.isEmpty) {
    return null;
  }
  final bool video =
      item.kind == sdk.FavoriteKind.video ||
      (gif && (item.contentType.startsWith('video/') || preview.isVideo));
  return AttachmentMediaViewerItem(
    url: item.url.isEmpty ? src : item.url,
    proxyUrl: src,
    filename: item.name,
    width: item.width,
    height: item.height,
    contentType: video
        ? (item.contentType.startsWith('video/')
              ? item.contentType
              : 'video/mp4')
        : (item.contentType.isEmpty ? null : item.contentType),
    description: item.altText,
    animated: gif,
    thumbHash: item.placeholder,
  );
}
