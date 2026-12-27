import 'package:fluxer_app/features/chat/utils/media/attachment_url_signature.dart';
import 'package:fluxer_dart/export.dart' as sdk;

typedef FavoriteItemWire = sdk.FavoriteItemResponse;

final RegExp _slugIdSuffix = RegExp(r'-[A-Za-z0-9]{5,}$');

typedef FavoriteEmbedKey = ({String? channelId, String? messageId, int? index});

List<String> favoriteKeys({
  required Iterable<String?> urls,
  String? provider,
  String? slug,
  FavoriteEmbedKey? embed,
}) {
  final List<String> keys = <String>[];
  if (embed != null) {
    final String? channelId = embed.channelId;
    final String? messageId = embed.messageId;
    final int? index = embed.index;
    if (channelId != null &&
        channelId.isNotEmpty &&
        messageId != null &&
        messageId.isNotEmpty &&
        index != null) {
      keys.add('e:$channelId:$messageId:$index');
    }
  }
  if (provider != null &&
      provider.isNotEmpty &&
      slug != null &&
      slug.isNotEmpty) {
    keys.add('p:${provider.toLowerCase()}:$slug');
  }
  for (final String? url in urls) {
    if (url != null && url.isNotEmpty) {
      keys.add('u:${stripAttachmentSignature(url.trim())}');
    }
  }
  return keys;
}

String? filenameFromUrl(String? url) {
  if (url == null || url.isEmpty) {
    return null;
  }
  final Uri? uri = Uri.tryParse(url);
  if (uri == null || !uri.hasScheme) {
    return null;
  }
  final String path = uri.path;
  final String last = path.substring(path.lastIndexOf('/') + 1);
  if (last.isEmpty) {
    return null;
  }
  try {
    return Uri.decodeComponent(last);
  } on FormatException {
    return last;
  }
}

String _slugWords(String? slug) {
  if (slug == null || slug.isEmpty) {
    return '';
  }
  return slug.replaceAll(_slugIdSuffix, '').replaceAll(RegExp('[-_]+'), ' ');
}

class FavoriteItem {
  FavoriteItem(this.wire, {this.optimistic = false, String? renderKey})
    : renderKey = renderKey ?? wire.id,
      filename = filenameFromUrl(wire.source.url ?? wire.url) ?? '',
      favoritedAt = wire.favoritedAt.millisecondsSinceEpoch,
      lastUsedAt = wire.lastUsedAt?.millisecondsSinceEpoch,
      keys = favoriteKeys(
        provider: wire.source.provider,
        slug: wire.source.slug,
        urls: <String?>[wire.source.url],
        embed: wire.source.type == sdk.FavoriteItemResponseSourceTypeType.embed
            ? (
                channelId: wire.source.channelId,
                messageId: wire.source.messageId,
                index: wire.source.embedIndex,
              )
            : null,
      ) {
    haystack = <String>[
      wire.name,
      ...wire.tags,
      wire.altText ?? '',
      filename,
      _slugWords(wire.source.slug),
    ].join('\n').toLowerCase();
  }

  final FavoriteItemWire wire;
  final bool optimistic;
  final String renderKey;
  final String filename;
  final int favoritedAt;
  final int? lastUsedAt;
  final List<String> keys;
  late final String haystack;

  String get id => wire.id;
  sdk.FavoriteKind get kind => wire.kind;
  String get name => wire.name;
  String? get altText => wire.altText;
  List<String> get tags => wire.tags;
  String get url => wire.url;
  String? get proxyUrl => wire.proxyUrl;
  int? get width => wire.width;
  int? get height => wire.height;
  double? get duration => wire.duration?.toDouble();
  String get contentType => wire.contentType ?? '';
  String? get contentHash => wire.contentHash;
  String? get placeholder => wire.placeholder;
  bool get nsfw => wire.nsfw;
  bool get isGifv => wire.isGifv;
  Map<String, sdk.GifMediaFormat>? get media => wire.media;
  sdk.FavoriteItemResponseSource get source => wire.source;
  String get sendAs => wire.sendAs;
  sdk.FavoriteItemStatus get status => wire.status;
  bool get stored => wire.stored;
  int get size => wire.size;

