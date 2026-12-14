const String kFavoritesArchiveFormat = 'fluxer-favorites';
const int kFavoritesArchiveVersion = 1;
const String kFavoritesManifestName = 'manifest.json';
const String kFavoritesRemovedFolder = 'Removed';
const int kFavoritesRemovedKeepDays = 30;

String? _string(Object? value) =>
    value is String && value.isNotEmpty ? value : null;

int? _int(Object? value) =>
    value is num && value.isFinite && value >= 0 ? value.toInt() : null;

num? _num(Object? value) =>
    value is num && value.isFinite && value >= 0 ? value : null;

Map<String, Object?> _map(Object? value) =>
    value is Map ? value.cast<String, Object?>() : const <String, Object?>{};

class FavoritesManifestSource {
  const FavoritesManifestSource({
    this.channelId,
    this.messageId,
    this.attachmentId,
    this.embedIndex,
    this.provider,
    this.slug,
    this.url,
  });

  factory FavoritesManifestSource.fromJson(Object? raw) {
    final Map<String, Object?> json = _map(raw);
    return FavoritesManifestSource(
      channelId: _string(json['channel_id']),
      messageId: _string(json['message_id']),
      attachmentId: _string(json['attachment_id']),
      embedIndex: _int(json['embed_index']),
      provider: _string(json['provider']),
      slug: _string(json['slug']),
      url: _string(json['url']),
    );
  }

  final String? channelId;
  final String? messageId;
  final String? attachmentId;
  final int? embedIndex;
  final String? provider;
  final String? slug;
  final String? url;

  Map<String, Object?> toJson() => <String, Object?>{
    'channel_id': channelId,
    'message_id': messageId,
    'attachment_id': attachmentId,
    'embed_index': embedIndex,
    'provider': provider,
    'slug': slug,
    'url': url,
  };
}

class FavoritesManifestItem {
  const FavoritesManifestItem({
    required this.id,
    required this.kind,
    required this.name,
    required this.tags,
    required this.url,
    required this.source,
    required this.favoritedAt,
    this.altText,
    this.file,
    this.sha256,
    this.size,
    this.width,
    this.height,
    this.duration,
    this.contentType,
    this.sendAs = 'link',
  });

  factory FavoritesManifestItem.fromJson(Map<String, Object?> json) =>
      FavoritesManifestItem(
        id: _string(json['id']) ?? '',
        kind: _string(json['kind']) ?? 'image',
        name: json['name'] is String ? json['name']! as String : '',
        tags: <String>[
          if (json['tags'] is List)
            for (final Object? tag in json['tags']! as List<Object?>)
              if (tag is String) tag,
        ],
        altText: _string(json['alt_text']),
        file: _string(json['file']),
        sha256: _string(json['sha256']),
        size: _int(json['size']),
        width: _int(json['width']),
        height: _int(json['height']),
        duration: _num(json['duration']),
        contentType: _string(json['content_type']),
        url: _string(json['url']) ?? '',
        source: FavoritesManifestSource.fromJson(json['source']),
        sendAs: json['send_as'] == 'attachment' ? 'attachment' : 'link',
        favoritedAt: _string(json['favorited_at']) ?? '',
      );

  final String id;
  final String kind;
  final String name;
  final List<String> tags;
  final String? altText;
  final String? file;
  final String? sha256;
  final int? size;
  final int? width;
  final int? height;
  final num? duration;
  final String? contentType;
  final String url;
  final FavoritesManifestSource source;
  final String sendAs;
  final String favoritedAt;

  FavoritesManifestItem withFile(String? file, {String? sha256, int? size}) =>
      FavoritesManifestItem(
        id: id,
        kind: kind,
        name: name,
        tags: tags,
        altText: altText,
        file: file,
        sha256: sha256,
        size: size,
        width: width,
        height: height,
        duration: duration,
        contentType: contentType,
        url: url,
        source: source,
        sendAs: sendAs,
        favoritedAt: favoritedAt,
      );

  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    'kind': kind,
    'name': name,
    'tags': tags,
    'alt_text': altText,
    'file': file,
    'sha256': sha256,
    'size': size,
    'width': width,
    'height': height,
    'duration': duration,
    'content_type': contentType,
    'url': url,
    'source': source.toJson(),
    'send_as': sendAs,
    'favorited_at': favoritedAt,
  };
}

int compareManifestNewestFirst(
  FavoritesManifestItem a,
  FavoritesManifestItem b,
) => b.favoritedAt.compareTo(a.favoritedAt);

Map<String, Object?> favoritesManifestJson({
  required List<FavoritesManifestItem> items,
  required String exportedAt,
  String? accountId,
}) => <String, Object?>{
  'format': kFavoritesArchiveFormat,
  'version': kFavoritesArchiveVersion,
  'exported_at': exportedAt,
  'account_id': ?accountId,
  'items': <Map<String, Object?>>[
    for (final FavoritesManifestItem item in items) item.toJson(),
  ],
};
