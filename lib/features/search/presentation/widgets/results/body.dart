import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/search/domain/failure.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/footer/pagination.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/message_list.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/states/error_view.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/states/status_view.dart';
import 'package:fluxer_app/features/search/providers/context_cache_provider.dart';
import 'package:fluxer_app/features/search/providers/results_provider.dart';
import 'package:fluxer_app/features/search/utils/context_key.dart';
import 'package:fluxer_app/features/search/utils/result_navigator.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ChannelSearchResultsBody extends ConsumerWidget {
  const ChannelSearchResultsBody({
    required this.channelId,
    required this.guildId,
    required this.onClose,
    super.key,
  });

  final String channelId;
  final String? guildId;
  final VoidCallback onClose;

  String get _contextKey =>
      searchContextKey(channelId: channelId, guildId: guildId);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SearchResultsState state = ref.watch(
      searchResultsProvider(channelId, guildId),
    );
    if (state.isUnsearchable) {
      return ChannelSearchStatusView(
        icon: PhosphorIconsFill.warningCircle,
        title: l10n.channelSearchNothingToSearchTitle,
        body: l10n.channelSearchNothingToSearchBody(state.unsearchableQuery),
        iconSize: 80,
        liveTitle: true,
      );
    }
    if (!state.hasSearched) {
      return ChannelSearchStatusView(
        icon: PhosphorIconsFill.magnifyingGlass,
        title: l10n.channelDetailsSearchEmptyTitle,
        body: l10n.channelDetailsSearchEmptyBody,
      );
    }
    if (state.isSearching && state.results.isEmpty) {
      return const SizedBox.shrink();
    }
    final SearchFailure? failure = state.failure;
    if (failure != null) {
      return ChannelSearchErrorView(
        message: failure.serverMessage,
        onRetry: () => unawaited(_retry(ref)),
      );
    }
    if (state.indexing) {
      return ChannelSearchStatusView(
        icon: PhosphorIconsFill.clockCounterClockwise,
        title: l10n.channelDetailsSearchIndexingTitle,
        body: l10n.channelDetailsSearchIndexingBody,
        iconSize: 64,
      );
    }
    if (state.results.isEmpty) {
      return ChannelSearchStatusView(
        icon: PhosphorIconsFill.magnifyingGlass,
        title: l10n.channelDetailsSearchNoResultsTitle,
        body: l10n.channelDetailsSearchNoResultsBody,
        iconSize: 80,
      );
    }
    final int currentPage = state.query.page;
    return ChannelSearchResultList(
      key: ValueKey<String>(
        'search-results-$currentPage-${identityHashCode(state.results)}',
      ),
      initialScrollOffset:
          ref
              .read(searchContextCacheProvider)
              .snapshotFor(_contextKey)
              ?.scrollOffset ??
          0,
      onScrollOffsetChanged: (double offset) => ref
          .read(searchContextCacheProvider)
          .storeScrollOffset(_contextKey, offset),
      results: state.results,
      showGuildMeta: shouldShowGuildMetaForSearchScope(state.query.scope),
      highlightTerms: state.query.highlightTerms,
      onJump: (MessageSearchResultEntry entry) => unawaited(
        openSearchResultMessage(
          container: ref.container,
          context: context,
          message: entry.message,
          guildId: entry.guildId,
          dm: entry.dm,
        ),
      ),
      onOpenChannel: (MessageSearchResultEntry entry) =>
          unawaited(_openChannel(ref, context, entry)),
      footer: ChannelSearchPaginationFooter(
        currentPage: currentPage,
        totalPages: state.totalPages,
        isPageCapped: state.isPageCapped,
        enabled: !state.isSearching,
        onPageSelected: (int page) => unawaited(
          ref
              .read(searchResultsProvider(channelId, guildId).notifier)
              .goToPage(page),
        ),
      ),
    );
  }

  Future<void> _retry(WidgetRef ref) async {
    final SearchResultsState state = ref.read(
      searchResultsProvider(channelId, guildId),
    );
    await ref
        .read(searchResultsProvider(channelId, guildId).notifier)
        .search(query: state.query);
  }

  Future<void> _openChannel(
    WidgetRef ref,
    BuildContext context,
    MessageSearchResultEntry entry,
  ) async {
    final bool opened = await openSearchResultChannel(
      container: ref.container,
      context: context,
      channelId: entry.message.channelId,
      guildId: entry.guildId,
      dm: entry.dm,
    );
    if (opened) {
      onClose();
    }
  }
}
