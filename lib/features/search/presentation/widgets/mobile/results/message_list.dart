import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/providers/messages/channel_message_stream_provider.dart';
import 'package:fluxer_app/features/search/domain/failure.dart';
import 'package:fluxer_app/features/search/domain/list_row.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_group.dart';
import 'package:fluxer_app/features/search/domain/result_row.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/results/collapsed_group.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/results/list_footer.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/results/message_tile.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/group_header.dart';
import 'package:fluxer_app/features/search/providers/results_provider.dart';
import 'package:fluxer_app/features/search/utils/list_rows.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/markdown/search_highlight_scope.dart';

class ChannelSearchResultList extends ConsumerStatefulWidget {
  const ChannelSearchResultList({
    required this.state,
    required this.channelId,
    required this.scrollController,
    required this.provider,
    required this.onOpenResult,
    super.key,
  });

  final SearchResultsState state;
  final String channelId;
  final ScrollController scrollController;
  final SearchResultsProvider provider;
  final ValueChanged<MessageSearchResultEntry> onOpenResult;

  @override
  ConsumerState<ChannelSearchResultList> createState() =>
      _ChannelSearchResultListState();
}

class _ChannelSearchResultListState
    extends ConsumerState<ChannelSearchResultList> {
  Set<String> _revealedGroups = <String>{};
  List<MessageSearchResultEntry>? _revealedFor;

  void _toggleCollapsed(String key) {
    setState(() {
      _revealedGroups = <String>{..._revealedGroups};
      if (!_revealedGroups.remove(key)) {
        _revealedGroups.add(key);
      }
    });
  }

  Widget _tile(
    MessageSearchResultEntry entry, {
    required bool labelled,
    bool revealBlockedAuthor = false,
  }) => ChannelSearchResultTile(
    key: ValueKey<String>('search-result-${entry.message.id}'),
    entry: entry,
    searchChannelId: widget.channelId,
    labelled: labelled,
    revealBlockedAuthor: revealBlockedAuthor,
    onOpen: () => widget.onOpenResult(entry),
    onDeleted: () =>
        ref.read(widget.provider.notifier).removeResult(entry.message.id),
  );

  @override
  Widget build(BuildContext context) {
    final SearchResultsState state = widget.state;
    if (!identical(_revealedFor, state.results)) {
      _revealedFor = state.results;
      _revealedGroups = <String>{};
    }
    final List<SearchListRow> rows = buildSearchListRows(
      state.results,
      ref.watch(channelCollapseContextProvider),
    );
    final bool showLoadMoreError =
        state.failure?.kind == SearchFailureKind.loadMore;
    final bool showPageLimit = state.reachedPageCap;
    final int footerCount = ChannelSearchListFooter.count(
      state,
      showLoadMoreError: showLoadMoreError,
      showPageLimit: showPageLimit,
    );
    final layout = context.layout;
    return SearchHighlightScope(
      terms: state.query.highlightTerms,
      child: ListView.builder(
        controller: widget.scrollController,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.only(top: layout.s2, bottom: layout.s4),
        itemCount: rows.length + footerCount,
        itemBuilder: (BuildContext context, int index) {
          if (index >= rows.length) {
            return ChannelSearchListFooter(
              state: state,
              index: index - rows.length,
              showLoadMoreError: showLoadMoreError,
              showPageLimit: showPageLimit,
              onRetryLoadMore: () =>
                  unawaited(ref.read(widget.provider.notifier).loadMore()),
            );
          }
          final SearchListRow row = rows[index];
          final Widget child = switch (row) {
            SearchListHeader(:final SearchResultGroup group) =>
              ChannelSearchResultGroupHeader(
                channelId: group.channelId,
                showGuildMeta: false,
                isFirst: index == 0,
                fallbackDm: group.entries.first.dm,
                onTap: () => widget.onOpenResult(group.entries.first),
              ),
            SearchListEntry(:final MessageSearchResultEntry entry) => _tile(
              entry,
              labelled: rows.first is! SearchListHeader,
            ),
            SearchListCollapsed(:final SearchResultCollapsedRow collapsed) =>
              ChannelSearchCollapsedGroup(
                key: ValueKey<String>('search-collapsed-${collapsed.key}'),
                collapsed: collapsed,
                isRevealed: _revealedGroups.contains(collapsed.key),
                onToggle: () => _toggleCollapsed(collapsed.key),
                tileBuilder: (MessageSearchResultEntry entry) =>
                    _tile(entry, labelled: false, revealBlockedAuthor: true),
              ),
          };
          final bool divided =
              index > 0 && rows[index - 1] is! SearchListHeader;
          if (!divided || row is SearchListHeader) {
            return child;
          }
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Divider(
                height: 1,
                thickness: 1,
                indent: layout.s4,
                endIndent: layout.s4,
                color: context.colors.backgroundModifierAccent,
              ),
              child,
            ],
          );
        },
      ),
    );
  }
}
