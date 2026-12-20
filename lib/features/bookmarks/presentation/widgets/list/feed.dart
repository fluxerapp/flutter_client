import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/domain/list_state.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/card/menu.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/card/message_card.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/end_footer.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/loading_cards.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/origin_header.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/state_message.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/toolbar.dart';
import 'package:fluxer_app/features/bookmarks/providers/bookmark_items_provider.dart';
import 'package:fluxer_app/features/bookmarks/utils/item_actions.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/new_tab_click_area.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class BookmarksList extends ConsumerStatefulWidget {
  const BookmarksList({
    required this.mobile,
    required this.onJump,
    this.page = false,
    this.scrollController,
    super.key,
  });

  final bool mobile;
  final bool page;
  final ValueChanged<BookmarkItem> onJump;
  final ScrollController? scrollController;

  @override
  ConsumerState<BookmarksList> createState() => _BookmarksListState();
}

sealed class _ListEntry {
  const _ListEntry(this.item, this.key);

  final BookmarkItem item;
  final String key;
}

class _OriginEntry extends _ListEntry {
  _OriginEntry(BookmarkItem item) : super(item, 'origin-${item.id}');
}

class _CardEntry extends _ListEntry {
  _CardEntry(BookmarkItem item, {required this.lastInGroup})
    : super(item, 'card-${item.id}');

  final bool lastInGroup;
}

List<_ListEntry> _entriesByChannel(List<BookmarkItem> items) {
  final List<_ListEntry> entries = <_ListEntry>[];
  for (int index = 0; index < items.length; index++) {
    final BookmarkItem item = items[index];
    if (index == 0 ||
        items[index - 1].source.channelId != item.source.channelId) {
      entries.add(_OriginEntry(item));
    }
    final bool lastInGroup =
        index == items.length - 1 ||
        items[index + 1].source.channelId != item.source.channelId;
    entries.add(_CardEntry(item, lastInGroup: lastInGroup));
  }
  return entries;
}

class _BookmarksListState extends ConsumerState<BookmarksList> {
  static const double _kLoadMoreThreshold = 0.8;
  static const double _kPageMaxWidth = 768;
  static const double _kDesktopPadding = 12;
  static const double _kMobilePadding = 16;
  static const double _kGroupGap = 16;
  static const double _kLoadingMoreHeight = 80;
  static const double _kPartialFontSize = 12;
  static const double _kPartialLineHeight = 16;
  static const EdgeInsets _kPartialPadding = EdgeInsets.fromLTRB(12, 4, 12, 12);

  late final ProviderContainer _container;
  late final BookmarkItemsNotifier _notifier;
  late final TextEditingController _searchController = TextEditingController(
    text: ref.read(bookmarkItemsProvider).query,
  );
  ScrollController? _ownedScrollController;
  String? _editingId;
  bool _scrolled = false;
  List<BookmarkItem>? _autoLoadedFor;

  List<BookmarkItem>? _visibleItems;
  List<BookmarkItem>? _visibleResults;
  bool? _visibleFiltered;
  bool? _visibleSearching;
  List<BookmarkItem> _visible = const <BookmarkItem>[];
  List<_ListEntry> _entries = const <_ListEntry>[];
  Map<String, int> _entryIndex = const <String, int>{};

  ScrollController get _scrollController =>
      widget.scrollController ??
      (_ownedScrollController ??= ScrollController());

  BookmarkCardVariant get _variant => widget.mobile
      ? BookmarkCardVariant.mobile
      : widget.page
      ? BookmarkCardVariant.page
      : BookmarkCardVariant.popout;

