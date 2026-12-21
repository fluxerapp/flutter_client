import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/quick_switcher/data/general_results.dart';
import 'package:fluxer_app/features/quick_switcher/domain/destination/search_context.dart';
import 'package:fluxer_app/features/quick_switcher/domain/other_account_index.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/unicode_confusables.dart';

const int _kResultsPerAccount = 5;

List<QuickSwitcherResult> generateOtherAccountDestinationResults({
  required String search,
  required List<QuickSwitcherOtherAccountIndex> accounts,
  required FluxerLocalizations l10n,
}) => <QuickSwitcherResult>[
  if (search.trim().isNotEmpty)
    for (final QuickSwitcherOtherAccountIndex index in accounts)
      ...generateQuickSwitcherGeneralResults(
            search: search.trim(),
            context: DestinationSearchContext(
              sets: index.sets,
              sources: index.sources,
              confusables: unicodeConfusables,
              currentUserId: index.account.userId,
            ),
            l10n: l10n,
          )
          .map((QuickSwitcherResult result) => _onAccount(index, result))
          .nonNulls
          .take(_kResultsPerAccount),
];

QuickSwitcherAccountDestinationResult? _onAccount(
  QuickSwitcherOtherAccountIndex index,
  QuickSwitcherResult result,
) {
  final (String path, ChannelType? type)? target = switch (result) {
    QuickSwitcherUserResult(:final String dmChannelId) => (
      RoutePaths.dmChannel(dmChannelId),
      ChannelType.dm,
    ),
    QuickSwitcherGroupDmResult(:final channelId) => (
      RoutePaths.dmChannel(channelId),
      ChannelType.groupDm,
    ),
    QuickSwitcherTextChannelResult(
      :final channelId,
      :final guildId,
      :final channelType,
    ) =>
      (RoutePaths.guildChannel(guildId, channelId), channelType),
    QuickSwitcherVoiceChannelResult(:final channelId, :final guildId) => (
      RoutePaths.guildChannel(guildId, channelId),
      ChannelType.guildVoice,
    ),
    QuickSwitcherGuildResult(:final guild) => (
      RoutePaths.guild(guild.id),
      null,
    ),
    _ => null,
  };
  if (target == null) {
    return null;
  }
  final String name = index.account.displayName;
  final String? community = switch (result) {
    QuickSwitcherTextChannelResult() ||
    QuickSwitcherVoiceChannelResult() => result.subtitle,
    _ => null,
  };
  return QuickSwitcherAccountDestinationResult(
    title: result.title,
    subtitle: community == null || community.isEmpty
        ? name
        : '$community · $name',
    account: index.account,
    path: target.$1,
    channelType: target.$2,
  );
}
