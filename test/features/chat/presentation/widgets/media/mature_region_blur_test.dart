import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/attachment_audio.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/attachment_image.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/attachment_media_grid.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/attachment_renderer.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/attachment_video.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_image.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_link.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_rich.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_video.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_youtube.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/chat_network_image.dart';
import 'package:fluxer_app/features/chat/utils/embeds/embed_gallery_utils.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/presentation/widgets/mature_media_overlay.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/sensitive_content_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/features/ui/media_viewer/attachment_media_viewer.dart';
import 'package:fluxer_app/material_ui.dart' hide SensitiveContent;

import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/test_l10n.dart';

const String _channelId = 'channel-1';
const Size _kPhone = Size(390, 844);

class _Allowed extends SensitiveContent {
  @override
  SensitiveContentState build() => const SensitiveContentState(
    access: MatureAccess.allowed,
    showLocked: false,
  );
}

Attachment _attachment(
  String filename,
  String contentType, {
  int? width = 1280,
  int? height = 720,
}) {
  return Attachment(
    id: filename,
    filename: filename,
    url: 'https://cdn.example/$filename',
    contentType: contentType,
    width: width,
    height: height,
  );
}

EmbedMedia _media(String name, {String contentType = 'image/png'}) {
  return EmbedMedia(
    url: 'https://cdn.example/$name',
    proxyUrl: 'https://proxy.example/$name',
    width: 1280,
    height: 720,
    contentType: contentType,
  );
}

Widget _renderer(Attachment attachment) => AttachmentRenderer(
  attachment: attachment,
  inlineAttachmentMedia: true,
  dimensionSize: MediaDimensionSize.small,
  revealSpoilers: false,
  channelId: _channelId,
);

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view
    ..physicalSize = _kPhone
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final FluxerDatabase database = openTestDatabase();
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(database),
        sensitiveContentProvider.overrideWith(_Allowed.new),
        matureRegionBlurProvider(
          _channelId,
        ).overrideWith((ref) => MatureRegionBlur.blur),
      ],
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(alignment: Alignment.topLeft, child: child),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

Future<void> _revealFirst(WidgetTester tester) async {
  await tester.tap(find.text('Reveal').first);
  await tester.pump();
}

