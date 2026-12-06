import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_message_permissions_provider.dart';
import 'package:fluxer_app/features/dm/domain/dm_channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/gifts/domain/send_channel.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';

GiftSendChannel? readGiftSendChannel(WidgetRef ref, String? channelId) {
  if (channelId == null || channelId.isEmpty) {
    return null;
  }
  final bool canPost = readChannelMessagePermissionsForComposer(
    ref,
    channelId,
  ).isComposerEnabled;
  final DmConversation? dm = findDmById(
    ref.read(dmViewModelProvider).conversations,
    channelId,
  );
  if (dm != null) {
    final bool isGroup = isDmGroupType(dm.type);
    return GiftSendChannel(
      id: channelId,
      name: dm.name ?? dm.recipientName,
      isDm: isDmChannelType(dm.type),
      isGroupDm: isGroup,
      canPost: canPost && !isSystemDmConversation(dm),
      recipientId: isGroup || dm.isBot ? null : dm.recipientId,
      recipientName: isGroup ? null : dm.recipientName,
      memberIds: <String>[
        for (final GroupMemberInfo member in dm.groupMembers) member.id,
      ],
    );
  }
  final Channel? channel = ref.read(channelByIdProvider(channelId)).value;
  if (channel == null) {
    return null;
  }
  return GiftSendChannel(
    id: channelId,
    name: channel.name,
    isDm: false,
    isGroupDm: false,
    canPost: canPost,
    guildId: channel.guildId.isEmpty ? null : channel.guildId,
  );
}
