import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/presentation/menus/composer_attach_source_menu.dart';
import 'package:fluxer_app/features/chat/presentation/menus/composer_plus_menu.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/create_poll_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/channel_textarea.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/channel/poll_access_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/upload/cloud_upload_controller.dart';
import 'package:fluxer_app/features/chat/providers/upload/user_upload_limits_provider.dart';
import 'package:fluxer_app/features/chat/services/composer_context.dart';
import 'package:fluxer_app/features/chat/utils/attachments/file_upload_constants.dart';
import 'package:fluxer_app/features/chat/utils/attachments/file_upload_validation_l10n.dart';
import 'package:fluxer_app/features/chat/utils/attachments/file_upload_validator.dart';
import 'package:fluxer_app/features/chat/utils/attachments/native_pickers.dart';
import 'package:fluxer_app/features/chat/utils/attachments/paste_text_attachment.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_panel.dart';
import 'package:fluxer_app/features/chat/utils/composer/upload_file.dart';
import 'package:fluxer_app/features/gifts/utils/open_chat_gift.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/utils/keybind_menu_shortcut.dart';
import 'package:fluxer_app/features/settings/utils/commerce/user_settings_billing_nav.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/threads/presentation/create_thread_sheet.dart';
import 'package:fluxer_app/features/threads/providers/thread_ui_providers.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart' show hasVisibleContent;

class ComposerAttachmentFlow {
  ComposerAttachmentFlow(this._ctx);

  final ComposerContext _ctx;

  BuildContext get context => _ctx.context;

  WidgetRef get ref => _ctx.ref;

  ChannelTextarea get widget => _ctx.widget;

  bool get mounted => _ctx.mounted;

  void setState(VoidCallback fn) => _ctx.setState(fn);

  Future<void> onAttachPressed(BuildContext context) async {
    final String channelId = ref.read(chatViewModelProvider).channelId;
    final bool usesInlinePanel = usesInlineAttachmentPanel(
      isNativeMobileOs: isFluxerNativeMobileOs,
      isMobileLayout: isMobileLayout(context),
    );
    if ((usesInlinePanel || isTouchPrimaryInput(ref)) &&
        !readChannelMessagePermissionsForComposer(
          ref,
          channelId,
        ).isAttachEnabled) {
      await showCreatePollSheet(context, ref, channelId: channelId);
      return;
    }
    if (usesInlinePanel) {
      if (ref.read(attachmentPanelProvider)) {
        _ctx.send.closeComposerPanelsAndFocusComposer();
        return;
      }
      _ctx.send.prepareComposerPanelFromKeyboard();
      ref.read(expressionPanelProvider.notifier).close();
      ref.read(attachmentPanelProvider.notifier).open();
      FocusScope.of(context).unfocus();
      return;
    }
    ref.read(attachmentPanelProvider.notifier).close();
    if (!isTouchPrimaryInput(ref)) {
      await _showDesktopPlusMenu(context);
      return;
    }
    final ComposerAttachSource? source = await showComposerAttachSourceMenu(
      context,
      canCreatePoll: ref.read(canCreatePollProvider(channelId)),
    );
    if (source == null || !mounted) {
      return;
    }
    await pickAttachments(source: source);
  }

