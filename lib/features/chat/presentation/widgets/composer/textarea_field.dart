import 'dart:async';

import 'package:fluxer_app/features/chat/presentation/widgets/composer/composer_input_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/enabled_opacity.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/services/composer_context.dart';
import 'package:fluxer_app/features/settings/utils/commerce/open_user_billing_settings.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelTextareaField extends StatelessWidget {
  const ChannelTextareaField({
    super.key,
    required this.composer,
    required this.channelId,
    required this.perms,
    required this.maxMessageLength,
    required this.premiumMaxLength,
    required this.decoration,
    required this.minLines,
    required this.maxLines,
    this.textAlignVertical,
    this.cursorColor,
    this.fitLinesToHeight = false,
  });

  final ComposerContext composer;
  final String channelId;
  final ChannelMessagePermissions perms;
  final int maxMessageLength;
  final int premiumMaxLength;
  final InputDecoration decoration;
  final int minLines;
  final int maxLines;
  final TextAlignVertical? textAlignVertical;
  final Color? cursorColor;
  final bool fitLinesToHeight;

  @override
  Widget build(BuildContext context) {
    final ComposerContext c = composer;
    return ComposerEnabledOpacity(
      enabled: perms.isComposerEnabled,
      child: ComposerInputField(
        channelId: channelId,
        controller: c.controller,
        focusNode: c.focusNode,
        composerScrollController: c.composerScrollController,
        composerFieldKey: c.composerFieldKey,
        slashSession: c.slashSession,
        perms: perms,
        maxMessageLength: maxMessageLength,
        premiumMaxLength: premiumMaxLength,
        decoration: decoration,
        minLines: minLines,
        maxLines: maxLines,
        enterSends: c.keys.enterSends,
        showComposerCounter: c.showComposerCounter,
        sendableWireLength: () =>
            c.send.composerContentLength(c.send.sendableWireText()),
        onSendPressed: () => unawaited(c.send.onSendPressed()),
        onComposerFieldTap: () => c.keyboardSession.onComposerFieldTap(context),
        onPasteExceedsLimit: (String pastedText) =>
            unawaited(c.send.handlePasteExceedsLimit(pastedText, channelId)),
        onPasteLostContent: c.send.showCorruptedCustomEmojiToast,
        onValidationResult: c.attachments.toastUploadValidation,
        onUpgradePressed: () =>
            unawaited(openPlutoniumCommerce(context, c.ref)),
        onSlashKeyEvent: c.keys.handleSlashSlotKeyEvent,
        textAlignVertical: textAlignVertical,
        cursorColor: cursorColor,
        fitLinesToHeight: fitLinesToHeight,
      ),
    );
  }
}
