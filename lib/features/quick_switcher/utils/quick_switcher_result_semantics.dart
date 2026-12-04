import 'dart:async';

import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/utils/channel_semantics.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_result_unread_state.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/navigation_item_semantics.dart';

String quickSwitcherResultTitle(QuickSwitcherResult result) => switch (result) {
  QuickSwitcherUserResult(:final title) => title,
  QuickSwitcherGroupDmResult(:final title) => title,
  QuickSwitcherTextChannelResult(:final title) => title,
  QuickSwitcherVoiceChannelResult(:final title) => title,
  QuickSwitcherGuildResult(:final title) => title,
  QuickSwitcherVirtualGuildResult(:final title) => title,
  QuickSwitcherSettingsResult(:final title) => title,
  QuickSwitcherLinkResult(:final title) => title,
  QuickSwitcherAccountResult(:final title) => title,
  QuickSwitcherHeaderResult(:final title) => title,
};

String? quickSwitcherResultSubtitle(QuickSwitcherResult result) {
  final String? value = switch (result) {
    QuickSwitcherUserResult(:final subtitle) => subtitle,
    QuickSwitcherGroupDmResult(:final subtitle) => subtitle,
    QuickSwitcherTextChannelResult(:final subtitle) => subtitle,
    QuickSwitcherVoiceChannelResult(:final subtitle) => subtitle,
    QuickSwitcherGuildResult(:final subtitle) => subtitle,
    QuickSwitcherVirtualGuildResult(:final subtitle) => subtitle,
    QuickSwitcherSettingsResult(:final subtitle) => subtitle,
    QuickSwitcherLinkResult(:final subtitle) => subtitle,
    QuickSwitcherAccountResult(:final subtitle) => subtitle,
    QuickSwitcherHeaderResult() => null,
  };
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
}) => navigationItemSemanticLabel(
  l10n: l10n,
  name: quickSwitcherResultTitle(result),
  details: <String?>[
    _resultKindWord(l10n, result),
    quickSwitcherResultSubtitle(result),
  ],
  hasUnread: unreadState.hasUnread && unreadState.mentionCount == 0,
  mentionCount: unreadState.mentionCount,
);

const Duration _kResultCountAnnounceDelay = Duration(milliseconds: 600);

Timer scheduleQuickSwitcherResultCountAnnouncement(
  BuildContext context,
  QuickSwitcherState Function() readState,
) => Timer(_kResultCountAnnounceDelay, () {
  if (!context.mounted) {
    return;
  }
  final QuickSwitcherState state = readState();
  if (state.query.trim().isEmpty) {
    return;
  }
  final int count = state.results
      .where((QuickSwitcherResult r) => r is! QuickSwitcherHeaderResult)
      .length;
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  announceForScreenReader(
    context,
    count == 0
        ? l10n.quickSwitcherNoMatchesFound
        : l10n.navA11yQuickSwitcherResultCount(count),
  );
});
