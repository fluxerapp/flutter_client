import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/chat/domain/pending_attachment.dart';
import 'package:fluxer_app/features/chat/providers/upload/cloud_upload_controller.dart';
import 'package:fluxer_dart/constants.dart';

bool pendingAttachmentIsSpoiler(PendingAttachment attachment) =>
    (attachment.flags & MessageAttachmentFlagBits.isSpoiler) != 0;

CloudUploadController _uploads(WidgetRef ref, String channelId) => ref.read(
  cloudUploadControllerProvider(readAccountUserId(ref), channelId).notifier,
);

void togglePendingAttachmentSpoiler(
  WidgetRef ref, {
  required String channelId,
  required PendingAttachment attachment,
}) {
  _uploads(ref, channelId).updateAttachment(
    attachment.id,
    filename: attachment.filename,
    description: attachment.description,
    flags: pendingAttachmentIsSpoiler(attachment)
        ? attachment.flags & ~MessageAttachmentFlagBits.isSpoiler
        : attachment.flags | MessageAttachmentFlagBits.isSpoiler,
  );
}

Future<void> removePendingAttachment(
  WidgetRef ref, {
  required String channelId,
  required PendingAttachment attachment,
}) => _uploads(ref, channelId).removeAttachment(attachment.id);
