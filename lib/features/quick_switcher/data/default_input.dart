import 'package:fluxer_app/features/quick_switcher/data/channel_resolver.dart';
import 'package:fluxer_app/features/quick_switcher/domain/recent_channel_visit.dart';
import 'package:fluxer_app/features/quick_switcher/domain/unread_channel.dart';

class QuickSwitcherDefaultInput {
  const QuickSwitcherDefaultInput({
    required this.resolver,
    required this.recentVisits,
    required this.unreadChannels,
    this.currentChannelId,
    this.currentGuildId,
  });

  final QuickSwitcherChannelResolver resolver;
  final List<RecentChannelVisit> recentVisits;
  final List<QuickSwitcherUnreadChannel> unreadChannels;
  final String? currentChannelId;
  final String? currentGuildId;
}