  Future<void> _showDesktopPlusMenu(BuildContext anchorContext) async {
    final String channelId = ref.read(chatViewModelProvider).channelId;
    final ChannelMessagePermissions perms =
        readChannelMessagePermissionsForComposer(ref, channelId);
    final String wireText = _ctx.slashSession.isActive
        ? ''
        : _ctx.send.sendableWireText();
    final Channel? channel = ref.read(channelByIdProvider(channelId)).value;
    final bool canCreateThread =
        channel != null &&
        canStartThreadIn(
          channel,
          ref.read(parentThreadActorProvider(channel.guildId, channel.id)),
        );
    final bool canSendGift = ref.read(premiumGiftBillingNavVisibleProvider);
    final KeybindMenuShortcut? voiceShortcut = watchKeybindMenuShortcuts(
      ref,
    )[KeybindAction.chatSendVoiceMessage];
    await showComposerPlusMenu(
      anchorContext,
      actions: ComposerPlusMenuActions(
        canSendMessages: perms.isComposerEnabled,
        canAttachFiles: perms.isAttachEnabled,
        voiceMessageShortcut: voiceShortcut?.label,
        onUploadFile: () =>
            unawaited(pickAttachments(source: ComposerAttachSource.files)),
        onUploadAsFile: hasVisibleContent(wireText)
            ? () => unawaited(_uploadMessageAsFile(channelId, wireText))
            : null,
        onCreateThread: canCreateThread
            ? () => unawaited(
                showCreateThreadSheet(context, ref, parent: channel),
              )
            : null,
        onCreatePoll: ref.read(canCreatePollProvider(channelId))
            ? () => unawaited(
                showCreatePollSheet(context, ref, channelId: channelId),
              )
            : null,
        onSendGift: canSendGift
            ? () => unawaited(openChatGift(context, ref, channelId))
            : null,
        onSendVoiceMessage: perms.isVoiceEnabled
            ? () => unawaited(
                _ctx.voiceRecording.startLocked(
                  context: context,
                  channelId: channelId,
                ),
              )
            : null,
      ),
    );
  }

  Future<void> _uploadMessageAsFile(String channelId, String wireText) async {
    final FileUploadValidationResult result = await addPastedTextAsAttachment(
      ref: ref,
      channelId: channelId,
      text: wireText,
    );
    if (!mounted) {
      return;
    }
    if (!result.isValid) {
      toastUploadValidation(result);
      return;
    }
    _ctx.controller.clear();
    ref.read(chatViewModelProvider.notifier).updateMessageText('');
    _ctx.focusNode.requestFocus();
  }

  Future<void> _addPickedFiles(List<ComposerUploadFile> files) async {
    final String channelId = ref.read(
      chatViewModelProvider.select((s) => s.channelId),
    );
    final CloudUploadController notifier = ref.read(
      cloudUploadControllerProvider(readAccountUserId(ref), channelId).notifier,
    );
    final FileUploadValidationResult result = await notifier.addFiles(files);
    if (mounted) {
      toastUploadValidation(result);
    }
  }

  Future<void> pickAttachments({required ComposerAttachSource source}) async {
    switch (source) {
      case ComposerAttachSource.gallery:
        final String channelId = ref.read(chatViewModelProvider).channelId;
        final GallerySelectionChange change = await pickNativeGallerySelection(
          attachments: ref
              .read(
                cloudUploadControllerProvider(
                  readAccountUserId(ref),
                  channelId,
                ),
              )
              .items,
        );
        final FileUploadValidationResult result = await ref
            .read(
              cloudUploadControllerProvider(
                readAccountUserId(ref),
                channelId,
              ).notifier,
            )
            .applyGallerySelection(change);
        if (mounted) {
          toastUploadValidation(result);
        }
      case ComposerAttachSource.files:
        await _addPickedFiles(await pickNativeFileUploads());
      case ComposerAttachSource.poll:
        await showCreatePollSheet(
          context,
          ref,
          channelId: ref.read(chatViewModelProvider).channelId,
        );
    }
  }

  void toastUploadValidation(FileUploadValidationResult result) {
    if (!mounted) {
      return;
    }
    final FileUploadValidationCopy? copy = fileUploadValidationCopy(
      FluxerLocalizations.of(context),
      result,
      maxAttachments: kMaxAttachmentsPerMessage,
      maxFileBytes: ref.read(maxAttachmentFileBytesProvider),
    );
    if (copy == null) {
      return;
    }
    unawaited(showErrorDialog(context, title: copy.title, body: copy.body));
  }
}
