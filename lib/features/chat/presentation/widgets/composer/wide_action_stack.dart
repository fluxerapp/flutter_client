import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/attachment_area.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/pending_sticker_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/slash_command_param_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/wide_composer_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_preview.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/services/composer_context.dart';
import 'package:fluxer_app/features/gifts/presentation/widgets/chat_send_bar.dart';
import 'package:fluxer_app/material_ui.dart';

class WideComposerActionStack extends StatelessWidget {
  const WideComposerActionStack({
    super.key,
    required this.composer,
    required this.channelId,
    required this.guildId,
    required this.replyTo,
    required this.editingMessage,
    required this.replyMentioning,
    required this.chatNotifier,
  });

  final ComposerContext composer;
  final String channelId;
  final String guildId;
  final Message? replyTo;
  final Message? editingMessage;
  final bool replyMentioning;
  final ChatViewModel chatNotifier;

  @override
  Widget build(BuildContext context) {
    final Message? replyTo = this.replyTo;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: wideComposerActionStackColor(context),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(WideComposerLayout.boxRadius),
        ),
        border: Border(
          bottom: BorderSide(
            color: wideComposerRingColor(context, focused: false),
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          GiftChatSendBar(channelId: channelId),
          if (composer.slashSession.focusedSlot != null)
            SlashCommandParamBar(
              session: composer.slashSession,
              onClear: composer.insert.clearSlashSession,
            ),
          if (replyTo != null)
            ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: WideComposerLayout.actionRowMinHeight,
              ),
              child: ReplyInputBar(
                replyTo: replyTo,
                guildId: guildId,
                shouldReplyMention: replyMentioning,
                onToggleMention: (bool mentioning) =>
                    chatNotifier.setReplyMentioning(mentioning: mentioning),
                onCancel: chatNotifier.cancelReply,
                wideComposerAction: true,
              ),
            ),
          if (editingMessage != null)
            ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: WideComposerLayout.actionRowMinHeight,
              ),
              child: EditingInputBar(
                onCancel: chatNotifier.cancelEdit,
                wideComposerAction: true,
              ),
            ),
          ChannelAttachmentArea(channelId: channelId),
          ComposerPendingStickerBar(channelId: channelId),
        ],
      ),
    );
  }
}
