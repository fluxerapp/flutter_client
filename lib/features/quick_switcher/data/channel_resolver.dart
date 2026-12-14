import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/quick_switcher/data/channel_candidates.dart';
import 'package:fluxer_app/features/quick_switcher/data/result_converters.dart';
import 'package:fluxer_app/features/quick_switcher/data/user_candidates.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

class QuickSwitcherChannelResolver {
  const QuickSwitcherChannelResolver({
    required this.l10n,
    required this.guildChannelsById,
    required this.conversationsById,
    required this.guildsById,
  });

  final FluxerLocalizations l10n;
  final Map<String, Channel> guildChannelsById;
  final Map<String, DmConversation> conversationsById;
  final Map<String, Guild> guildsById;

  QuickSwitcherResult? resultForChannelId(
    String channelId, {
    String? viewContext,
  }) {
    final QuickSwitcherCandidate? candidate = _candidateForChannelId(channelId);
    if (candidate == null) {
      return null;
    }
    return candidateToQuickSwitcherResult(
      candidate,
      l10n,
      viewContext: viewContext,
    );
  }

  QuickSwitcherCandidate? _candidateForChannelId(String channelId) {
    final Channel? guildChannel = guildChannelsById[channelId];
    if (guildChannel != null) {
      if (!isSwitchableGuildChannel(guildChannel)) {
        return null;
      }
      return guildChannelCandidate(
        guildChannel,
        guildName: guildsById[guildChannel.guildId]?.name ?? '',
        parent: guildChannelsById[guildChannel.parentId],
      );
    }
    final DmConversation? conversation = conversationsById[channelId];
    if (conversation == null || conversation.isPersonalNotes) {
      return null;
    }
    if (conversation.isGroup) {
      return groupDmCandidate(conversation, l10n: l10n);
    }
    return dmUserCandidate(
      conversation,
      title: dmConversationDisplayName(l10n, conversation),
    );
  }
}
