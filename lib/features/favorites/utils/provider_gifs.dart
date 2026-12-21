import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const Set<String> _kProviderGifProviders = <String>{'klipy', 'tenor'};
const List<String> _kProviderGifDomains = <String>['klipy.com', 'tenor.com'];

bool _isProviderGifUrl(String? url) {
  if (url == null) {
    return false;
  }
  final String host = Uri.tryParse(url)?.host.toLowerCase() ?? '';
  return host.isNotEmpty &&
      _kProviderGifDomains.any(
        (String domain) => host == domain || host.endsWith('.$domain'),
      );
}

bool isProviderGif(FavoriteItem item) {
  if (item.kind != sdk.FavoriteKind.gif) {
    return false;
  }
  if (_kProviderGifProviders.contains(item.source.provider?.toLowerCase())) {
    return true;
  }
  return _isProviderGifUrl(item.source.url) ||
      _isProviderGifUrl(item.url) ||
      (item.media?.values.any(
            (sdk.GifMediaFormat format) => _isProviderGifUrl(format.src),
          ) ??
          false);
}

Iterable<FavoriteItem> withoutProviderGifs(Iterable<FavoriteItem> items) =>
    items.where((FavoriteItem item) => !isProviderGif(item));
