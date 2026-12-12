import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const int _kLinkAltTextMaxLength = 500;
const String _kStickerContentType = 'image/webp';

String? _nonEmpty(String? value) {
  final String? trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}

bool _isGifvAttachment(Attachment attachment) =>
    attachment.isVideo &&
    (attachment.flags & MessageAttachmentFlagBits.isAnimated) != 0;

FavoriteTarget? messageAttachmentFavoriteTarget(
  FluxerLocalizations l10n, {
  required Message message,
  required Attachment attachment,
  bool? forwarded,
}) {
  if (!attachment.isSavableMedia) {
    return null;
  }
  final bool isGifv = _isGifvAttachment(attachment);
  final bool isForwarded =
      forwarded ??
      !message.attachments.any(
        (Attachment candidate) => candidate.id == attachment.id,
      );
  return attachmentFavoriteTarget(
    attachmentId: attachment.id,
    url: _nonEmpty(attachment.url),
    proxyUrl: _nonEmpty(attachment.proxyUrl),
    contentType: attachment.contentType,
    width: attachment.width,
    height: attachment.height,
    placeholder: attachment.placeholder,
    isGifv: isGifv,
    name: autoFavoriteName(
      l10n,
      FavoriteNameHints(
        kind: isGifv
            ? sdk.FavoriteKind.gif
            : kindOfContentType(attachment.contentType),
        attachmentTitle: attachment.title,
        description: attachment.description,
        filename: attachment.filename,
        authorName: _nonEmpty(message.authorName),
      ),
    ),
    altText: attachment.description,
    forwarded: isForwarded,
    channelId: message.channelId,
    messageId: message.id,
  );
}

EmbedMedia? _embedMedia(Embed embed) => embed.type == EmbedType.gifv
    ? embed.video ?? embed.image ?? embed.thumbnail
    : embed.image ?? embed.video ?? embed.audio ?? embed.thumbnail;

FavoriteTarget? messageEmbedFavoriteTarget(
  FluxerLocalizations l10n, {
  required Message message,
  required int embedIndex,
}) {
  if (embedIndex < 0 || embedIndex >= message.embeds.length) {
    return null;
  }
  final Embed embed = message.embeds[embedIndex];
  final EmbedMedia? media = _embedMedia(embed);
  if (media == null) {
    return null;
  }
  final String mediaUrl = media.url.trim();
  final String? proxyUrl = _nonEmpty(media.proxyUrl);
  final bool isGifv = embed.type == EmbedType.gifv || media.isAnimated;
  final sdk.FavoriteKind kind = identical(media, embed.video)
      ? sdk.FavoriteKind.video
      : identical(media, embed.audio)
      ? sdk.FavoriteKind.audio
      : sdk.FavoriteKind.image;
  final String? pageUrl = _nonEmpty(embed.url);
  final String url = embed.type == EmbedType.gifv && pageUrl != null
      ? pageUrl
      : mediaUrl;
  return mediaFavoriteTarget(
    l10n,
    channelId: message.channelId,
    messageId: message.id,
    embedIndex: embedIndex,
    kind: kind,
    isGifv: isGifv,
    url: url.isEmpty ? null : url,
    proxyUrl: proxyUrl ?? (mediaUrl.isEmpty ? null : mediaUrl),
    width: media.width,
    height: media.height,
    defaultName: _nonEmpty(embed.title),
    authorName: _nonEmpty(message.authorName),
  );
}

FavoriteTarget? messageMediaFavoriteItemTarget(
  FluxerLocalizations l10n, {
  required Message message,
  Attachment? attachment,
  int? embedIndex,
}) {
  if (attachment != null) {
    return messageAttachmentFavoriteTarget(
      l10n,
      message: message,
      attachment: attachment,
    );
  }
  if (embedIndex != null) {
    return messageEmbedFavoriteTarget(
      l10n,
      message: message,
      embedIndex: embedIndex,
    );
  }
  return null;
}

FavoriteTarget? messageLinkFavoriteTarget(
  FluxerLocalizations l10n, {
  required Message message,
  required String url,
}) {
  final String trimmed = url.trim();
  if (trimmed.isEmpty) {
    return null;
  }
  final Embed? embed = message.embeds
      .where((Embed candidate) => candidate.url == trimmed)
      .firstOrNull;
  final String? description = _nonEmpty(embed?.description);
  return embedFavoriteTarget(
    channelId: message.channelId,
    messageId: message.id,
    kind: sdk.FavoriteKind.link,
    kindHint: FavoriteKindHint.link,
    url: trimmed,
    proxyUrl:
        _nonEmpty(embed?.thumbnail?.proxyUrl) ??
        _nonEmpty(embed?.image?.proxyUrl),
    name: autoFavoriteName(
      l10n,
      FavoriteNameHints(
        kind: sdk.FavoriteKind.link,
        embedTitle: embed?.title,
        authorName: _nonEmpty(message.authorName),
      ),
    ),
    isGifv: false,
    altText: description == null
        ? null
        : description.length > _kLinkAltTextMaxLength
        ? description.substring(0, _kLinkAltTextMaxLength)
        : description,
  );
}

FavoriteTarget? messageStickerFavoriteTarget({
  required Message message,
  required MessageSticker sticker,
}) {
  return embedFavoriteTarget(
    channelId: message.channelId,
    messageId: message.id,
    kind: sdk.FavoriteKind.sticker,
    kindHint: FavoriteKindHint.sticker,
    url: FluxerMediaUrl.sticker(id: sticker.id, animated: sticker.animated),
    name: AutoFavoriteName(
      name: sticker.name,
      nameGenerated: false,
      tagHints: const <String>[],
    ),
    isGifv: false,
    contentType: _kStickerContentType,
  );
}