  @override
  void initState() {
    super.initState();
    _container = ref.container;
    _notifier = ref.read(bookmarkItemsProvider.notifier);
    ref.listenManual<String>(
      bookmarkItemsProvider.select((BookmarksState state) => state.query),
      (String? previous, String next) {
        if (_searchController.text != next) {
          _searchController.text = next;
        }
      },
    );
    ref.listenManual<List<BookmarkItem>>(
      bookmarkItemsProvider.select((BookmarksState state) => state.items),
      (List<BookmarkItem>? previous, List<BookmarkItem> next) => WidgetsBinding
          .instance
          .addPostFrameCallback((_) => _autoLoadFromController()),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(_notifier.ensureLoaded());
      }
    });
  }

  @override
  void dispose() {
    final BookmarkItemsNotifier notifier = _notifier;
    scheduleMicrotask(notifier.closeView);
    _searchController.dispose();
    _ownedScrollController?.dispose();
    super.dispose();
  }

  void _syncVisible(BookmarksState state) {
    if (identical(state.items, _visibleItems) &&
        identical(state.results, _visibleResults) &&
        state.onlyWithFiles == _visibleFiltered &&
        state.searchActive == _visibleSearching) {
      return;
    }
    _visibleItems = state.items;
    _visibleResults = state.results;
    _visibleFiltered = state.onlyWithFiles;
    _visibleSearching = state.searchActive;
    _visible = state.visible;
    _entries = _entriesByChannel(_visible);
    _entryIndex = <String, int>{
      for (int index = 0; index < _entries.length; index++)
        _entries[index].key: index,
    };
  }

  bool _nearEnd(ScrollMetrics metrics) {
    final double total = metrics.maxScrollExtent + metrics.viewportDimension;
    return total > 0 &&
        (metrics.pixels + metrics.viewportDimension) / total >
            _kLoadMoreThreshold;
  }

  bool _canLoadMore() {
    final BookmarksState state = ref.read(bookmarkItemsProvider);
    return state.hasMore && !state.loadingMore && _visible.isNotEmpty;
  }

  void _autoLoadMore(ScrollMetrics metrics) {
    final List<BookmarkItem> items = ref.read(bookmarkItemsProvider).items;
    if (identical(items, _autoLoadedFor) ||
        !_canLoadMore() ||
        !_nearEnd(metrics)) {
      return;
    }
    _autoLoadedFor = items;
    unawaited(_notifier.loadMore());
  }

  void _autoLoadFromController() {
    if (!mounted) {
      return;
    }
    final ScrollController controller = _scrollController;
    if (controller.positions.length != 1) {
      return;
    }
    final ScrollPosition position = controller.position;
    if (position.hasContentDimensions && position.hasViewportDimension) {
      _autoLoadMore(position);
    }
  }

  bool _onScroll(ScrollNotification notification) {
    if (notification.depth != 0) {
      return false;
    }
    final ScrollMetrics metrics = notification.metrics;
    final bool scrolled = metrics.pixels > 0;
    if (scrolled != _scrolled) {
      setState(() => _scrolled = scrolled);
    }
    if (_canLoadMore() && _nearEnd(metrics)) {
      unawaited(_notifier.loadMore());
    }
    return false;
  }

  bool _onMetricsChanged(ScrollMetricsNotification notification) {
    if (notification.depth == 0) {
      _autoLoadMore(notification.metrics);
    }
    return false;
  }

  void _handleAction(BookmarkItem item, BookmarkAction action) {
    switch (action) {
      case BookmarkAction.jump:
        widget.onJump(item);
      case BookmarkAction.label:
        setState(() => _editingId = item.id);
      case BookmarkAction.copy:
        unawaited(copyBookmarkText(context, item));
      case BookmarkAction.report:
        unawaited(reportBookmark(context, item));
      case BookmarkAction.remove:
        unawaited(
          removeBookmarkItem(_container, FluxerLocalizations.of(context), item),
        );
    }
  }

  Future<void> _openMenu(
    BookmarkItem item, {
    Offset? position,
    Rect? anchorRect,
  }) => showBookmarkMenu(
    context,
    item: item,
    position: position ?? anchorRect?.bottomRight ?? Offset.zero,
    anchorRect: anchorRect,
    onAction: (BookmarkAction action) => _handleAction(item, action),
  );

  void _labelDone(BookmarkItem item, String? label) {
    if (_editingId == item.id) {
      setState(() => _editingId = null);
    }
    if (label != null) {
      unawaited(
        renameBookmarkItem(
          _container,
          FluxerLocalizations.of(context),
          item,
          label,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final BookmarksState state = ref.watch(bookmarkItemsProvider);
    _syncVisible(state);
    final List<BookmarkItem> items = _visible;
    final bool pending =
        state.status == BookmarksListStatus.loading ||
        state.status == BookmarksListStatus.idle ||
        (state.searchActive && state.searching && items.isEmpty);
    final bool filtered = state.searchActive || state.onlyWithFiles;
    final bool showToolbar =
        state.status != BookmarksListStatus.failed &&
        !(state.status == BookmarksListStatus.loaded &&
            items.isEmpty &&
            !filtered &&
            state.query.isEmpty);
    final double? maxWidth = widget.page ? _kPageMaxWidth : null;
    final Widget content;
    if (pending) {
      content = BookmarksLoadingCards(
        mobile: widget.mobile,
        maxWidth: maxWidth,
      );
    } else if (state.status == BookmarksListStatus.failed) {
      content = BookmarksStateMessage(
        icon: PhosphorIconsFill.warningCircle,
        title: l10n.bookmarksLoadFailed,
        description: l10n.favoriteItemsCheckConnection,
        liveRegion: true,
        scrollController: widget.scrollController,
        action: FluxerButton.secondary(
          size: FluxerButtonSize.compact,
          fitContent: true,
          label: l10n.favoriteItemsTryAgain,
          onPressed: () => unawaited(_notifier.load()),
        ),
      );
    } else if (items.isEmpty) {
      content = filtered
          ? BookmarksStateMessage(
              icon: PhosphorIconsFill.magnifyingGlass,
              title: l10n.favoriteItemsNoResults,
              description: l10n.favoriteItemsTryAnotherWord,
              liveRegion: true,
              scrollController: widget.scrollController,
            )
          : BookmarksStateMessage(
              icon: PhosphorIconsFill.bookmarkSimple,
              title: l10n.bookmarksEmptyTitle,
              description: l10n.savedMessagesEmptyBody,
              scrollController: widget.scrollController,
            );
    } else {
      content = NotificationListener<ScrollMetricsNotification>(
        onNotification: _onMetricsChanged,
        child: NotificationListener<ScrollNotification>(
          onNotification: _onScroll,
          child: _buildScroller(context, l10n, state, maxWidth),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (showToolbar)
          BookmarksToolbar(
            controller: _searchController,
            mobile: widget.mobile,
            page: widget.page,
            scrolled: _scrolled && !pending && items.isNotEmpty,
            onlyWithFiles: state.onlyWithFiles,
            maxWidth: maxWidth,
            onQueryChanged: _notifier.setQuery,
            onToggleFiles: () =>
                _notifier.setOnlyWithFiles(!state.onlyWithFiles),
          ),
        Expanded(child: content),
      ],
    );
  }

  Widget _buildScroller(
    BuildContext context,
    FluxerLocalizations l10n,
    BookmarksState state,
    double? maxWidth,
  ) {
    final List<_ListEntry> entries = _entries;
    final double side = widget.mobile ? _kMobilePadding : _kDesktopPadding;
    final double bottomInset = FluxerBottomSheet.scrollBottomPaddingOf(context);
    final bool partial = state.searchActive && state.partial;
    final List<Widget> trailing = <Widget>[
      if (state.loadingMore)
        const SizedBox(
          height: _kLoadingMoreHeight,
          child: Center(child: FluxerLoadingSpinner()),
        ),
      if (partial)
        Padding(
          padding: _kPartialPadding,
          child: Text(
            l10n.bookmarksPartialSearch,
            textAlign: TextAlign.center,
            style: context.textStyles.bodySmall.copyWith(
              fontSize: _kPartialFontSize,
              height: _kPartialLineHeight / _kPartialFontSize,
              color: context.colors.textPrimaryMuted,
            ),
          ),
        ),
      if (!state.hasMore && !state.loadingMore && !partial)
        const BookmarksEndFooter(),
    ];
    return CustomScrollView(
      controller: _scrollController,
      slivers: <Widget>[
        SliverLayoutBuilder(
          builder: (BuildContext context, SliverConstraints constraints) {
            final double extra = maxWidth == null
                ? 0
                : math.max(
                    0,
                    (constraints.crossAxisExtent - side * 2 - maxWidth) / 2,
                  );
            return SliverPadding(
              padding: EdgeInsets.fromLTRB(
                side + extra,
                0,
                side + extra,
                side + bottomInset,
              ),
              sliver: SliverList.builder(
                itemCount: entries.length + trailing.length,
                findChildIndexCallback: (Key key) =>
                    key is ValueKey<String> ? _entryIndex[key.value] : null,
                itemBuilder: (BuildContext context, int index) {
                  if (index >= entries.length) {
                    return trailing[index - entries.length];
                  }
                  return _buildEntry(entries[index]);
                },
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildEntry(_ListEntry entry) {
    final BookmarkItem item = entry.item;
    final Key key = ValueKey<String>(entry.key);
    return switch (entry) {
      _OriginEntry() => BookmarkOriginHeader(
        key: key,
        item: item,
        mobile: widget.mobile,
        onJump: item.available ? () => widget.onJump(item) : null,
      ),
      _CardEntry(:final bool lastInGroup) => Padding(
        key: key,
        padding: EdgeInsets.only(bottom: lastInGroup ? _kGroupGap : 0),
        child: NewTabClickArea(
          route: item.available ? bookmarkMessagePath(item) : null,
          child: BookmarkCard(
            item: item,
            variant: _variant,
            editingLabel: _editingId == item.id,
            onAction: _handleAction,
            onOpenMenu: _openMenu,
            onLabelDone: _labelDone,
          ),
        ),
      ),
    };
  }
}
