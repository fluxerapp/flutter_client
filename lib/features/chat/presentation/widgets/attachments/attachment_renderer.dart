import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/attachment_audio.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/attachment_file.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/attachment_image.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/attachment_render_state.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/attachment_video.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/audio_favorite_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/expiry_footnote.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/voice_message_player.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/menu_target/message_media_menu_region.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/spoiler_overlay.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/upload_progress.dart';
import 'package:fluxer_app/features/chat/utils/attachments/attachment_display_utils.dart';
import 'package:fluxer_app/features/chat/utils/attachments/uploading_attachment_utils.dart';
import 'package:fluxer_app/features/chat/utils/attachments/voice_message_attachment.dart';
import 'package:fluxer_app/features/chat/utils/media/dimension_utils.dart';
import 'package:fluxer_app/features/chat/utils/media/video_playback_utils.dart';
import 'package:fluxer_app/features/mature_content/presentation/widgets/mature_media_overlay.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/user_date_formatting.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

class AttachmentRenderer extends ConsumerWidget {
  const AttachmentRenderer({
    required this.attachment,
    required this.inlineAttachmentMedia,
    required this.dimensionSize,
    required this.revealSpoilers,
    this.spoilerSyncController,
    this.spoilerSyncKeys = const [],
    this.imageGallery,
    this.imageGalleryIndex = 0,
    this.messageId,
    this.messageNonce,
    this.messageSendFailed = false,
    this.channelId,
    this.messageFlags = 0,
    this.mediaActionScope,
    super.key,
  });

  final Attachment attachment;
  final bool inlineAttachmentMedia;
  final MediaDimensionSize dimensionSize;
  final bool revealSpoilers;
  final FluxerSpoilerSyncController? spoilerSyncController;
  final List<String> spoilerSyncKeys;
  final List<Attachment>? imageGallery;
  final int imageGalleryIndex;
  final String? messageId;
  final String? messageNonce;
  final bool messageSendFailed;
  final String? channelId;
  final int messageFlags;
  final MessageMediaActionScope? mediaActionScope;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AdvancedPreferencesState advanced = ref.watch(
      advancedPreferencesProvider,
    );
    final AttachmentRenderState renderState = buildAttachmentRenderState(
      attachment: attachment,
      inlineAttachmentMedia: inlineAttachmentMedia,
    );
    final Widget content = _buildContent(renderState, advanced: advanced);
    final DateTime? expiresAt = attachment.expiresAt;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? expiryFootnoteText = expiresAt == null
        ? null
        : l10n.chatAttachmentExpiresOn(
            formatUserMediumDate(expiresAt.toLocal(), l10n.localeName),
          );
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          SpoilerOverlay(
            isSpoiler: attachment.isSpoiler,
            initiallyRevealed: revealSpoilers,
            spoilerSyncController: spoilerSyncController,
            syncKeys: spoilerSyncKeys,
            child: _wrapMatureMedia(content, renderState),
          ),
          if (expiryFootnoteText != null &&
              advanced.showAttachmentExpiryIndicator)
            AttachmentExpiryFootnote(text: expiryFootnoteText),
        ],
      ),
    );
  }

  Widget _wrapMatureMedia(Widget child, AttachmentRenderState renderState) {
    final bool isVisual =
        !renderState.shouldRenderAsFile &&
        !isUploadingPlaceholderAttachment(attachment) &&
        attachment.isPreviewMedia;
    return MatureMediaOverlay(
      channelId: channelId,
      isMatureMedia: attachment.isMatureMedia,
      mediaUrl: attachmentEffectiveUrl(attachment),
      isVisual: isVisual,
      placeholderSize: isVisual ? _placeholderSize() : null,
      placeholderPadding: isVisual
          ? const EdgeInsets.only(top: 4, bottom: 3)
          : EdgeInsets.zero,
      thumbHash: attachment.placeholder,
      child: child,
    );
  }

  Size? _placeholderSize() {
    final FluxerMediaDimensions dimensions = mediaDimensionsForSize(
      dimensionSize,
    );
    if (attachment.isVideo) {
      return chatVideoDisplaySize(
        dimensions: dimensions,
        width: attachment.width,
        height: attachment.height,
      );
    }
    return constrainMediaSize(
      dimensions: dimensions,
      width: attachment.width,
      height: attachment.height,
    );
  }

  Widget _buildContent(
    AttachmentRenderState renderState, {
    required AdvancedPreferencesState advanced,
  }) {
    if (isUploadingPlaceholderAttachment(attachment) &&
        messageId != null &&
        messageNonce != null &&
        channelId != null) {
      return MessageUploadProgress(
        attachment: attachment,
        messageId: messageId!,
        messageNonce: messageNonce!,
        failed: messageSendFailed,
      );
    }
    if (renderState.shouldRenderAsFile) {
      return MessageMediaMenuRegion(
        target: messageMediaMenuTargetForAttachment(attachment),
        child: AttachmentFile(attachment: attachment),
      );
    }
    return switch (renderState.type) {
      AttachmentRenderType.image => AttachmentImage(
        attachment: attachment,
        dimensionSize: dimensionSize,
        revealSpoiler: revealSpoilers,
        wrapWithSpoiler: false,
        imageGallery: imageGallery,
        imageGalleryIndex: imageGalleryIndex,
        channelId: channelId,
        messageId: messageId,
        mediaActionScope: mediaActionScope,
        showGifIndicator: advanced.showGifIndicator,
      ),
      AttachmentRenderType.video => AttachmentVideo(
        attachment: attachment,
        dimensionSize: dimensionSize,
        videoActionScope: mediaActionScope,
      ),
      AttachmentRenderType.audio =>
        isVoiceMessageAttachment(
              messageFlags: messageFlags,
              attachment: attachment,
            )
            ? VoiceMessagePlayer(attachment: attachment)
            : MessageMediaMenuRegion(
                target: messageMediaMenuTargetForAttachment(attachment),
                child: AttachmentAudio(
                  attachment: attachment,
                  favoriteButton: AttachmentAudioFavoriteButton(
                    attachment: attachment,
                    actionScope: mediaActionScope,
                  ),
                ),
              ),
      AttachmentRenderType.file => MessageMediaMenuRegion(
        target: messageMediaMenuTargetForAttachment(attachment),
        child: AttachmentFile(attachment: attachment),
      ),
    };
  }
}
