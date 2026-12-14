import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/permissions/channel_permission_reads.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/data/read_state_repository.dart';
import 'package:fluxer_app/features/chat/domain/fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/forward_message_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/remove_all_reactions_confirm_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/system_message_actions_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/message_bottom_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/quick_reaction_row.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/confirm_preview.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_usage_provider.dart';
import 'package:fluxer_app/features/chat/utils/messages/action_permissions.dart';
import 'package:fluxer_app/features/moderation/domain/iar_context.dart';
import 'package:fluxer_app/features/moderation/presentation/report_flow/open_report_flow.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_confirm_sheet.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_dart/constants.dart';

Future<void> showSearchMessageActions(
  BuildContext context,
  WidgetRef ref, {
  required MessageSearchResultEntry entry,
  required String searchChannelId,
  required VoidCallback onJump,
  required VoidCallback onDeleted,
}) async {
  final Message message = entry.message;
  final String? guildId = (entry.guildId?.isEmpty ?? true)
      ? null
      : entry.guildId;
  final bool isDm = guildId == null;
  final bool sameChannel = message.channelId == searchChannelId;
  final String? currentUserId = ref.read(currentUserIdProvider);
  final bool isOwn = currentUserId != null && message.authorId == currentUserId;
  int? bits;
  if (!isDm) {
    try {
      bits = await readEffectiveGuildChannelPermissionBits(
        container: ref.container,
        channelId: message.channelId,
      );
    } on Object {
      bits = null;
    }
  }
  if (!context.mounted) {
    return;
  }
  final bool canSend =
      isDm ||
      (bits != null && hasPermission(bits, PermissionBits.sendMessages));
  final bool canReact =
      sameChannel &&
      canAddReactionsInChannel(isDmChannel: isDm, channelPermissionBits: bits);
  final MessageAction? action = await showMessageBottomSheet(
    context,
    message: message,
    isOwnMessage: isOwn,
    isDmChannel: isDm,
    canDelete: canDeleteMessage(
      message: message,
      currentUserId: currentUserId,
      isDmChannel: isDm,
      channelPermissionBits: bits,
    ),
    canReport: message.isReportable && !isOwn,
    canAddReactions: canReact,
    canPinMessage: canPinMessageInChannel(
      isDmChannel: isDm,
      channelPermissionBits: bits,
    ),
    canManageMessages:
        sameChannel &&
        canManageMessagesInChannel(
          isDmChannel: isDm,
          channelPermissionBits: bits,
        ),
    canSendMessages: sameChannel && canSend,
    developerMode: ref.read(
      userSettingsViewModelProvider.select((s) => s.developerMode),
    ),
    quickReactionChannelId: message.channelId,
    quickReactionGuildId: guildId,
    onQuickReaction: canReact
        ? (QuickReactionItem item) =>
              toggleSystemMessageQuickReaction(ref, message, item)
        : null,
    hostRef: ref,
  );
  if (action == null || !context.mounted) {
    return;
  }
  final ChatViewModel chat = ref.read(chatViewModelProvider.notifier);
  await dispatchMessageAction(
    ref: ref,
    context: context,
    message: message,
    action: action,
    previewRoleGuildId: guildId,
    callbacks: MessageActionCallbacks(
      onReply: () {
        onJump();
        if (sameChannel) {
          chat.startReply(message);
        }
      },
      onEdit: () {
        onJump();
        if (sameChannel) {
          chat.startEdit(message);
        }
      },
      onForward: () =>
          unawaited(showForwardMessageSheet(context, message: message)),
      onDelete: () => unawaited(
        _deleteSearchResultMessage(
          context,
          ref,
          message: message,
          guildId: guildId,
          sameChannel: sameChannel,
          onDeleted: onDeleted,
        ),
      ),
      onMarkAsUnread: () => unawaited(
        sameChannel
            ? chat.markMessageUnread(message.id)
            : ReadStateRepository(
                ref.read(fluxerClientProvider),
                ref.read(fluxerDatabaseProvider),
              ).markMessageUnread(
                channelId: message.channelId,
                messageId: message.id,
                currentUserId: currentUserId,
              ),
      ),
      onReport: () => unawaited(
        openReportFlow(
          context,
          iarContext: IarMessageContext(message: message, guildId: guildId),
        ),
      ),
      onAddReaction: sameChannel
          ? () => unawaited(
              FluxerEmojiPickerSheet.show(
                context,
                channelId: message.channelId,
                visibleTabs: const <ExpressionPickerTab>[
                  ExpressionPickerTab.emojis,
                ],
                usageHistory: EmojiUsageHistory.reaction,
                onEmojiSelected: (FluxerSelectedEmoji emoji) =>
                    toggleSystemMessageReactionFromEmoji(ref, message, emoji),
              ),
            )
          : null,
      onRemoveAllReactions: sameChannel
          ? () => unawaited(
              showRemoveAllReactionsConfirmSheet(
                context,
                ref,
                messageId: message.id,
              ),
            )
          : null,
    ),
  );
}

Future<void> _deleteSearchResultMessage(
  BuildContext context,
  WidgetRef ref, {
  required Message message,
  required String? guildId,
  required bool sameChannel,
  required VoidCallback onDeleted,
}) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final bool? confirmed = await FluxerConfirmSheet.show(
    context,
    title: l10n.chatMessageDeleteConfirmTitle,
    description: message.isCrossposted
        ? l10n.chatMessageDeletePublished
        : l10n.chatMessageDeleteConfirmDescription,
    body: MessageConfirmPreview(message: message, guildId: guildId),
    confirmLabel: l10n.chatMessageDelete,
    isDanger: true,
  );
  if (confirmed != true) {
    return;
  }
  try {
    if (sameChannel) {
      await ref.read(chatViewModelProvider.notifier).deleteMessage(message.id);
    } else {
      await ref
          .read(messageRepositoryProvider)
          .deleteMessage(channelId: message.channelId, messageId: message.id);
    }
    onDeleted();
  } on Object catch (error) {
    if (context.mounted) {
      await showApiError(context, ApiErrorAction.deleteMessage, error);
    }
  }
}
