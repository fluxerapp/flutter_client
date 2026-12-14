import 'package:fluxer_app/core/deep_links/path_policy.dart';
import 'package:fluxer_app/core/utils/channel_jump_link.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

List<QuickSwitcherResult> linkResultsForQuery(
  String query,
  FluxerLocalizations l10n,
) {
  final String trimmed = query.trim();
  if (trimmed.isEmpty) {
    return const <QuickSwitcherResult>[];
  }
  final ChannelJumpLink? jump = parseChannelJumpLink(trimmed);
  if (jump != null) {
    return <QuickSwitcherResult>[
      QuickSwitcherLinkResult(
        title: l10n.quickSwitcherGoToMessage,
        subtitle: trimmed,
        path: _channelJumpLinkPath(jump),
      ),
    ];
  }
  final Uri? appLink = parseFluxerAppLinkUri(trimmed);
  if (appLink != null && isAllowedDeepLinkPath(appLink)) {
    return <QuickSwitcherResult>[
      QuickSwitcherLinkResult(
        title: l10n.quickSwitcherOpenLink,
        subtitle: trimmed,
        path: trimmed,
      ),
    ];
  }
  return const <QuickSwitcherResult>[];
}

String _channelJumpLinkPath(ChannelJumpLink link) => switch (link) {
  MessageJumpLink(:final scope, :final channelId, :final messageId) =>
    '/channels/$scope/$channelId/$messageId',
  ChannelJumpLink(:final scope, :final channelId) =>
    '/channels/$scope/$channelId',
};