  int get rankAt => lastUsedAt == null || lastUsedAt! < favoritedAt
      ? favoritedAt
      : lastUsedAt!;

  bool get isUnavailable => status == sdk.FavoriteItemStatus.unavailable;

  bool get isResolving => status == sdk.FavoriteItemStatus.resolving;

  ({String channelId, String messageId})? get sourceMessageLink {
    final String? channelId = source.channelId;
    final String? messageId = source.messageId;
    if (channelId == null || messageId == null) {
      return null;
    }
    return (channelId: channelId, messageId: messageId);
  }

  double get aspectRatio {
    final int? w = width;
    final int? h = height;
    if (w == null || h == null || w <= 0 || h <= 0) {
      return 1;
    }
    return w / h;
  }
}

FavoriteItemWire favoriteWireFromJson(Map<String, Object?> json) =>
    sdk.FavoriteItemResponse.fromJson(json);

FavoriteItemWire favoriteWireWith(
  FavoriteItemWire wire, {
  String? id,
  String? name,
  String? Function()? altText,
  List<String>? tags,
  String? url,
  String? proxyUrl,
  Map<String, sdk.GifMediaFormat>? media,
  sdk.FavoriteItemResponseSource? source,
}) => sdk.FavoriteItemResponse(
  id: id ?? wire.id,
  kind: wire.kind,
  name: name ?? wire.name,
  altText: altText == null ? wire.altText : altText(),
  tags: tags ?? wire.tags,
  url: url ?? wire.url,
  proxyUrl: proxyUrl ?? wire.proxyUrl,
  width: wire.width,
  height: wire.height,
  duration: wire.duration,
  contentType: wire.contentType,
  contentHash: wire.contentHash,
  placeholder: wire.placeholder,
  nsfw: wire.nsfw,
  isGifv: wire.isGifv,
  media: media ?? wire.media,
  source: source ?? wire.source,
  sendAs: wire.sendAs,
  status: wire.status,
  stored: wire.stored,
  keptUntil: wire.keptUntil,
  copyExpired: wire.copyExpired,
  size: wire.size,
  favoritedAt: wire.favoritedAt,
  lastUsedAt: wire.lastUsedAt,
);

Iterable<String> favoriteWireUrls(FavoriteItemWire wire) sync* {
  yield wire.url;
  if (wire.proxyUrl case final String proxyUrl) {
    yield proxyUrl;
  }
  if (wire.source.url case final String sourceUrl) {
    yield sourceUrl;
  }
  for (final sdk.GifMediaFormat format
      in wire.media?.values ?? const <sdk.GifMediaFormat>[]) {
    yield format.src;
    yield format.proxySrc;
  }
}

FavoriteItemWire favoriteWireWithUrls(
  FavoriteItemWire wire,
  Map<String, String> fresh,
) {
  if (!favoriteWireUrls(wire).any(fresh.containsKey)) {
    return wire;
  }
  String swap(String url) => fresh[url] ?? url;
  final sdk.FavoriteItemResponseSource source = wire.source;
  final String? sourceUrl = source.url;
  return favoriteWireWith(
    wire,
    url: swap(wire.url),
    proxyUrl: wire.proxyUrl == null ? null : swap(wire.proxyUrl!),
    media: wire.media?.map(
      (String key, sdk.GifMediaFormat format) =>
          MapEntry<String, sdk.GifMediaFormat>(
            key,
            sdk.GifMediaFormat(
              src: swap(format.src),
              proxySrc: swap(format.proxySrc),
              width: format.width,
              height: format.height,
            ),
          ),
    ),
    source: sourceUrl == null
        ? null
        : sdk.FavoriteItemResponseSource(
            type: source.type,
            channelId: source.channelId,
            messageId: source.messageId,
            attachmentId: source.attachmentId,
            embedIndex: source.embedIndex,
            embedMedia: source.embedMedia,
            provider: source.provider,
            slug: source.slug,
            url: swap(sourceUrl),
          ),
  );
}
