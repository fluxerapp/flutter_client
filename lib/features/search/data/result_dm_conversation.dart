import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart';

DmConversation? searchResultDmConversation(ChannelResponse channel) {
  final int type = channel.type.json ?? 0;
  final String? guildId = channel.guildId;
  if ((guildId != null && guildId.isNotEmpty) ||
      !(isDmChannelType(type) ||
          isDmGroupType(type) ||
          isDmPersonalNotesType(type))) {
    return null;
  }
  final List<UserPartialResponse> recipients =
      dmRecipientUsersFromChannelResponse(channel);
  final UserPartialResponse? recipient = recipients.isEmpty
      ? null
      : recipients.first;
  return DmConversation(
    id: channel.id,
    type: type,
    recipientId: recipient?.id ?? channel.ownerId ?? channel.id,
    recipientName: recipient?.globalName ?? recipient?.username ?? '',
    recipientUsername: recipient?.username,
    recipientDiscriminator: recipient?.discriminator,
    recipientAvatar: recipient?.avatar,
    name: channel.name,
    icon: channel.icon,
    ownerId: channel.ownerId,
    recipientCount: recipients.length + 1,
    isBot: recipient?.bot ?? false,
    isSystem: recipient?.system ?? false,
    lastMessage: '',
    lastMessageId: channel.lastMessageId,
    lastMessageTime: dateTimeFromSnowflakeAsLocalOrNow(
      channel.lastMessageId ?? channel.id,
    ),
    groupMembers: <GroupMemberInfo>[
      for (final UserPartialResponse user in recipients)
        GroupMemberInfo(
          id: user.id,
          name: user.globalName ?? user.username,
          avatar: user.avatar,
        ),
    ],
    channelNicks: channel.nicks ?? const <String, String>{},
    remoteRecipientIds: <String>[
      for (final UserPartialResponse user in recipients) user.id,
    ],
  );
}
