import 'package:fluxer_app/features/chat/utils/media/media_proxy_url.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const List<int> _kProxySizes = <int>[
  16,
  20,
  22,
  24,
  28,
  32,
  40,
  44,
  48,
  56,
  60,
  64,
  80,
  96,
  100,
  128,
  160,
  240,
  256,
  300,
  320,
  480,
  512,
  600,
  640,
  1024,
  1280,
  1536,
  2048,
  3072,
  4096,
];

const List<String> _kPreviewFormatPriority = <String>[
  'tinywebm',
  'tinymp4',
  'mediumwebm',
  'mediummp4',
  'webm',
  'mp4',
  'loopedmp4',
  'nanowebm',
  'nanomp4',
  'tinywebp',
  'tinygif',
  'mediumwebp',
  'webp',
  'mediumgif',
  'gif',
  'nanowebp',
  'nanogif',
];

final RegExp _videoFile = RegExp(r'\.(mp4|webm)(\?|$)', caseSensitive: false);

typedef FavoritePreviewSource = ({
  String src,
  bool isVideo,
  bool proxied,
  bool fromMedia,
});

int _snapProxySize(double cssPixels, double devicePixelRatio) {
  final double target = cssPixels * devicePixelRatio;
  for (final int size in _kProxySizes) {
    if (target <= size) {
      return size;
    }
  }
  return _kProxySizes.last;
}

bool _usable(sdk.GifMediaFormat format) =>
    format.src.isNotEmpty &&
    format.proxySrc.isNotEmpty &&
    format.width > 0 &&
    format.height > 0;

int _formatClass(String key) {
  if (key.contains('mp4') || key.contains('webm')) {
    return 0;
  }
  if (key.contains('webp') || key.contains('gif')) {
    return 1;
  }
  return 2;
}

int _priority(String key) {
  final int index = _kPreviewFormatPriority.indexOf(key);
  return index == -1 ? _kPreviewFormatPriority.length : index;
}

sdk.GifMediaFormat? _bestFormat(
  Map<String, sdk.GifMediaFormat>? media,
  double deviceWidth,
) {
  if (media == null || media.isEmpty) {
    return null;
  }
  final List<MapEntry<String, sdk.GifMediaFormat>> candidates =
      <MapEntry<String, sdk.GifMediaFormat>>[
        for (final MapEntry<String, sdk.GifMediaFormat> entry in media.entries)
          if (_usable(entry.value) && _formatClass(entry.key) == 1) entry,
      ];
  if (candidates.isEmpty) {
    return null;
  }
  final List<MapEntry<String, sdk.GifMediaFormat>> filling =
      <MapEntry<String, sdk.GifMediaFormat>>[
        for (final MapEntry<String, sdk.GifMediaFormat> entry in candidates)
          if (entry.value.width >= deviceWidth) entry,
      ];
  final List<MapEntry<String, sdk.GifMediaFormat>> pool = filling.isNotEmpty
      ? filling
      : candidates;
  final int direction = filling.isNotEmpty ? 1 : -1;
  pool.sort((a, b) {
    final int byWidth = direction * a.value.width.compareTo(b.value.width);
    if (byWidth != 0) {
      return byWidth;
    }
    final int byPriority = _priority(a.key).compareTo(_priority(b.key));
    return byPriority != 0 ? byPriority : a.key.compareTo(b.key);
  });
  return pool.first.value;
}

FavoritePreviewSource favoritePreviewOf(
  FavoriteItem item, {
  double cssWidth = 200,
  double devicePixelRatio = 1,
}) {
  final sdk.GifMediaFormat? best = _bestFormat(
    item.media,
    cssWidth * devicePixelRatio,
  );
  if (best != null) {
    return (
      src: best.proxySrc.isNotEmpty ? best.proxySrc : best.src,
      isVideo: _videoFile.hasMatch(best.src),
      proxied: best.proxySrc.isNotEmpty,
      fromMedia: true,
    );
  }
  final String? proxy = item.proxyUrl;
  return (
    src: proxy ?? item.url,
    isVideo: item.contentType.startsWith('video/'),
    proxied: proxy != null,
    fromMedia: false,
  );
}

bool favoriteIsGifPreview(FavoriteItem item, FavoritePreviewSource preview) =>
    !preview.isVideo &&
    (preview.fromMedia || item.contentType.toLowerCase().contains('gif'));

String favoriteTileSrc(
  FavoriteItem item, {
  required double cssWidth,
  double devicePixelRatio = 1,
  bool animate = false,
}) {
  final FavoritePreviewSource preview = favoritePreviewOf(
    item,
    cssWidth: cssWidth,
    devicePixelRatio: devicePixelRatio,
  );
  final String url = preview.src;
  if (url.isEmpty || !preview.proxied) {
    return url;
  }
  final int size = _snapProxySize(cssWidth, devicePixelRatio);
  if (favoriteIsGifPreview(item, preview)) {
    return animate
        ? buildMediaProxyUrl(
            stripMediaProxyFormat(url),
            width: size,
            animated: true,
          )
        : buildMediaProxyUrl(
            stripMediaProxyFormat(url),
            format: 'webp',
            width: size,
            animated: false,
          );
  }
  return buildMediaProxyUrl(url, format: 'webp', width: size);
}

String? favoriteThumbUrl(
  FavoriteItem item, {
  double cssWidth = 96,
  double devicePixelRatio = 1,
}) {
  if (item.kind == sdk.FavoriteKind.audio || item.isUnavailable) {
    return null;
  }
  if (item.kind == sdk.FavoriteKind.link && item.proxyUrl == null) {
    return null;
  }
  final String url = favoriteTileSrc(
    item,
    cssWidth: cssWidth,
    devicePixelRatio: devicePixelRatio,
  );
  return url.isEmpty ? null : url;
}

double favoriteTileAspect(FavoriteItem item) {
  final int? width = item.width;
  final int? height = item.height;
  if (width == null || height == null || width <= 0 || height <= 0) {
    return 1;
  }
  return (height / width).clamp(0.4, 2.5);
}
