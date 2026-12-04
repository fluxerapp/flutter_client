import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_upload_session.dart';
import 'package:fluxer_app/features/chat/domain/pending_attachment.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/pending_attachment_preview.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_upload_sessions_provider.dart';
import 'package:fluxer_app/features/chat/utils/attachments/attachment_display_utils.dart';
import 'package:fluxer_app/features/chat/utils/attachments/uploading_attachment_utils.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class MessageUploadProgress extends ConsumerStatefulWidget {
  static const Key indeterminateProgressKey = Key(
    'message-upload-indeterminate',
  );
  static const Key determinateProgressKey = Key('message-upload-determinate');
  static const Key cancelButtonKey = Key('message-upload-cancel');
  static const Key retryButtonKey = Key('message-upload-retry');

  const MessageUploadProgress({
    required this.attachment,
    required this.messageId,
    required this.messageNonce,
    this.failed = false,
    super.key,
  });

  final Attachment attachment;
  final String messageId;
  final String messageNonce;
  final bool failed;

  static const double _maxWidth = 400;
  static const double _iconTileSize = 48;
  static const double _cancelButtonSize = 40;
  static const double _progressHeight = 4;

  @override
  ConsumerState<MessageUploadProgress> createState() =>
      _MessageUploadProgressState();
}

class _MessageUploadProgressState extends ConsumerState<MessageUploadProgress> {
  bool _failureAnnounced = false;

  @override
  void didUpdateWidget(MessageUploadProgress oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.failed && !oldWidget.failed) {
      _announceFailed();
    } else if (!widget.failed && oldWidget.failed) {
      _failureAnnounced = false;
    }
  }

  void _announceFailed() {
    if (_failureAnnounced) {
      return;
    }
    _failureAnnounced = true;
    announceForScreenReader(
      context,
      FluxerLocalizations.of(
        context,
      ).composerA11yUploadFailed(widget.attachment.filename),
    );
  }

  void _handleSessionChange(
    ({bool failed, bool complete})? previous,
    ({bool failed, bool complete}) next,
  ) {
    if (next.failed) {
      if (previous?.failed != true) {
        _announceFailed();
      }
      return;
    }
    if ((previous?.failed ?? false) && !widget.failed) {
      _failureAnnounced = false;
    }
    if (next.complete && previous?.complete != true) {
      announceForScreenReader(
        context,
        FluxerLocalizations.of(
          context,
        ).composerA11yUploadComplete(widget.attachment.filename),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final Attachment attachment = widget.attachment;
    final String messageId = widget.messageId;
    final bool failed = widget.failed;
    final colors = context.colors;
    final bool isMobile = isMobileLayout(context);
    ref.listen<({bool failed, bool complete})>(
      messageUploadSessionProvider(widget.messageNonce).select(
        (MessageUploadSession? session) => (
          failed: session?.hasFailedUploads ?? false,
          complete:
              session != null &&
              !session.hasFailedUploads &&
              (computeMessageUploadSendingProgress(session) ?? 0) >= 100,
        ),
      ),
      _handleSessionChange,
    );
    final session = ref.watch(
      messageUploadSessionProvider(widget.messageNonce),
    );
    final double? progressPercent = session == null
        ? null
        : computeMessageUploadSendingProgress(session);
    final bool hasFailed = session?.hasFailedUploads ?? false;
    final bool isIndeterminate = progressPercent == null;
    final double progressValue = (progressPercent ?? 0) / 100;
    final String? sizeLabel = formatAttachmentByteSize(attachment.size);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final PendingAttachment? previewAttachment =
        session == null || session.attachments.isEmpty
        ? null
        : session.attachments.first;
    final Widget fileIcon = Center(
      child: PhosphorIcon(
        PhosphorIconsFill.file,
        size: 32,
        color: colors.textTertiary,
      ),
    );
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: isMobile ? double.infinity : MessageUploadProgress._maxWidth,
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colors.backgroundSecondary,
          border: Border.all(color: colors.backgroundModifierAccent),
          borderRadius: BorderRadius.circular(8),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: ColoredBox(
                color: colors.backgroundTertiary,
                child: SizedBox(
                  width: MessageUploadProgress._iconTileSize,
                  height: MessageUploadProgress._iconTileSize,
                  child: previewAttachment == null
                      ? fileIcon
                      : PendingAttachmentPreview(
                          attachment: previewAttachment,
                          fallback: fileIcon,
                        ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    attachment.filename,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.bodySmall.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (failed)
                    Text(
                      l10n.chatMessageFailedToSend,
                      style: context.textStyles.smallText.copyWith(
                        color: colors.textDanger,
                        fontSize: 12,
                      ),
                    )
                  else if (sizeLabel != null)
                    Text(
                      sizeLabel,
                      style: context.textStyles.smallText.copyWith(
                        color: colors.textTertiary,
                        fontSize: 12,
                      ),
                    ),
                  const SizedBox(height: 6),
                  if (!failed)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        key: isIndeterminate
                            ? MessageUploadProgress.indeterminateProgressKey
                            : MessageUploadProgress.determinateProgressKey,
                        minHeight: MessageUploadProgress._progressHeight,
                        semanticsLabel: l10n.composerA11yUploading(
                          attachment.filename,
                        ),
                        value: isIndeterminate
                            ? null
                            : progressValue.clamp(0, 1),
                        backgroundColor: colors.backgroundTertiary,
                        color: hasFailed
                            ? colors.statusDanger
                            : colors.brandPrimary,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            if (failed) ...[
              _UploadCardButton(
                key: MessageUploadProgress.retryButtonKey,
                icon: PhosphorIconsBold.arrowClockwise,
                semanticLabel: l10n.retry,
                onTap: () => ref
                    .read(chatViewModelProvider.notifier)
                    .retryMessageSend(messageId),
              ),
              const SizedBox(width: 8),
            ],
            _UploadCardButton(
              key: MessageUploadProgress.cancelButtonKey,
              icon: PhosphorIconsBold.x,
              semanticLabel: l10n.cancel,
              onTap: () => ref
                  .read(chatViewModelProvider.notifier)
                  .cancelSendingMessage(messageId),
            ),
          ],
        ),
      ),
    );
  }
}

class _UploadCardButton extends StatelessWidget {
  const _UploadCardButton({
    required this.icon,
    required this.semanticLabel,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      label: semanticLabel,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        color: colors.backgroundTertiary,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: SizedBox(
            width: MessageUploadProgress._cancelButtonSize,
            height: MessageUploadProgress._cancelButtonSize,
            child: Center(
              child: PhosphorIcon(icon, size: 20, color: colors.textTertiary),
            ),
          ),
        ),
      ),
    );
  }
}
