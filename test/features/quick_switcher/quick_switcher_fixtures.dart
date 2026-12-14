import 'package:fluxer_app/core/synced_preferences/channel_frecency.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/quick_switcher/data/candidate_builder.dart';
import 'package:fluxer_app/features/quick_switcher/data/channel_resolver.dart';
import 'package:fluxer_app/features/quick_switcher/data/search_sources.dart';
import 'package:fluxer_app/features/quick_switcher/domain/build_input.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_context.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';

import '../../helpers/test_l10n.dart';

const Guild testGuild = Guild(id: 'g1', name: 'Guild');
const Guild testOtherGuild = Guild(id: 'g2', name: 'Other');

QuickSwitcherChannelResolver testChannelResolver({
  List<Channel> guildChannels = const <Channel>[],
  List<DmConversation> conversations = const <DmConversation>[],
  List<Guild> guilds = const <Guild>[],
}) {
  return QuickSwitcherChannelResolver(
    l10n: testL10n,
    guildChannelsById: <String, Channel>{
      for (final Channel channel in guildChannels) channel.id: channel,
    },
    conversationsById: <String, DmConversation>{
      for (final DmConversation convo in conversations) convo.id: convo,
    },
    guildsById: <String, Guild>{
      for (final Guild guild in guilds) guild.id: guild,
    },
  );
}

QuickSwitcherCandidateSets testCandidateSets({
  List<Channel> channels = const <Channel>[],
  List<Guild> guilds = const <Guild>[],
  List<DmConversation> conversations = const <DmConversation>[],
  bool hasFavorites = false,
  bool favoritesEnabled = false,
  Set<UserSettingsSection> settingsSections = const <UserSettingsSection>{},
}) => buildQuickSwitcherCandidateSets(
  QuickSwitcherBuildInput(
    l10n: testL10n,
    currentUserId: '1',
    conversations: conversations,
    friends: const [],
    guildChannels: channels,
    guilds: guilds,
    guildMembers: const [],
    hasFavorites: hasFavorites,
    favoritesEnabled: favoritesEnabled,
    settingsSections: settingsSections,
  ),
);

DestinationSearchContext testSearchContext(
  QuickSwitcherCandidateSets sets, {
  ChannelFrecencyUsage frecency = const <String, ChannelFrecencyUse>{},
  String? currentGuildId,
}) => DestinationSearchContext(
  sets: sets,
  sources: buildDestinationSearchSources(sets: sets, frecency: frecency),
  currentUserId: '1',
  currentGuildId: currentGuildId,
);

DmConversation testDm(String id, String userId, String name) => DmConversation(
  id: id,
  type: 1,
  recipientId: userId,
  recipientName: name,
  recipientUsername: name.toLowerCase(),
  lastMessage: '',
  lastMessageTime: DateTime(2026, 4, 2, 12),
);

List<String> resultTitles(List<QuickSwitcherResult> results) => <String>[
  for (final QuickSwitcherResult result in results)
    if (result is QuickSwitcherHeaderResult)
      '# ${result.title}'
    else
      result.title,
];

ChannelFrecencyUsage testFrecency(List<String> ids) {
  final int now = DateTime.now().millisecondsSinceEpoch;
  return <String, ChannelFrecencyUse>{
    for (final String id in ids)
      id: ChannelFrecencyUse(totalUses: 3, recentUses: <int>[now, now, now]),
  };
}
