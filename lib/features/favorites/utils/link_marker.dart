import 'package:fluxer_app/core/api/attachment_request_auth.dart';
import 'package:fluxer_app/core/media/fluxer_media_cdn.dart';
import 'package:fluxer_app/features/chat/utils/media/attachment_url_refresh.dart';

const String _kFavoriteLinkFragment = '#favourite';
final RegExp _kBrokenPercentEncoding = RegExp('%(?![0-9a-fA-F]{2})');

bool _isAttachmentUrl(String url) =>
    AttachmentRequestAuth.isApiAttachmentUrl(url) ||
    isAttachmentCdnUrl(url, fluxerMediaCdn);

String markFavoriteLink(String url) =>
    !url.contains('#') && _isAttachmentUrl(url)
    ? '$url$_kFavoriteLinkFragment'
    : url;

String? favoriteLinkFilename(String url) {
  if (!url.endsWith(_kFavoriteLinkFragment) || !_isAttachmentUrl(url)) {
    return null;
  }
  final Uri? parsed = Uri.tryParse(url);
  if (parsed == null ||
      parsed.fragment != _kFavoriteLinkFragment.substring(1)) {
    return null;
  }
  final String path = parsed.path;
  final String segment = path.substring(path.lastIndexOf('/') + 1);
  if (_kBrokenPercentEncoding.hasMatch(segment)) {
    return segment;
  }
  try {
    return Uri.decodeComponent(segment);
  } on FormatException {
    return segment;
  }
}
