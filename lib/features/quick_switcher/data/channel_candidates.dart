import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/utils/group_dm_display_name.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

bool isSwitchableGuildChannel(Channel channel) =>
    isGuildTextBasedChannelType(channel.type) ||
    channel.type == ChannelType.unknown ||
    isThreadFeatureChannelType(channel.type.wireValue);

QuickSwitcherChannelCandidate guildChannelCandidate(
  Channel channel, {
  required String guildName,
  Channel? parent,
}) {
  final String? threadParentName = isThreadChannelType(channel.type.wireValue)
      ? parent?.name
      : null;
  return QuickSwitcherChannelCandidate(
    id: channel.id,
    title: channel.name,
    subtitle: threadParentName == null
        ? guildName
        : '$threadParentName · $guildName',
    channelId: channel.id,
    guildId: channel.guildId,
    isVoice: channel.type.isVoiceLike,
    channelType: channel.type,
    guildName: guildName,
    parentId: channel.parentId,
    parentName: parent?.name,
    position: channel.position,
    parentPosition: parent?.position,
  );
}

QuickSwitcherGroupDmCandidate groupDmCandidate(
  DmConversation convo, {
  required FluxerLocalizations l10n,
  String? currentUserId,
}) {
  final String title = resolveGroupDmDisplayName(
    dm: convo,
    l10n: l10n,
    currentUserId: currentUserId,
  );
  final List<String> participantNames = <String>[
    for (final GroupMemberInfo member in convo.groupMembers) member.name,
  ];
  final String subtitle = participantNames.isNotEmpty
      ? participantNames.join(', ')
      : l10n.userProfileGroupMemberCount(convo.memberCount);
  return QuickSwitcherGroupDmCandidate(
    id: convo.id,
    title: title,
    subtitle: subtitle,
    channelId: convo.id,
    icon: convo.icon,
    groupMembers: convo.groupMembers,
    memberFields: participantNames,
  );
}
