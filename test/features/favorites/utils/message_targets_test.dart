import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/utils/message_targets.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart' as sdk;

import '../../../helpers/test_l10n.dart';

const String _kImageUrl = 'https://cdn.example.com/attachments/1/cat.png';

Attachment _attachment({
  String id = '30',
  String url = _kImageUrl,
  String contentType = 'image/png',
  int flags = 0,
  String? title,
  String? description,
  String filename = 'cat_photo.png',
}) => Attachment(
  id: id,
  filename: filename,
  url: url,
  proxyUrl: 'https://media.example.com/cat.png',
  contentType: contentType,
  width: 640,
  height: 480,
  flags: flags,
  title: title,
  description: description,
);

Message _message({
  List<Attachment> attachments = const <Attachment>[],
  List<Embed> embeds = const <Embed>[],
  List<MessageSticker> stickers = const <MessageSticker>[],
}) => Message(
  id: '20',
  channelId: '10',
  authorId: '5',
  authorName: 'Rin',
  content: '',
  timestamp: DateTime.utc(2026, 12),
  attachments: attachments,
  embeds: embeds,
  stickers: stickers,
);

void main() {
  group('messageAttachmentFavoriteTarget', () {
    test('links attachments on the message to their attachment source', () {
      final Attachment attachment = _attachment(description: 'A sleepy cat');
      final FavoriteTarget target = messageAttachmentFavoriteTarget(
        testL10n,
        message: _message(attachments: <Attachment>[attachment]),
        attachment: attachment,
      )!;
      expect(target.source, isA<FavoriteAttachmentSource>());
      final FavoriteAttachmentSource source =
          target.source as FavoriteAttachmentSource;
      expect(source.channelId, '10');
      expect(source.messageId, '20');
      expect(source.attachmentId, '30');
      expect(target.kind, sdk.FavoriteKind.image);
      expect(target.altText, 'A sleepy cat');
      expect(target.keys, <String>['u:$_kImageUrl']);
    });

    test('uses a url source for forwarded attachments', () {
      final Attachment attachment = _attachment(id: '99');
      final FavoriteTarget target = messageAttachmentFavoriteTarget(
        testL10n,
        message: _message(),
        attachment: attachment,
      )!;
      expect(target.source, isA<FavoriteUrlSource>());
      expect(target.url, _kImageUrl);
    });

    test('treats animated videos as gifs', () {
      final Attachment attachment = _attachment(
        contentType: 'video/mp4',
        flags: MessageAttachmentFlagBits.isAnimated,
      );
      final FavoriteTarget target = messageAttachmentFavoriteTarget(
        testL10n,
        message: _message(attachments: <Attachment>[attachment]),
        attachment: attachment,
      )!;
      expect(target.isGifv, isTrue);
      expect(target.kind, sdk.FavoriteKind.gif);
    });

    test('prefers the attachment title for the name', () {
      final Attachment attachment = _attachment(title: 'Window cat');
      final FavoriteTarget target = messageAttachmentFavoriteTarget(
        testL10n,
        message: _message(attachments: <Attachment>[attachment]),
        attachment: attachment,
      )!;
      expect(target.name, 'Window cat');
      expect(target.nameGenerated, isFalse);
    });

    test('returns null for plain files', () {
      final Attachment attachment = _attachment(
        contentType: 'application/pdf',
        filename: 'notes.pdf',
        url: 'https://cdn.example.com/attachments/1/notes.pdf',
      );
      expect(
        messageAttachmentFavoriteTarget(
          testL10n,
          message: _message(attachments: <Attachment>[attachment]),
          attachment: attachment,
        ),
        isNull,
      );
    });
  });

  group('messageEmbedFavoriteTarget', () {
    test('builds an image embed target with an embed source', () {
      const Embed embed = Embed(
        type: EmbedType.image,
        title: 'Sunset',
        image: EmbedMedia(
          url: 'https://example.com/sunset.jpg',
          proxyUrl: 'https://media.example.com/sunset.jpg',
          width: 800,
          height: 600,
          contentType: 'image/jpeg',
        ),
      );
      final FavoriteTarget target = messageEmbedFavoriteTarget(
        testL10n,
        message: _message(embeds: const <Embed>[embed]),
        embedIndex: 0,
      )!;
      final FavoriteEmbedSource source = target.source as FavoriteEmbedSource;
      expect(source.embedIndex, 0);
      expect(source.embedMedia, FavoriteEmbedMedia.image);
      expect(target.kind, sdk.FavoriteKind.image);
      expect(target.url, 'https://example.com/sunset.jpg');
      expect(target.proxyUrl, 'https://media.example.com/sunset.jpg');
      expect(target.name, 'Sunset');
    });

    test('uses the page url for gifv embeds', () {
      const Embed embed = Embed(
        type: EmbedType.gifv,
        url: 'https://tenor.com/view/cat-dance-123',
        video: EmbedMedia(
          url: 'https://media.tenor.com/cat.mp4',
          proxyUrl: 'https://media.example.com/cat.mp4',
          width: 220,
          height: 220,
          contentType: 'video/mp4',
        ),
      );
      final FavoriteTarget target = messageEmbedFavoriteTarget(
        testL10n,
        message: _message(embeds: const <Embed>[embed]),
        embedIndex: 0,
      )!;
      expect(target.kind, sdk.FavoriteKind.gif);
      expect(target.isGifv, isTrue);
      expect(target.url, 'https://tenor.com/view/cat-dance-123');
      expect(target.proxyUrl, 'https://media.example.com/cat.mp4');
      expect(
        (target.source as FavoriteEmbedSource).embedMedia,
        FavoriteEmbedMedia.video,
      );
    });

    test('marks video embeds as videos', () {
      const Embed embed = Embed(
        type: EmbedType.video,
        video: EmbedMedia(
          url: 'https://example.com/clip.mp4',
          contentType: 'video/mp4',
        ),
      );
      final FavoriteTarget target = messageEmbedFavoriteTarget(
        testL10n,
        message: _message(embeds: const <Embed>[embed]),
        embedIndex: 0,
      )!;
      expect(target.kind, sdk.FavoriteKind.video);
    });

    test('returns null for an out of range index', () {
      expect(
        messageEmbedFavoriteTarget(
          testL10n,
          message: _message(),
          embedIndex: 2,
        ),
        isNull,
      );
    });
  });

  test('messageLinkFavoriteTarget uses the link kind and embed details', () {
    const Embed embed = Embed(
      type: EmbedType.link,
      url: 'https://example.com/article',
      title: 'Great article',
      description: 'All about cats',
      thumbnail: EmbedMedia(
        url: 'https://example.com/thumb.png',
        proxyUrl: 'https://media.example.com/thumb.png',
      ),
    );
    final FavoriteTarget target = messageLinkFavoriteTarget(
      testL10n,
      message: _message(embeds: const <Embed>[embed]),
      url: 'https://example.com/article',
    )!;
    expect(target.kindHint, FavoriteKindHint.link);
    expect(target.kind, sdk.FavoriteKind.link);
    expect(target.proxyUrl, 'https://media.example.com/thumb.png');
    expect(target.name, 'Great article');
    expect(target.altText, 'All about cats');
    expect(target.keys, <String>['u:https://example.com/article']);
  });

  test('messageStickerFavoriteTarget uses the sticker kind and name', () {
    const MessageSticker sticker = MessageSticker(
      id: '77',
      name: 'Wave',
      animated: false,
    );
    final FavoriteTarget target = messageStickerFavoriteTarget(
      message: _message(stickers: const <MessageSticker>[sticker]),
      sticker: sticker,
    )!;
    expect(target.kindHint, FavoriteKindHint.sticker);
    expect(target.kind, sdk.FavoriteKind.sticker);
    expect(target.name, 'Wave');
    expect(target.contentType, 'image/webp');
    expect(target.url, FluxerMediaUrl.sticker(id: '77'));
  });
}
