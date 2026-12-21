import 'package:fluxer_app/features/chat/domain/fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';

class MessageMediaFavoriteTarget {
  const MessageMediaFavoriteTarget({
    this.message,
    this.attachment,
    this.embedIndex,
  });

  final Message? message;
  final Attachment? attachment;
  final int? embedIndex;

  factory MessageMediaFavoriteTarget.forMessageMedia({
    required Message message,
    String? attachmentId,
    int? embedIndex,
    Attachment? fallbackAttachment,
  }) {
    return MessageMediaFavoriteTarget(
      message: message,
      attachment:
          resolveMessageAttachment(message, attachmentId) ??
          (fallbackAttachment?.id == attachmentId ? fallbackAttachment : null),
      embedIndex: embedIndex,
    );
  }

  factory MessageMediaFavoriteTarget.forAttachment(
    Attachment attachment, {
    Message? message,
  }) {
    return MessageMediaFavoriteTarget(message: message, attachment: attachment);
  }
}

MessageMediaFavoriteTarget? favoriteTargetForMessageMedia({
  required MessageMediaActionScope? actionScope,
  String? attachmentId,
  int? embedIndex,
  Attachment? attachment,
  bool forMediaViewerToolbar = false,
}) {
  if (!canSaveMessageMediaToFavorites(
    actionScope: actionScope,
    attachmentId: attachmentId,
    embedIndex: embedIndex,
    attachment: attachment,
    forMediaViewerToolbar: forMediaViewerToolbar,
  )) {
    return null;
  }
  return MessageMediaFavoriteTarget.forMessageMedia(
    message: actionScope!.message,
    attachmentId: attachmentId,
    embedIndex: embedIndex,
    fallbackAttachment: attachment,
  );
}

bool canSaveMessageMediaToFavorites({
  required MessageMediaActionScope? actionScope,
  required String? attachmentId,
  required int? embedIndex,
  Attachment? attachment,
  bool forMediaViewerToolbar = false,
}) {
  if (actionScope == null) {
    return false;
  }
  if (attachmentId != null && attachmentId.isNotEmpty) {
    if (attachment == null) {
      return true;
    }
    if (forMediaViewerToolbar) {
      return attachment.isImage || attachment.isAnimated || attachment.isVideo;
    }
    return attachment.isSavableMedia;
  }
  return embedIndex != null;
}

Attachment? resolveMessageAttachment(Message message, String? attachmentId) {
  final normalizedId = attachmentId?.trim();
  if (normalizedId == null || normalizedId.isEmpty) {
    return null;
  }
  for (final Attachment attachment in message.attachments) {
    if (attachment.id == normalizedId) {
      return attachment;
    }
  }
  return null;
}

bool isMatureMessageMedia(
  Message message, {
  String? attachmentId,
  int? embedIndex,
}) {
  if (resolveMessageAttachment(message, attachmentId)?.isMatureMedia ?? false) {
    return true;
  }
  return embedIndex != null &&
      embedIndex >= 0 &&
      embedIndex < message.embeds.length &&
      message.embeds[embedIndex].isMatureMedia;
}
