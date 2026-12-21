import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/video_source.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_shared.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_youtube.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/gallery_media.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/media_semantics.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/inline_video_player.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/network_image.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/thumb_hash_placeholder.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/double_tap_exemption.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_markdown.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/wallpaper/wallpaper_text_theme.dart';
import 'package:fluxer_app/features/chat/utils/embeds/gallery_utils.dart';
import 'package:fluxer_app/features/chat/utils/embeds/media_viewer_utils.dart';
import 'package:fluxer_app/features/chat/utils/embeds/youtube_utils.dart';
import 'package:fluxer_app/features/chat/utils/media/dimension_utils.dart';
import 'package:fluxer_app/features/mature_content/presentation/widgets/mature_media_overlay.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

class EmbedRich extends StatelessWidget {
  final Embed embed;
  final EmbedGalleryIndex galleryIndex;
  final int embedIndex;
  final MediaDimensionSize dimensionSize;
  final bool revealSpoilers;
  final FluxerSpoilerSyncController? spoilerSyncController;
  final String? channelId;
  final String? messageId;
  final MessageMediaActionScope? videoActionScope;

  const EmbedRich({
    required this.embed,
    required this.galleryIndex,
    required this.embedIndex,
    this.dimensionSize = MediaDimensionSize.small,
    this.revealSpoilers = false,
    this.spoilerSyncController,
    this.channelId,
    this.messageId,
    this.videoActionScope,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ChatSurfaceTheme(
      builder: (BuildContext context) {
        final sideColor = embed.color != null
            ? Color(0xFF000000 | (embed.color! & 0xFFFFFF))
            : context.colors.backgroundSecondaryAlt;

        final ChatVideoSource? videoSource = embed.video != null
            ? ChatVideoSource.fromEmbed(embed)
            : null;
        final bool isYouTube = isYouTubeEmbed(embed);
        final ChatFullscreenVideoLaunchContext? youtubeLaunchContext =
            canRenderYouTubeEmbed(embed)
            ? ChatFullscreenVideoLaunchContext.fromYouTubeEmbed(
                embed: embed,
                embedIndex: embedIndex,
                actionScope: videoActionScope,
              )
            : null;
        final bool hasYouTubePlayer = youtubeLaunchContext != null;
        final bool hasVideo =
            hasYouTubePlayer ||
            (videoSource != null &&
                videoSource.hasPlayableContent &&
                !isYouTube);
        final ChatFullscreenVideoLaunchContext? videoLaunchContext =
            hasVideo && !hasYouTubePlayer
            ? ChatFullscreenVideoLaunchContext.fromEmbed(
                embed: embed,
                embedIndex: embedIndex,
                actionScope: videoActionScope,
              )
            : null;
        final bool hasImage = isValidEmbedMedia(embed.image);
        final bool hasThumbnail =
            !hasVideo &&
            isValidEmbedMedia(embed.thumbnail) &&
            embed.type != EmbedType.image &&
            embed.type != EmbedType.gifv;
        final EmbedGalleryDisplay gallery = galleryIndex.resolveDisplay(
          embedIndex: embedIndex,
          hasAnyMedia: hasVideo || hasImage || hasThumbnail,
        );
        final bool shouldRenderInlineThumbnail =
            hasThumbnail && !gallery.showGallery;

        return Container(
          margin: const EdgeInsets.only(top: 4),
          constraints: const BoxConstraints(maxWidth: 440),
          decoration: BoxDecoration(
            color: context.colors.embedBackground,
            border: BorderDirectional(
              start: BorderSide(color: sideColor, width: 4),
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (embed.providerName != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: EmbedProvider(
                            name: embed.providerName!,
                            url: embed.providerUrl,
                          ),
                        ),
                      if (embed.author != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: EmbedAuthorRow(author: embed.author!),
                        ),
                      if (embed.title != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: EmbedTitle(
                            title: embed.title!,
                            url: embed.url,
                            channelId: channelId,
                          ),
                        ),
                      if (embed.description != null && !isYouTube)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: MessageMarkdown(
                            data: embed.description!,
                            channelId: channelId,
                            baseStyle: context.textStyles.embedDescription,
                            markdownContext: FluxerMarkdownContext
                                .restrictedEmbedDescription,
                            revealSpoilers: revealSpoilers,
                            spoilerSyncController: spoilerSyncController,
                          ),
                        ),
                      if (embed.fields.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: _EmbedFields(
                            fields: embed.fields,
                            channelId: channelId,
                            revealSpoilers: revealSpoilers,
                            spoilerSyncController: spoilerSyncController,
                          ),
                        ),
                      if (youtubeLaunchContext != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4, bottom: 4),
                          child: EmbedYouTube(
                            embed: embed,
                            launchContext: youtubeLaunchContext,
                            dimensionSize: dimensionSize,
                          ),
                        )
                      else if (hasVideo)
                        Padding(
                          padding: const EdgeInsets.only(top: 4, bottom: 4),
                          child: MatureMediaOverlay(
                            channelId: channelId,
                            isMatureMedia: embed.isMatureMedia,
                            mediaUrl: embedVideoRevealUrl(embed),
                            borderRadius: BorderRadius.circular(4),
                            placeholderSize: embedVideoPlaceholderSize(
                              embed,
                              mediaDimensionsForSize(dimensionSize),
                            ),
                            thumbHash:
                                embed.thumbnail?.placeholder ??
                                embed.video?.placeholder,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: ChatInlineVideoPlayer(
                                source: videoLaunchContext!.source,
                                launchContext: videoLaunchContext,
                                dimensionSize: dimensionSize,
                              ),
                            ),
                          ),
                        )
                      else if (gallery.showGallery)
                        Padding(
                          padding: const EdgeInsets.only(top: 4, bottom: 4),
                          child: EmbedGalleryMedia(
                            embed: embed,
                            galleryImages: gallery.galleryImages,
                            embedIndex: embedIndex,
                            dimensionSize: dimensionSize,
                            revealSpoilers: revealSpoilers,
                            channelId: channelId,
                            messageId: messageId,
                          ),
                        )
                      else if (hasImage && !shouldRenderInlineThumbnail)
                        Padding(
                          padding: const EdgeInsets.only(top: 4, bottom: 4),
                          child: _EmbedMediaImage(
                            media: embed.image!,
                            isMatureMedia: embed.isMatureMedia,
                            dimensionSize: dimensionSize,
                            title: embed.title,
                            embedPageUrl: embed.url,
                            embedIndex: embedIndex,
                            channelId: channelId,
                            messageId: messageId,
                            actionScope: videoActionScope,
                          ),
                        ),
                      if (embed.footer != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: EmbedFooterRow(
                            footer: embed.footer!,
                            timestamp: embed.timestamp,
                          ),
                        ),
                    ],
                  ),
                ),
                if (shouldRenderInlineThumbnail) ...[
                  const SizedBox(width: 12),
                  MatureMediaOverlay(
                    channelId: channelId,
                    isMatureMedia: embed.isMatureMedia,
                    mediaUrl: embedMediaEffectiveUrl(embed.thumbnail!),
                    borderRadius: BorderRadius.circular(4),
                    placeholderSize: const Size.square(72),
                    thumbHash: embed.thumbnail!.placeholder,
                    child: MessageDoubleTapExempt(
                      child: EmbedMediaSemantics(
                        title: embed.title,
                        canOpen: canOpenEmbedMediaViewer(embed.thumbnail!),
                        child: FluxerGestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: canOpenEmbedMediaViewer(embed.thumbnail!)
                              ? () => openEmbedMediaViewer(
                                  context,
                                  media: embed.thumbnail!,
                                  title: embed.title,
                                  embedPageUrl: embed.url,
                                  embedIndex: embedIndex,
                                  channelId: channelId,
                                  messageId: messageId,
                                  actionScope: videoActionScope,
                                )
                              : null,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: ChatNetworkImage(
                              imageUrl: embedMediaEffectiveUrl(
                                embed.thumbnail!,
                              ),
                              contentType: embed.thumbnail!.contentType,
                              width: 72,
                              height: 72,
                              memCacheWidth:
                                  (72 * MediaQuery.devicePixelRatioOf(context))
                                      .round(),
                              fit: BoxFit.cover,
                              placeholder: MediaThumbHashPlaceholder(
                                thumbHash: embed.thumbnail!.placeholder,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _EmbedFields extends StatelessWidget {
  final List<EmbedField> fields;
  final String? channelId;
  final bool revealSpoilers;
  final FluxerSpoilerSyncController? spoilerSyncController;

  const _EmbedFields({
    required this.fields,
    required this.revealSpoilers,
    this.channelId,
    this.spoilerSyncController,
  });

  @override
  Widget build(BuildContext context) {
    final rows = <List<EmbedField>>[];
    var current = <EmbedField>[];

    for (final f in fields) {
      if (!f.isInline) {
        if (current.isNotEmpty) {
          rows.add(current);
          current = [];
        }
        rows.add([f]);
      } else {
        current.add(f);
        if (current.length == 3) {
          rows.add(current);
          current = [];
        }
      }
    }
    if (current.isNotEmpty) {
      rows.add(current);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: rows.map((row) {
        if (row.length == 1 && !row[0].isInline) {
          return _EmbedFieldTile(
            field: row[0],
            channelId: channelId,
            revealSpoilers: revealSpoilers,
            spoilerSyncController: spoilerSyncController,
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: row
              .map(
                (f) => Expanded(
                  child: _EmbedFieldTile(
                    field: f,
                    channelId: channelId,
                    revealSpoilers: revealSpoilers,
                    spoilerSyncController: spoilerSyncController,
                  ),
                ),
              )
              .toList(),
        );
      }).toList(),
    );
  }
}

class _EmbedFieldTile extends StatelessWidget {
  final EmbedField field;
  final String? channelId;
  final bool revealSpoilers;
  final FluxerSpoilerSyncController? spoilerSyncController;

  const _EmbedFieldTile({
    required this.field,
    required this.revealSpoilers,
    this.channelId,
    this.spoilerSyncController,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(bottom: 6, end: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EmbedInlineText(
          text: field.name,
          channelId: channelId,
          style: context.textStyles.smallText.copyWith(
            color: context.colors.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        MessageMarkdown(
          data: field.value,
          channelId: channelId,
          baseStyle: context.textStyles.embedDescription.copyWith(
            color: context.colors.textChat,
            fontSize: 13,
          ),
          markdownContext: FluxerMarkdownContext.restrictedEmbedDescription,
          revealSpoilers: revealSpoilers,
          spoilerSyncController: spoilerSyncController,
        ),
      ],
    ),
  );
}

class _EmbedMediaImage extends StatelessWidget {
  final EmbedMedia media;
  final bool isMatureMedia;
  final MediaDimensionSize dimensionSize;
  final String? title;
  final String? embedPageUrl;
  final int embedIndex;
  final String? channelId;
  final String? messageId;
  final MessageMediaActionScope? actionScope;

  const _EmbedMediaImage({
    required this.media,
    required this.isMatureMedia,
    required this.dimensionSize,
    required this.embedIndex,
    this.title,
    this.embedPageUrl,
    this.channelId,
    this.messageId,
    this.actionScope,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) =>
          _buildMedia(
            context,
            mediaDimensionsWithinWidth(
              mediaDimensionsForSize(dimensionSize),
              constraints.maxWidth,
            ),
          ),
    );
  }

  Widget _buildMedia(BuildContext context, FluxerMediaDimensions dimensions) {
    final Size size = constrainMediaSize(
      dimensions: dimensions,
      width: media.width,
      height: media.height,
    )!;
    final ({int? width, int? height}) cache = coverDecodeCacheSize(
      cellWidth: size.width,
      cellHeight: size.height,
      devicePixelRatio: MediaQuery.devicePixelRatioOf(context),
      sourceWidth: media.width,
      sourceHeight: media.height,
    );
    final Widget image = ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: SizedBox(
        width: size.width,
        height: size.height,
        child: ChatNetworkImage(
          imageUrl: embedMediaEffectiveUrl(media),
          contentType: media.contentType,
          width: size.width,
          height: size.height,
          memCacheWidth: cache.width,
          memCacheHeight: cache.height,
          fit: BoxFit.cover,
          placeholder: MediaThumbHashPlaceholder(thumbHash: media.placeholder),
        ),
      ),
    );
    return MatureMediaOverlay(
      channelId: channelId,
      isMatureMedia: isMatureMedia,
      mediaUrl: embedMediaEffectiveUrl(media),
      borderRadius: BorderRadius.circular(4),
      placeholderSize: size,
      thumbHash: media.placeholder,
      child: MessageDoubleTapExempt(
        child: EmbedMediaSemantics(
          title: title,
          canOpen: canOpenEmbedMediaViewer(media),
          child: FluxerGestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: canOpenEmbedMediaViewer(media)
                ? () => openEmbedMediaViewer(
                    context,
                    media: media,
                    title: title,
                    embedPageUrl: embedPageUrl,
                    embedIndex: embedIndex,
                    channelId: channelId,
                    messageId: messageId,
                    actionScope: actionScope,
                  )
                : null,
            child: image,
          ),
        ),
      ),
    );
  }
}
