import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/utils/attachments/attachment_display_utils.dart';
import 'package:fluxer_app/features/chat/utils/media/gif_preview_media_policy.dart';
import 'package:fluxer_app/features/chat/utils/media/hdr_aware_image_url.dart';

class AttachmentMediaViewerItem {
  const AttachmentMediaViewerItem({
    required this.url,
    required this.filename,
    this.width,
    this.height,
    this.size,
    this.isMatureMedia = false,
    this.attachmentId,
    this.embedIndex,
    this.linkUrl,
    this.proxyUrl,
    this.contentType,
    this.downloadUrl,
    this.contentHash,
    this.description,
    this.animated = false,
    this.localPath,
    this.thumbHash,
  });

  factory AttachmentMediaViewerItem.fromAttachment(Attachment attachment) {
    return AttachmentMediaViewerItem(
      url: attachment.url,
      filename: attachment.filename,
      width: attachment.width,
      height: attachment.height,
      size: attachment.size,
      isMatureMedia: attachment.isMatureMedia,
      attachmentId: attachment.id,
      proxyUrl: attachment.proxyUrl,
      contentType: attachment.contentType,
      downloadUrl: attachmentEffectiveDownloadUrl(
        url: attachment.url,
        isExpired: attachment.expired ?? false,
        proxyUrl: attachment.proxyUrl,
      ),
      contentHash: attachment.contentHash,
      description: attachment.description,
      animated: attachment.isAnimated,
      thumbHash: attachment.placeholder,
    );
  }

  final String url;
  final String filename;
  final int? width;
  final int? height;
  final int? size;
  final bool isMatureMedia;
  final String? attachmentId;
  final int? embedIndex;
  final String? linkUrl;
  final String? proxyUrl;

  String get shareableUrl {
    final String resolved = linkUrl?.trim() ?? '';
    return resolved.isNotEmpty ? resolved : url;
  }

  final String? contentType;
  final String? downloadUrl;
  final String? contentHash;
  final String? description;
  final bool animated;
  final String? localPath;
  final String? thumbHash;

  String get effectiveUrl {
    final String proxy = proxyUrl?.trim() ?? '';
    return proxy.isNotEmpty ? proxy : url.trim();
  }

  bool get mayBeAnimated {
    final String? type = contentType?.toLowerCase();
    return animated ||
        mediaProxyUrlIsAnimated(url) ||
        isAnimatedImagePreviewUrl(filename) ||
        type == 'image/gif' ||
        type == 'image/webp' ||
        type == 'image/avif';
  }
}
