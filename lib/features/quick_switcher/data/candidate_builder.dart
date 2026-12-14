import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/quick_switcher/data/channel_candidates.dart';
import 'package:fluxer_app/features/quick_switcher/data/shortcut_candidates.dart';
import 'package:fluxer_app/features/quick_switcher/data/user_candidates.dart';
import 'package:fluxer_app/features/quick_switcher/domain/build_input.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';

QuickSwitcherCandidateSets buildQuickSwitcherCandidateSets(
  QuickSwitcherBuildInput input,
) {
  final Map<String, Guild> guildsById = <String, Guild>{
    for (final Guild guild in input.guilds)
      if (!guild.unavailable) guild.id: guild,
  };
  final Map<String, Channel> channelsById = <String, Channel>{
    for (final Channel channel in input.guildChannels) channel.id: channel,
  };
  final List<QuickSwitcherChannelCandidate> textChannels =
      <QuickSwitcherChannelCandidate>[];
  final List<QuickSwitcherChannelCandidate> threads =
      <QuickSwitcherChannelCandidate>[];
  final List<QuickSwitcherChannelCandidate> voiceChannels =
      <QuickSwitcherChannelCandidate>[];
  for (final Channel channel in input.guildChannels) {
    final Guild? guild = guildsById[channel.guildId];
    if (guild == null || !isSwitchableGuildChannel(channel)) {
      continue;
    }
    final QuickSwitcherChannelCandidate candidate = guildChannelCandidate(
      channel,
      guildName: guild.name,
      parent: channelsById[channel.parentId],
    );
    if (channel.type.isVoiceLike) {
      voiceChannels.add(candidate);
    } else if (isThreadChannelType(channel.type.wireValue)) {
      threads.add(candidate);
    } else {
      textChannels.add(candidate);
    }
  }
  return QuickSwitcherCandidateSets(
    users: _userCandidates(input),
    groupDms: <QuickSwitcherGroupDmCandidate>[
      if (!input.directMessagesDisabled)
        for (final DmConversation convo in input.conversations)
          if (convo.isGroup)
            groupDmCandidate(
              convo,
              l10n: input.l10n,
              currentUserId: input.currentUserId,
            ),
    ],
    textChannels: textChannels,
    threads: threads,
    voiceChannels: voiceChannels,
    guilds: <QuickSwitcherGuildCandidate>[
      for (final Guild guild in input.guilds)
        QuickSwitcherGuildCandidate(
          id: guild.id,
          title: guild.name,
          guild: guild,
        ),
    ],
    virtualGuilds: virtualGuildCandidates(input),
    settings: settingsCandidates(input),
    guildMemberIds: <String>{
      for (final Member member in input.guildMembers) member.id,
    },
  );
}

List<QuickSwitcherUserCandidate> _userCandidates(
  QuickSwitcherBuildInput input,
) {
  final Map<String, String?> friendNicknameById = friendNicknamesById(
    input.friends,
  );
  final Map<String, QuickSwitcherUserCandidate> users =
      <String, QuickSwitcherUserCandidate>{};
  if (!input.directMessagesDisabled) {
    final Set<String> friendIds = <String>{
      for (final Friend friend in input.friends)
        if (friend.friendStatus == FriendStatus.accepted) friend.id,
    };
    final Map<String, String> dmChannelIdByUserId = <String, String>{};
    for (final DmConversation convo in input.conversations) {
      if (convo.isGroup) {
        continue;
      }
      dmChannelIdByUserId.putIfAbsent(convo.recipientId, () => convo.id);
      if (convo.isPersonalNotes) {
        continue;
      }
      final String? friendAlias = friendNicknameById[convo.recipientId];
      users[convo.recipientId] = dmUserCandidate(
        convo,
        title: convo.displayNameWith(friendAlias),
        friendAlias: friendAlias,
        isFriend: friendIds.contains(convo.recipientId),
      );
    }
    for (final Friend friend in input.friends) {
      if (friend.friendStatus != FriendStatus.accepted) {
        continue;
      }
      users.putIfAbsent(
        friend.id,
        () => friendUserCandidate(
          friend,
          dmChannelId: dmChannelIdByUserId[friend.id],
          uniqueUsernames: input.uniqueUsernames,
        ),
      );
    }
  }
  for (final Member member in input.guildMembers) {
    if (member.id == input.currentUserId) {
      continue;
    }
    users.putIfAbsent(
      member.id,
      () => memberUserCandidate(
        member,
        friendNickname: friendNicknameById[member.id],
      ),
    );
  }
  return users.values.toList();
}
