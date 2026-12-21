import 'package:fluxer_app/features/chat/utils/media/klipy_utils.dart';
import 'package:fluxer_app/features/chat/utils/media/tenor_utils.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/export.dart' as sdk;

enum FavoriteEmbedMedia { image, video, thumbnail }

enum FavoriteKindHint { sticker, link }

sealed class FavoriteTargetSource {
  const FavoriteTargetSource();
}

class FavoriteAttachmentSource extends FavoriteTargetSource {
  const FavoriteAttachmentSource({
    required this.channelId,
    required this.messageId,
    required this.attachmentId,
  });

  final String channelId;
  final String messageId;
  final String attachmentId;
}

class FavoriteEmbedSource extends FavoriteTargetSource {
  const FavoriteEmbedSource({
    required this.channelId,
    required this.messageId,
    required this.embedIndex,
    required this.embedMedia,
    this.provider,
    this.slug,
  });

  final String channelId;
  final String messageId;
  final int embedIndex;
  final FavoriteEmbedMedia embedMedia;
  final String? provider;
  final String? slug;
}

class FavoriteProviderSource extends FavoriteTargetSource {
  const FavoriteProviderSource({required this.provider, required this.slug});

  final String provider;
  final String slug;
}

class FavoriteUrlSource extends FavoriteTargetSource {
  const FavoriteUrlSource();
}

const Set<String> _kProviders = <String>{'klipy', 'tenor'};

class FavoriteTarget {
  const FavoriteTarget({
    required this.source,
    required this.url,
    required this.proxyUrl,
    required this.width,
    required this.height,
    required this.contentType,
    required this.name,
    required this.isGifv,
    this.placeholder,
    this.nameGenerated = false,
    this.media,
    this.altText,
    this.kindHint,
    this.tagHints = const <String>[],
  });

  final FavoriteTargetSource source;
  final String url;
  final String proxyUrl;
  final int width;
  final int height;
  final String contentType;
  final String? placeholder;
  final String name;
  final bool nameGenerated;
  final bool isGifv;
  final Map<String, sdk.GifMediaFormat>? media;
  final String? altText;
  final FavoriteKindHint? kindHint;
  final List<String> tagHints;

  ({String provider, String slug})? get _provider => switch (source) {
    FavoriteProviderSource(:final String provider, :final String slug) => (
      provider: provider,
      slug: slug,
    ),
    FavoriteEmbedSource(:final String? provider, :final String? slug)
        when provider != null &&
            provider.isNotEmpty &&
            slug != null &&
            slug.isNotEmpty =>
      (provider: provider, slug: slug),
    _ => null,
  };

  List<String> get keys => favoriteKeys(
    provider: _provider?.provider,
    slug: _provider?.slug,
    urls: <String?>[url],
    embed: switch (source) {
      FavoriteEmbedSource(
        :final String channelId,
        :final String messageId,
        :final int embedIndex,
      )
          when _provider == null =>
        (channelId: channelId, messageId: messageId, index: embedIndex),
      _ => null,
    },
  );

  sdk.FavoriteKind get kind => switch (kindHint) {
    FavoriteKindHint.sticker => sdk.FavoriteKind.sticker,
    FavoriteKindHint.link => sdk.FavoriteKind.link,
    null => isGifv ? sdk.FavoriteKind.gif : kindOfContentType(contentType),
  };
}

Map<String, Object?>? favoriteProviderSourceJson(
  String? provider,
  String? slug,
) {
  final String? name = provider?.toLowerCase();
  if (name == null ||
      slug == null ||
      slug.isEmpty ||
      !_kProviders.contains(name)) {
    return null;
  }
  return <String, Object?>{'type': 'provider', 'provider': name, 'slug': slug};
}

Map<String, Object?> _sourceJson(FavoriteTarget target) =>
    switch (target.source) {
      FavoriteAttachmentSource(
        :final String channelId,
        :final String messageId,
        :final String attachmentId,
      ) =>
        <String, Object?>{
          'type': 'attachment',
          'channel_id': channelId,
          'message_id': messageId,
          'attachment_id': attachmentId,
        },
      final FavoriteEmbedSource embed =>
        favoriteProviderSourceJson(embed.provider, embed.slug) ??
            <String, Object?>{
              'type': 'embed',
              'channel_id': embed.channelId,
              'message_id': embed.messageId,
              'embed_index': embed.embedIndex,
              'media': embed.embedMedia.name,
            },
      FavoriteProviderSource(:final String provider, :final String slug) =>
        favoriteProviderSourceJson(provider, slug) ??
            <String, Object?>{'type': 'url', 'url': target.url},
      FavoriteUrlSource() => <String, Object?>{
        'type': 'url',
        'url': target.url,
      },
    };

String _truncate(String value, int max) =>
    value.length > max ? value.substring(0, max) : value;

