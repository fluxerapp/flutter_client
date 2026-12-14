import 'package:fluxer_app/core/synced_preferences/channel_frecency.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/channel_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/frequent_item.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/frequent_kind.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/group_dm_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/guild_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_sources.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_weights.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/user_candidate.dart';

DestinationUserCandidate destinationUserCandidate(
  QuickSwitcherUserCandidate candidate,
) => DestinationUserCandidate(
  id: candidate.userId,
  username: candidate.username ?? candidate.subtitle ?? candidate.title,
  friendAlias: candidate.friendAlias,
  globalName: candidate.globalName,
  nicknames: candidate.nicknames,
);

DestinationSearchSources buildDestinationSearchSources({
  required QuickSwitcherCandidateSets sets,
  ChannelFrecencyUsage frecency = const <String, ChannelFrecencyUse>{},
  int? nowMs,
}) {
  final int now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
  bool hasFrecency(String id) {
    final ChannelFrecencyUse? use = frecency[id];
    return use != null && channelFrecencyHeat(use, now) > 0;
  }

  final List<DestinationChannelCandidate> channels =
      <DestinationChannelCandidate>[
        for (final QuickSwitcherChannelCandidate channel
            in <QuickSwitcherChannelCandidate>[
              ...sets.textChannels,
              ...sets.threads,
              ...sets.voiceChannels,
            ])
          DestinationChannelCandidate(
            id: channel.channelId,
            name: channel.title,
            isVoice: channel.isVoice,
            guildId: channel.guildId,
            guildName: channel.guildName,
            parentName: channel.parentName,
            hasFrecency:
                !isThreadChannelType(channel.channelType.wireValue) &&
                hasFrecency(channel.channelId),
          ),
      ];
  final List<DestinationFrequentItem> frequent = <DestinationFrequentItem>[
    for (final String id in rankFrequentChannelIds(frecency, now))
      _frequentItem(id, sets, channelFrecencyHeat(frecency[id]!, now)),
  ];
  return DestinationSearchSources(
    users: <DestinationUserCandidate>[
      for (final QuickSwitcherUserCandidate user in sets.users)
        destinationUserCandidate(user),
    ],
    groupDms: <DestinationGroupDmCandidate>[
      for (final QuickSwitcherGroupDmCandidate groupDm in sets.groupDms)
        DestinationGroupDmCandidate(
          id: groupDm.channelId,
          name: groupDm.title,
          memberFields: groupDm.memberFields,
        ),
    ],
    channels: channels,
    guilds: <DestinationGuildCandidate>[
      for (final QuickSwitcherGuildCandidate guild in sets.guilds)
        DestinationGuildCandidate(id: guild.guild.id, name: guild.title),
    ],
    weights: buildDestinationSearchWeights(
      dmUserIds: <String>[
        for (final QuickSwitcherUserCandidate user in sets.users)
          if (user.dmChannelId != null) user.userId,
      ],
      frequent: frequent,
      friendIds: <String>[
        for (final QuickSwitcherUserCandidate user in sets.users)
          if (user.isFriend) user.userId,
      ],
    ),
  );
}

DestinationFrequentItem _frequentItem(
  String id,
  QuickSwitcherCandidateSets sets,
  int heat,
) {
  final double score = heat.toDouble();
  if (sets.guildById.containsKey(id)) {
    return DestinationFrequentItem(
      id: id,
      kind: DestinationFrequentKind.guild,
      score: score,
    );
  }
  final QuickSwitcherUserCandidate? dmUser = sets.userByChannelId[id];
  if (dmUser != null) {
    return DestinationFrequentItem(
      id: id,
      kind: DestinationFrequentKind.dm,
      recipientId: dmUser.userId,
      score: score,
    );
  }
  if (sets.groupDmByChannelId.containsKey(id)) {
    return DestinationFrequentItem(
      id: id,
      kind: DestinationFrequentKind.groupDm,
      score: score,
    );
  }
  final QuickSwitcherChannelCandidate? channel = sets.channelById[id];
  final DestinationFrequentKind kind = switch (channel?.channelType) {
    ChannelType.guildText ||
    ChannelType.guildAnnouncement => DestinationFrequentKind.text,
    ChannelType.guildVoice ||
    ChannelType.guildStageVoice => DestinationFrequentKind.voice,
    _ => DestinationFrequentKind.other,
  };
  return DestinationFrequentItem(id: id, kind: kind, score: score);
}
