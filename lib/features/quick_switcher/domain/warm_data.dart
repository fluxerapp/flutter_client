import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_sources.dart';
import 'package:fluxer_app/features/quick_switcher/domain/unread_channel.dart';

class QuickSwitcherWarmData {
  const QuickSwitcherWarmData({
    this.unreadChannels = const <QuickSwitcherUnreadChannel>[],
    this.guildChannelsById = const <String, Channel>{},
    this.conversationsById = const <String, DmConversation>{},
    this.sources = const DestinationSearchSources(),
    this.recentAuthors = const <QuickSwitcherUserCandidate>[],
  });

  final List<QuickSwitcherUnreadChannel> unreadChannels;
  final Map<String, Channel> guildChannelsById;
  final Map<String, DmConversation> conversationsById;
  final DestinationSearchSources sources;
  final List<QuickSwitcherUserCandidate> recentAuthors;
}
