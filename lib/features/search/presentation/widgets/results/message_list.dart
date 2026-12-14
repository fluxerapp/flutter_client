import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/providers/messages/channel_message_stream_provider.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_group.dart';
import 'package:fluxer_app/features/search/domain/result_row.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/blocked_group.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/group_header.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/message_card.dart';
import 'package:fluxer_app/features/search/utils/result_grouping.dart';
import 'package:fluxer_app/features/ui/roving_focus/fluxer_roving_focus_list.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/markdown/search_highlight_scope.dart';

class ChannelSearchResultList extends ConsumerStatefulWidget {
  const ChannelSearchResultList({
    required this.results,
    required this.showGuildMeta,
    required this.highlightTerms,
    required this.onJump,
    required this.onOpenChannel,
    this.footer,
    this.initialScrollOffset = 0,
    this.onScrollOffsetChanged,
    super.key,
  });

  static const EdgeInsets _kPadding = EdgeInsets.fromLTRB(8, 8, 8, 12);

  final List<MessageSearchResultEntry> results;
  final bool showGuildMeta;
  final List<String> highlightTerms;
  final ValueChanged<MessageSearchResultEntry> onJump;
  final ValueChanged<MessageSearchResultEntry> onOpenChannel;
  final Widget? footer;
  final double initialScrollOffset;
  final ValueChanged<double>? onScrollOffsetChanged;

  @override
  ConsumerState<ChannelSearchResultList> createState() =>
      _ChannelSearchResultListState();
}

class _ChannelSearchResultListState
    extends ConsumerState<ChannelSearchResultList> {
  Set<String> _revealed = <String>{};
  late final ScrollController _scrollController = ScrollController(
    initialScrollOffset: widget.initialScrollOffset,
  )..addListener(_onScroll);

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      widget.onScrollOffsetChanged?.call(_scrollController.offset);
    }
  }

  @override
  void didUpdateWidget(ChannelSearchResultList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.results, widget.results)) {
      _revealed = <String>{};
    }
  }

  void _toggle(String key) {
    setState(() {
      _revealed = <String>{..._revealed};
      if (!_revealed.remove(key)) {
        _revealed.add(key);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ChannelCollapseContext collapse = ref.watch(
      channelCollapseContextProvider,
    );
    final List<SearchResultGroup> groups = buildSearchResultGroups(
      widget.results,
    );
    return SearchHighlightScope(
      terms: widget.highlightTerms,
      child: FluxerRovingFocusList(
        child: ListView(
          controller: _scrollController,
          padding: ChannelSearchResultList._kPadding,
          children: <Widget>[
            for (int index = 0; index < groups.length; index++) ...<Widget>[
              ChannelSearchResultGroupHeader(
                key: ValueKey<String>('search-group-${groups[index].key}'),
                channelId: groups[index].channelId,
                showGuildMeta: widget.showGuildMeta,
                isFirst: index == 0,
                fallbackDm: groups[index].entries.first.dm,
                onTap: () => widget.onOpenChannel(groups[index].entries.first),
              ),
              for (final SearchResultRow row in buildSearchResultRows(
                groups[index].entries,
                collapse,
              ))
                _row(row),
            ],
            ?widget.footer,
          ],
        ),
      ),
    );
  }

  Widget _row(SearchResultRow row) {
    switch (row) {
      case SearchResultMessageRow(:final MessageSearchResultEntry entry):
        return _card(entry);
      case SearchResultCollapsedRow(
        :final String key,
        :final ChannelStreamType type,
        :final List<MessageSearchResultEntry> entries,
      ):
        return ChannelSearchBlockedGroup(
          key: ValueKey<String>('search-collapsed-$key'),
          groupKey: key,
          type: type,
          entries: entries,
          isRevealed: _revealed.contains(key),
          onToggle: () => _toggle(key),
          entryBuilder: _card,
        );
    }
  }

  Widget _card(MessageSearchResultEntry entry) {
    return ChannelSearchResultMessageCard(
      key: ValueKey<String>('search-result-${entry.message.id}'),
      message: entry.message,
      guildId: entry.guildId,
      onJump: () => widget.onJump(entry),
    );
  }
}