void main() {
  for (final (String name, Attachment attachment, Type type)
      in <(String, Attachment, Type)>[
        ('image', _attachment('a.png', 'image/png'), AttachmentImage),
        ('video', _attachment('a.mp4', 'video/mp4'), AttachmentVideo),
        (
          'small video',
          _attachment('b.mp4', 'video/mp4', width: 160, height: 90),
          AttachmentVideo,
        ),
      ]) {
    testWidgets('a blurred $name keeps its size once shown', (tester) async {
      await _pump(tester, _renderer(attachment));
      expect(find.byType(type), findsNothing);
      final Size blurred = tester.getSize(find.byType(MatureMediaOverlay));

      await _revealFirst(tester);
      expect(find.byType(type), findsOneWidget);
      final Size shown = tester.getSize(find.byType(MatureMediaOverlay));
      expect(shown.width, moreOrLessEquals(blurred.width, epsilon: 0.5));
      expect(shown.height, moreOrLessEquals(blurred.height, epsilon: 0.5));
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));
    });
  }

  testWidgets('audio attachments are not blurred', (tester) async {
    await _pump(
      tester,
      _renderer(_attachment('a.mp3', 'audio/mpeg', width: null, height: null)),
    );
    expect(find.text('Reveal'), findsNothing);
    expect(find.byType(AttachmentAudio), findsOneWidget);
  });

  testWidgets('a gallery shows one image per tap, in the viewer too', (
    tester,
  ) async {
    await _pump(
      tester,
      AttachmentMediaGrid(
        attachments: <Attachment>[
          _attachment('a.png', 'image/png'),
          _attachment('b.png', 'image/png'),
        ],
        revealSpoilers: false,
        dimensionSize: MediaDimensionSize.small,
        channelId: _channelId,
        messageId: 'message-1',
      ),
    );
    expect(find.text('Reveal'), findsNWidgets(2));
    expect(find.byType(ChatNetworkImage), findsNothing);

    await _revealFirst(tester);
    expect(find.text('Reveal'), findsOneWidget);
    expect(find.byType(ChatNetworkImage), findsOneWidget);

    await tester.tapAt(tester.getCenter(find.byType(ChatNetworkImage)));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    final Finder viewer = find.byType(AttachmentMediaViewerShell);
    expect(viewer, findsOneWidget);
    expect(
      find.descendant(of: viewer, matching: find.text('Reveal')),
      findsNothing,
    );
    await tester.drag(find.byType(PageView), const Offset(-380, 0));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(
      find.descendant(of: viewer, matching: find.text('Reveal')),
      findsOneWidget,
    );
  });

  for (final (String name, Widget embed) in <(String, Widget)>[
    (
      'image embed',
      EmbedImage(
        embed: Embed(type: EmbedType.image, thumbnail: _media('a.png')),
        channelId: _channelId,
      ),
    ),
    (
      'video embed',
      EmbedVideo(
        embed: Embed(
          type: EmbedType.video,
          thumbnail: _media('a.png'),
          video: _media('a.mp4', contentType: 'video/mp4'),
        ),
        channelId: _channelId,
      ),
    ),
    for (final (String part, Embed embed) in <(String, Embed)>[
      (
        'image',
        Embed(type: EmbedType.rich, title: 'Title', image: _media('a.png')),
      ),
      (
        'thumbnail',
        Embed(type: EmbedType.rich, title: 'Title', thumbnail: _media('a.png')),
      ),
      (
        'video',
        Embed(
          type: EmbedType.rich,
          title: 'Title',
          video: _media('a.mp4', contentType: 'video/mp4'),
        ),
      ),
    ])
      (
        'rich embed $part',
        EmbedRich(
          embed: embed,
          galleryIndex: EmbedGalleryIndex(<Embed>[embed]),
          embedIndex: 0,
          channelId: _channelId,
        ),
      ),
    (
      'link embed',
      EmbedLink(
        embed: Embed(
          type: EmbedType.link,
          title: 'Title',
          thumbnail: _media('a.png'),
        ),
        galleryIndex: EmbedGalleryIndex(const <Embed>[]),
        embedIndex: 0,
        channelId: _channelId,
      ),
    ),
  ]) {
    testWidgets('$name starts blurred', (tester) async {
      await _pump(tester, embed);
      expect(tester.takeException(), isNull);
      expect(find.text('Reveal'), findsOneWidget);
      expect(find.byType(ChatNetworkImage), findsNothing);
      final Size blurred = tester.getSize(find.byType(MatureMediaOverlay));

      await _revealFirst(tester);
      expect(tester.takeException(), isNull);
      expect(find.text('Reveal'), findsNothing);
      final Size shown = tester.getSize(find.byType(MatureMediaOverlay));
      expect(shown.width, moreOrLessEquals(blurred.width, epsilon: 0.5));
      expect(shown.height, moreOrLessEquals(blurred.height, epsilon: 0.5));
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));
    });
  }

  final Embed youTube = Embed(
    type: EmbedType.video,
    providerName: 'YouTube',
    providerUrl: 'https://www.youtube.com',
    thumbnail: _media('a.png'),
    video: _media('embed/a', contentType: 'text/html'),
  );
  for (final (String name, Widget embed) in <(String, Widget)>[
    ('video', EmbedVideo(embed: youTube, channelId: _channelId)),
    (
      'rich',
      EmbedRich(
        embed: youTube,
        galleryIndex: EmbedGalleryIndex(<Embed>[youTube]),
        embedIndex: 0,
        channelId: _channelId,
      ),
    ),
  ]) {
    testWidgets('a YouTube $name embed is not blurred', (tester) async {
      await _pump(tester, embed);
      expect(find.byType(EmbedYouTube), findsOneWidget);
      expect(find.text('Reveal'), findsNothing);
    });
  }
}
