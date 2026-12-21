import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/utils/channel_semantics.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result_unread_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/navigation_item_semantics.dart';

String? quickSwitcherResultSubtitle(QuickSwitcherResult result) {
  final String? value = result.subtitle;
  return value == null || value.trim().isEmpty ? null : value;
}

String? _resultKindWord(FluxerLocalizations l10n, QuickSwitcherResult result) =>
    switch (result) {
      QuickSwitcherUserResult() => l10n.navA11yKindUser,
      QuickSwitcherGroupDmResult() => l10n.navA11yKindGroupDm,
      QuickSwitcherTextChannelResult(:final channelType) =>
        channelKindSemanticWord(l10n, channelType),
      QuickSwitcherVoiceChannelResult() => channelKindSemanticWord(
        l10n,
        ChannelType.guildVoice,
      ),
      QuickSwitcherGuildResult() => l10n.navA11yKindCommunity,
      QuickSwitcherAccountResult() => l10n.navA11yKindAccount,
      QuickSwitcherAccountDestinationResult(channelType: null) =>
        l10n.navA11yKindCommunity,
      QuickSwitcherAccountDestinationResult(channelType: ChannelType.dm) =>
        l10n.navA11yKindUser,
      QuickSwitcherAccountDestinationResult(channelType: ChannelType.groupDm) =>
        l10n.navA11yKindGroupDm,
      QuickSwitcherAccountDestinationResult(:final channelType?) =>
        channelKindSemanticWord(l10n, channelType),
      QuickSwitcherVirtualGuildResult() ||
      QuickSwitcherSettingsResult() ||
      QuickSwitcherLinkResult() ||
      QuickSwitcherHeaderResult() => null,
    };

String quickSwitcherResultSemanticLabel(
  FluxerLocalizations l10n,
  QuickSwitcherResult result, {
  QuickSwitcherResultUnreadState unreadState =
      const QuickSwitcherResultUnreadState(),
  int position = 0,
  int resultCount = 0,
}) => navigationItemSemanticLabel(
  l10n: l10n,
  name: result.title,
  details: <String?>[
    _resultKindWord(l10n, result),
    quickSwitcherResultSubtitle(result),
    if (position > 0 && resultCount > 0)
      l10n.quickSwitcherResultPosition(position, resultCount),
  ],
  hasUnread: unreadState.hasUnread && unreadState.mentionCount == 0,
  mentionCount: unreadState.mentionCount,
);
