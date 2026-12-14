import 'package:fluxer_app/features/chat/domain/message_render_settings.dart';

class MessageTileScope {
  const MessageTileScope({
    required this.highlightedMessageId,
    required this.replyingToMessageId,
    required this.currentUserId,
    required this.isDmChannel,
    required this.guildId,
    required this.channelPermissionBits,
    required this.canSendMessages,
    required this.canAddReactions,
    required this.canPinMessage,
    required this.canManageMessages,
    required this.renderSettings,
    required this.blockedUserIds,
    required this.revealedCollapsedGroupKey,
    required this.isGuildSendDisabled,
  });

  final String? highlightedMessageId;
  final String? replyingToMessageId;
  final String? currentUserId;
  final bool isDmChannel;
  final String? guildId;
  final int? channelPermissionBits;
  final bool canSendMessages;
  final bool canAddReactions;
  final bool canPinMessage;
  final bool canManageMessages;
  final MessageRenderSettings renderSettings;
  final Set<String> blockedUserIds;
  final String? revealedCollapsedGroupKey;
  final bool isGuildSendDisabled;
}