sdk.FavoriteItemRequest buildFavoriteRequest(
  FavoriteTarget target,
  String nonce, {
  DateTime? favoritedAt,
}) {
  final String name = _truncate(target.name.trim(), kFavoriteNameMaxLength);
  final String altText = _truncate(
    target.altText?.trim() ?? '',
    kFavoriteAltTextMaxLength,
  );
  final Map<String, Object?> json = <String, Object?>{
    'source': _sourceJson(target),
    if (name.isNotEmpty) 'name': name,
    if (altText.isNotEmpty) 'alt_text': altText,
    'tags': autoFavoriteTags(target.nameGenerated ? '' : name, target.tagHints),
    if (target.kindHint != null) 'kind': target.kindHint!.name,
    'preview': <String, Object?>{
      'width': target.width < 0 ? 0 : target.width,
      'height': target.height < 0 ? 0 : target.height,
      'content_type': target.contentType,
      'proxy_url': target.proxyUrl,
      'placeholder': target.placeholder,
    },
    if (favoritedAt != null)
      'favorited_at': favoritedAt.toUtc().toIso8601String(),
    'nonce': nonce,
  };
  return sdk.FavoriteItemRequest.patch(json);
}

FavoriteItemWire buildOptimisticWire(
  FavoriteTarget target,
  String nonce,
  DateTime favoritedAt,
) {
  final Map<String, Object?> source = _sourceJson(target);
  final String? altText = target.altText?.trim();
  return favoriteWireFromJson(<String, Object?>{
    'id': nonce,
    'kind': target.kind.json,
    'name': target.name,
    'alt_text': altText == null || altText.isEmpty ? null : altText,
    'tags': autoFavoriteTags(
      target.nameGenerated ? '' : target.name,
      target.tagHints,
    ),
    'url': target.url,
    'proxy_url': target.proxyUrl,
    'width': target.width > 0 ? target.width : null,
    'height': target.height > 0 ? target.height : null,
    'duration': null,
    'content_type': target.contentType,
    'content_hash': null,
    'placeholder': target.placeholder,
    'nsfw': false,
    'is_gifv': target.isGifv,
    'media': target.media?.map(
      (String key, sdk.GifMediaFormat value) =>
          MapEntry<String, Object?>(key, value.toJson()),
    ),
    'source': <String, Object?>{
      'type': source['type'],
      'channel_id': source['channel_id'],
      'message_id': source['message_id'],
      'attachment_id': source['attachment_id'],
      'embed_index': source['embed_index'],
      'embed_media': source['media'],
      'provider': source['provider'],
      'slug': source['slug'],
      'url': target.url,
    },
    'send_as': 'link',
    'status': 'resolving',
    'stored': false,
    'size': 0,
    'favorited_at': favoritedAt.toUtc().toIso8601String(),
    'last_used_at': null,
  });
}

FavoriteTarget favoriteTargetFromItem(FavoriteItemWire wire) {
  final sdk.FavoriteItemResponseSource source = wire.source;
  final FavoriteTargetSource targetSource;
  final String? provider = source.provider;
  final String? slug = source.slug;
  final String? channelId = source.channelId;
  final String? messageId = source.messageId;
  final String? attachmentId = source.attachmentId;
  final int? embedIndex = source.embedIndex;
  if (source.type == sdk.FavoriteItemResponseSourceTypeType.provider &&
      provider != null &&
      slug != null) {
    targetSource = FavoriteProviderSource(provider: provider, slug: slug);
  } else if (source.type == sdk.FavoriteItemResponseSourceTypeType.attachment &&
      channelId != null &&
      messageId != null &&
      attachmentId != null) {
    targetSource = FavoriteAttachmentSource(
      channelId: channelId,
      messageId: messageId,
      attachmentId: attachmentId,
    );
  } else if (source.type == sdk.FavoriteItemResponseSourceTypeType.embed &&
      channelId != null &&
      messageId != null &&
      embedIndex != null) {
    targetSource = FavoriteEmbedSource(
      channelId: channelId,
      messageId: messageId,
      embedIndex: embedIndex,
      embedMedia: switch (source.embedMedia?.json) {
        'video' => FavoriteEmbedMedia.video,
        'thumbnail' => FavoriteEmbedMedia.thumbnail,
        _ => FavoriteEmbedMedia.image,
      },
    );
  } else {
    targetSource = const FavoriteUrlSource();
  }
  return FavoriteTarget(
    source: targetSource,
    url: source.url ?? wire.url,
    proxyUrl: wire.proxyUrl ?? wire.url,
    width: wire.width ?? 0,
    height: wire.height ?? 0,
    contentType: wire.contentType ?? '',
    placeholder: wire.placeholder,
    name: wire.name,
    isGifv: wire.isGifv,
    media: wire.media,
    altText: wire.altText,
    kindHint: switch (wire.kind) {
      sdk.FavoriteKind.sticker => FavoriteKindHint.sticker,
      sdk.FavoriteKind.link => FavoriteKindHint.link,
      _ => null,
    },
    tagHints: wire.tags,
  );
}

