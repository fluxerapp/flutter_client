import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/channel_details_sheet_states.dart';
import 'package:fluxer_app/features/search/domain/active_filter.dart';
import 'package:fluxer_app/features/search/domain/failure.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/controller.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/landing/panel.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/results/message_list.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/results/skeleton.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/suggestions/panel.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ChannelSearchBody extends StatelessWidget {
  const ChannelSearchBody({
    required this.controller,
    required this.state,
    required this.scrollController,
    required this.onPickDate,
    required this.onOpenResult,
    super.key,
  });

  final ChannelSearchMobileController controller;
  final SearchResultsState state;
  final ScrollController scrollController;
  final ValueChanged<SearchTokenKind> onPickDate;
  final ValueChanged<MessageSearchResultEntry> onOpenResult;

  bool get _showsSkeleton =>
      controller.typingPending || (state.isSearching && state.results.isEmpty);

  String get _key {
    final SearchActiveFilter? active = controller.activeFilter;
    if (active != null) {
      return 'suggest-${active.kind.key}';
    }
    if (!controller.hasQuery) {
      return 'landing';
    }
    return _showsSkeleton ? 'loading' : 'results';
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: context.motion.fast,
      child: KeyedSubtree(
        key: ValueKey<String>(_key),
        child: _content(FluxerLocalizations.of(context)),
      ),
    );
  }

  Widget _content(FluxerLocalizations l10n) {
    final SearchActiveFilter? active = controller.activeFilter;
    if (active != null) {
      return ChannelSearchFilterSuggestions(
        filter: active,
        channelId: controller.channelId,
        guildId: controller.guildId,
        scope: controller.scope,
        hidePersonalInformation: controller.hidesPersonalInformation,
        onPick: controller.addToken,
        onPickDate: onPickDate,
      );
    }
    if (!controller.hasQuery) {
      return ChannelSearchLanding(
        contextKey: controller.contextKey,
        guildId: controller.guildId,
        isGuildChannel: controller.isGuild,
        hidePersonalInformation: controller.hidesPersonalInformation,
        onRestore: controller.restoreRecent,
        onStartFilter: controller.startFilter,
      );
    }
    if (_showsSkeleton) {
      return const ChannelSearchSkeleton();
    }
    if (state.isUnsearchable) {
      return ChannelDetailsEmptyState(
        icon: PhosphorIconsBold.warningCircle,
        title: l10n.channelSearchNothingToSearchTitle,
        body: l10n.channelSearchNothingToSearchBody(state.unsearchableQuery),
        liveTitle: true,
      );
    }
    final SearchFailure? failure = state.failure;
    if (failure != null && state.results.isEmpty) {
      return ChannelDetailsErrorState(
        title: l10n.channelSearchErrorTitle,
        body: failure.serverMessage ?? l10n.channelSearchErrorFallback,
        retryLabel: l10n.channelSearchTryAgain,
        onRetry: controller.runSearch,
      );
    }
    if (state.indexing) {
      return ChannelDetailsEmptyState(
        icon: PhosphorIconsBold.clockCounterClockwise,
        title: l10n.channelDetailsSearchIndexingTitle,
        body: l10n.channelDetailsSearchIndexingBody,
      );
    }
    if (state.results.isEmpty) {
      return ChannelDetailsEmptyState(
        icon: PhosphorIconsBold.magnifyingGlass,
        title: l10n.channelDetailsSearchNoResultsTitle,
        body: l10n.channelDetailsSearchNoResultsBody,
      );
    }
    return ChannelSearchResultList(
      state: state,
      channelId: controller.channelId,
      scrollController: scrollController,
      provider: controller.provider,
      onOpenResult: onOpenResult,
    );
  }
}