String favoriteItemLink(FavoriteItem item) {
  final String? provider = item.source.provider?.toLowerCase();
  final String? slug = item.source.slug;
  if (provider != null && slug != null && slug.isNotEmpty) {
    if (provider == 'klipy') {
      return buildKlipyShareUrl(slug: slug);
    }
    if (provider == 'tenor') {
      return buildTenorShareUrl(slug);
    }
  }
  return item.source.url ?? item.url;
}

FavoriteTarget? attachmentFavoriteTarget({
  required String attachmentId,
  required String? url,
  required String? proxyUrl,
  required String? contentType,
  required int? width,
  required int? height,
  required String? placeholder,
  required bool isGifv,
  required AutoFavoriteName name,
  required bool forwarded,
  String? channelId,
  String? messageId,
  String? altText,
}) {
  final String resolved = url ?? proxyUrl ?? '';
  if (resolved.isEmpty || resolved.startsWith('blob:')) {
    return null;
  }
  final bool linked = !forwarded && channelId != null && messageId != null;
  return FavoriteTarget(
    source: linked
        ? FavoriteAttachmentSource(
            channelId: channelId,
            messageId: messageId,
            attachmentId: attachmentId,
          )
        : const FavoriteUrlSource(),
    url: resolved,
    proxyUrl: proxyUrl ?? resolved,
    width: width ?? 0,
    height: height ?? 0,
    contentType: contentType ?? '',
    placeholder: placeholder,
    name: name.name,
    nameGenerated: name.nameGenerated,
    tagHints: name.tagHints,
    isGifv: isGifv,
    altText: altText,
  );
}

String _kindContentType(sdk.FavoriteKind kind) => switch (kind) {
  sdk.FavoriteKind.video => 'video/*',
  sdk.FavoriteKind.audio => 'audio/*',
  sdk.FavoriteKind.gif => 'image/gif',
  sdk.FavoriteKind.link => 'text/html',
  _ => 'image/*',
};

FavoriteTarget? embedFavoriteTarget({
  required sdk.FavoriteKind kind,
  required AutoFavoriteName name,
  required bool isGifv,
  String? channelId,
  String? messageId,
  String? attachmentId,
  int? embedIndex,
  String? url,
  String? proxyUrl,
  int? width,
  int? height,
  String? provider,
  String? slug,
  String? altText,
  FavoriteKindHint? kindHint,
  String? contentType,
}) {
  if (channelId == null || messageId == null || url == null || url.isEmpty) {
    return null;
  }
  final FavoriteTargetSource source;
  if (attachmentId != null) {
    source = FavoriteAttachmentSource(
      channelId: channelId,
      messageId: messageId,
      attachmentId: attachmentId,
    );
  } else if (embedIndex != null) {
    source = FavoriteEmbedSource(
      channelId: channelId,
      messageId: messageId,
      embedIndex: embedIndex,
      embedMedia: isGifv || kind == sdk.FavoriteKind.video
          ? FavoriteEmbedMedia.video
          : FavoriteEmbedMedia.image,
      provider: provider,
      slug: slug,
    );
  } else {
    source = const FavoriteUrlSource();
  }
  return FavoriteTarget(
    source: source,
    url: url,
    proxyUrl: proxyUrl ?? url,
    width: width ?? 0,
    height: height ?? 0,
    contentType: contentType != null && contentType.isNotEmpty
        ? contentType
        : (isGifv ? 'video/mp4' : _kindContentType(kind)),
    name: name.name,
    nameGenerated: name.nameGenerated,
    tagHints: name.tagHints,
    isGifv: isGifv,
    altText: altText,
    kindHint: kindHint,
  );
}

FavoriteTarget? mediaFavoriteTarget(
  FluxerLocalizations l10n, {
  required sdk.FavoriteKind kind,
  required bool isGifv,
  String? channelId,
  String? messageId,
  String? attachmentId,
  int? embedIndex,
  String? url,
  String? proxyUrl,
  int? width,
  int? height,
  String? defaultName,
  String? altText,
  String? provider,
  String? slug,
  String? authorName,
}) {
  final sdk.FavoriteKind resolved = isGifv ? sdk.FavoriteKind.gif : kind;
  return embedFavoriteTarget(
    channelId: channelId,
    messageId: messageId,
    attachmentId: attachmentId,
    embedIndex: embedIndex,
    kind: resolved,
    url: url,
    proxyUrl: proxyUrl,
    width: width,
    height: height,
    name: autoFavoriteName(
      l10n,
      FavoriteNameHints(
        kind: resolved,
        description: altText,
        providerSlug: slug,
        filename: defaultName != null && defaultName.isNotEmpty
            ? defaultName
            : filenameFromUrl(url),
        authorName: authorName,
      ),
    ),
    altText: altText,
    isGifv: isGifv,
    provider: provider,
    slug: slug,
  );
}
