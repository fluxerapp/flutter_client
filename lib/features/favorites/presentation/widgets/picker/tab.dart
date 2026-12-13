import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/utils/composer/expression_grid_navigation.dart';
import 'package:fluxer_app/features/favorites/domain/collection.dart';
import 'package:fluxer_app/features/favorites/domain/editor_focus.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/picker_view.dart';
import 'package:fluxer_app/features/favorites/domain/selection.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/display/stale_notice.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/editor/sheet.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/editor/tags_popover.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/item_menu/menu.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/empty_state.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/grid.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/header.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/inspector.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/options_menu.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/rail.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/skeleton.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/upload/drop_zone.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/providers/intro_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/services/remote_results.dart';
import 'package:fluxer_app/features/favorites/services/transfer.dart';
import 'package:fluxer_app/features/favorites/utils/collection.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/gestures/expandable_sheet_gestures.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/export.dart' as sdk;

class FavoritesPickerTab extends ConsumerStatefulWidget {
  const FavoritesPickerTab({
    required this.touch,
    this.onSelect,
    this.scrollController,
    this.searchFocusNode,
    this.onSearchActivated,
    this.sheetDragHandlers,
    this.searchHeaderDecorator,
    this.gridKeyboard,
    this.autofocusSearch = false,
    this.searchHorizontalPadding,
    this.searchTopPadding,
    this.searchBottomPadding,
    super.key,
  });

  final bool touch;
  final ValueChanged<FavoriteItemSelection>? onSelect;
  final ScrollController? scrollController;
  final FocusNode? searchFocusNode;
  final VoidCallback? onSearchActivated;
  final ExpandableSheetDragHandlers? sheetDragHandlers;
  final Widget Function(Widget child)? searchHeaderDecorator;
  final ExpressionGridKeyboard? gridKeyboard;
  final bool autofocusSearch;
  final double? searchHorizontalPadding;
  final double? searchTopPadding;
  final double? searchBottomPadding;

  @override
  ConsumerState<FavoritesPickerTab> createState() => _FavoritesPickerTabState();
}

typedef _ItemsKey = ({
  FavoritesCollection collection,
  FavoritesPickerView view,
  String query,
  FavoriteSort sort,
  List<FavoriteItem> remote,
});

class _FavoritesPickerTabState extends ConsumerState<FavoritesPickerTab> {
  static const double _kTagGap = 6;
  static const double _kPopoverInset = 8;

  final TextEditingController _search = TextEditingController();
  final FavoritesGridController _grid = FavoritesGridController();
  final GlobalKey _mainKey = GlobalKey(debugLabel: 'favorites-main');
  late final FavoritesRemoteResults _remote = FavoritesRemoteResults(
    () => ref.read(favoriteItemsRepositoryProvider),
  )..addListener(_onRemoteChanged);

  String _query = '';
  FavoritesPickerView _chosenView = FavoritesPickerView.all;
  late FavoriteSort _sort = _readSort();
  final ValueNotifier<String?> _activeKey = ValueNotifier<String?>(null);
  String? _renamingKey;
  String? _tagEditorKey;
  Rect? _tagEditorRect;
  String? _hintId;
  static const double _kDropInset = 8;

  bool _menuOpen = false;
  bool _pressStartedWhileEditing = false;
  _ItemsKey? _itemsKey;
  List<FavoriteItem> _items = const <FavoriteItem>[];

  @override
  void initState() {
    super.initState();
    _search.addListener(_onQueryChanged);
    widget.gridKeyboard?.attach(_handleGridKey);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      unawaited(ref.read(favoriteItemsProvider.notifier).ensureLoaded());
      _maybeClaimIntro();
    });
  }

  @override
  void didUpdateWidget(FavoritesPickerTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.gridKeyboard != widget.gridKeyboard) {
      oldWidget.gridKeyboard?.detach(_handleGridKey);
      widget.gridKeyboard?.attach(_handleGridKey);
    }
  }

  @override
  void dispose() {
    widget.gridKeyboard?.detach(_handleGridKey);
    _search
      ..removeListener(_onQueryChanged)
      ..dispose();
    _remote
      ..removeListener(_onRemoteChanged)
      ..dispose();
    _activeKey.dispose();
    super.dispose();
  }

  FavoriteSort _readSort() {
    final String? stored = ref
        .read(localSettingsStoreProvider)
        .read(LocalSettingKeys.favoritesPickerSort);
    for (final FavoriteSort sort in FavoriteSort.values) {
      if (sort.name == stored) {
        return sort;
      }
    }
    return FavoriteSort.added;
  }

  void _setSort(FavoriteSort sort) {
    setState(() => _sort = sort);
    ref
        .read(localSettingsStoreProvider)
        .write(LocalSettingKeys.favoritesPickerSort, sort.name);
  }

  void _onQueryChanged() {
    if (_search.text != _query) {
      setState(() => _query = _search.text);
    }
  }

  void _onRemoteChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  KeyEventResult _handleGridKey(KeyEvent event) {
    if (event is! KeyDownEvent ||
        event.logicalKey != LogicalKeyboardKey.arrowDown ||
        _items.isEmpty ||
        _grid.hasFocusedTile) {
      return KeyEventResult.ignored;
    }
    _grid.focusFirst();
    return KeyEventResult.handled;
  }

  KeyEventResult _onRootKey(FocusNode node, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.escape &&
        _hintId != null) {
      _dismissHint();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _maybeClaimIntro() {
    if (!mounted) {
      return;
    }
    final FavoritesIntroState intro = ref.read(favoritesIntroProvider);
    final FavoritesCollection collection = ref.read(favoriteItemsProvider);
    if (intro.pendingItemId == null || !collection.isLoaded) {
      return;
    }
    final String? claimed = ref
        .read(favoritesIntroProvider.notifier)
        .claimForPicker();
    if (claimed == null) {
      return;
    }
    _search.clear();
    _setSort(FavoriteSort.added);
    _activeKey.value = collection.get(claimed)?.renderKey ?? claimed;
    setState(() {
      _query = '';
      _chosenView = FavoritesPickerView.all;
      _hintId = claimed;
    });
  }

  void _dismissHint() {
    if (_hintId == null) {
      return;
    }
    setState(() => _hintId = null);
    ref.read(favoritesIntroProvider.notifier).dismiss();
  }

  List<FavoritesPickerView> _views(FavoritesCollection collection) =>
      <FavoritesPickerView>[
        FavoritesPickerView.all,
        if (collection.hasUsed) FavoritesPickerView.recentlyUsed,
        for (final sdk.FavoriteKind kind in collection.presentKinds)
          FavoritesPickerView.ofKind(kind),
      ];

  List<FavoriteItem> _resolveItems(
    FavoritesCollection collection,
    FavoritesPickerView view,
  ) {
    final String filterQuery = _query.trim().isEmpty ? '' : _query;
    final _ItemsKey key = (
      collection: collection,
      view: view,
      query: filterQuery,
      sort: _sort,
      remote: _remote.items,
    );
    final _ItemsKey? previous = _itemsKey;
    if (previous != null &&
        identical(previous.collection, key.collection) &&
        previous.view == key.view &&
        previous.query == key.query &&
        previous.sort == key.sort &&
        identical(previous.remote, key.remote)) {
      return _items;
    }
    final Iterable<FavoriteItem> pool = view.recent
        ? collection.items.where((FavoriteItem item) => item.lastUsedAt != null)
        : collection.items;
    final List<FavoriteItem> merged = mergeFavoritesResults(
      filterFavoriteItems(pool, kind: view.kind, query: filterQuery),
      _remote.items,
      removedIds: collection.removedIds,
    );
    _itemsKey = key;
    return _items = filterQuery.isNotEmpty
        ? merged
        : sortFavoriteItems(merged, view.recent ? FavoriteSort.used : _sort);
  }

  void _onPointerDown(PointerDownEvent event) {
    _pressStartedWhileEditing = _renamingKey != null || _tagEditorKey != null;
  }

  void _onPointerUp(PointerEvent event) {
    if (!_pressStartedWhileEditing) {
      return;
    }
    scheduleMicrotask(() => _pressStartedWhileEditing = false);
  }

  void _activate(FavoriteItem item, {required bool shift}) {
    if (_pressStartedWhileEditing) {
      _pressStartedWhileEditing = false;
      return;
    }
    if (_hintId != null) {
      _dismissHint();
    }
    if (item.isUnavailable) {
      final FavoritesCopiesState copies = ref.read(favoritesCopiesProvider);
      if (copies.canRestore(item)) {
        unawaited(
          ref
              .read(favoritesCopiesProvider.notifier)
              .restore(FluxerLocalizations.of(context), item),
        );
      }
      return;
    }
    _send(item, autoSend: !shift);
  }

  void _send(FavoriteItem item, {required bool autoSend}) {
    widget.onSelect?.call(
      FavoriteItemSelection(item: item, autoSend: autoSend),
    );
  }

  void _startRename(FavoriteItem item) {
    if (widget.touch) {
      unawaited(
        showFavoriteEditor(context, item, focus: FavoriteEditorFocus.name),
      );
      return;
    }
    setState(() {
      _tagEditorKey = null;
      _renamingKey = item.renderKey;
    });
  }

  void _finishRename(FavoriteItem item, String? name) {
    setState(() => _renamingKey = null);
    final String? trimmed = name?.trim();
    if (trimmed != null && trimmed.isNotEmpty && trimmed != item.name) {
      unawaited(
        ref
            .read(favoriteItemsProvider.notifier)
            .edit(
              FluxerLocalizations.of(context),
              item,
              FavoriteEdit(name: trimmed),
            ),
      );
    }
    _grid.focus(item.renderKey);
  }

  void _startTags(FavoriteItem item) {
    if (widget.touch) {
      unawaited(
        showFavoriteEditor(context, item, focus: FavoriteEditorFocus.tags),
      );
      return;
    }
    final RenderObject? main = _mainKey.currentContext?.findRenderObject();
    setState(() {
      _renamingKey = null;
      _tagEditorKey = item.renderKey;
      _tagEditorRect = main is RenderBox
          ? _grid.tileRect(item.renderKey, main)
          : null;
    });
  }

  void _closeTags() {
    final String? key = _tagEditorKey;
    setState(() {
      _tagEditorKey = null;
      _tagEditorRect = null;
    });
    if (key != null) {
      _grid.focus(key);
    }
  }

  void _remove(FavoriteItem item) {
    final int index = _items.indexWhere(
      (FavoriteItem entry) => entry.renderKey == item.renderKey,
    );
    final FavoriteItem? next = index + 1 < _items.length
        ? _items[index + 1]
        : index > 0
        ? _items[index - 1]
        : null;
    unawaited(
      ref
          .read(favoriteItemsProvider.notifier)
          .unfavorite(FluxerLocalizations.of(context), item),
    );
    if (next != null) {
      _grid.focus(next.renderKey);
    }
  }

  Future<void> _openTileMenu(FavoriteItem item, Offset? position) {
    Rect? anchor;
    if (position == null) {
      final RenderObject? overlay = Overlay.maybeOf(
        context,
        rootOverlay: true,
      )?.context.findRenderObject();
      if (overlay is RenderBox) {
        anchor = _grid.tileRect(item.renderKey, overlay);
      }
    }
    return showFavoriteItemMenu(
      context,
      ref,
      item,
      position: position,
      anchorRect: anchor,
      actions: FavoriteItemActions(
        onSend: () => _send(item, autoSend: true),
        onRename: () => _startRename(item),
        onEditTags: () => _startTags(item),
      ),
    );
  }

  Future<void> _openOptions(
    Rect anchor,
    FavoritesPickerView view,
    List<FavoritesPickerView> views,
  ) async {
    setState(() => _menuOpen = true);
    await showFavoritesOptionsMenu(
      context,
      ref,
      anchorRect: anchor,
      sort: _sort,
      onSort: _setSort,
      view: view,
      views: views,
      onView: (FavoritesPickerView next) => setState(() => _chosenView = next),
      touch: widget.touch,
    );
    if (mounted) {
      setState(() => _menuOpen = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref
      ..listen<String?>(
        favoritesIntroProvider.select(
          (FavoritesIntroState state) => state.pendingItemId,
        ),
        (String? previous, String? next) => _maybeClaimIntro(),
      )
      ..listen<bool>(
        favoriteItemsProvider.select((FavoritesCollection c) => c.isLoaded),
        (bool? previous, bool next) => _maybeClaimIntro(),
      );
    final FavoritesCollection collection = ref.watch(favoriteItemsProvider);
    final List<FavoritesPickerView> views = _views(collection);
    final FavoritesPickerView view = views.contains(_chosenView)
        ? _chosenView
        : FavoritesPickerView.all;
    final String? hintId = _hintId != null && collection.get(_hintId!) != null
        ? _hintId
        : null;
    final bool enabledRemote = !collection.isComplete;
    final String? oldest = collection.oldestHeldId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _remote.update(
          enabled: enabledRemote,
          query: _query,
          kind: view.kind,
          oldestHeldId: oldest,
        );
      }
    });
    final List<FavoriteItem> items = _resolveItems(collection, view);
    final bool failed =
        collection.loadFailed &&
        collection.status != FavoritesLoadStatus.loaded;
    final bool loading =
        !failed &&
        (collection.status != FavoritesLoadStatus.loaded ||
            collection.state?.ready == false);
    final bool totalEmpty =
        !loading &&
        collection.items.isEmpty &&
        _remote.items.isEmpty &&
        _query.isEmpty;
    final bool searching = _query.trim().isNotEmpty;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Widget body = _buildBody(
      context,
      l10n,
      items: items,
      view: view,
      hintId: hintId,
      failed: failed,
      loading: loading,
      totalEmpty: totalEmpty,
    );
    final FavoriteItem? tagItem = _tagEditorKey == null
        ? null
        : items
              .where((FavoriteItem item) => item.renderKey == _tagEditorKey)
              .firstOrNull;
    final Widget main = Stack(
      key: _mainKey,
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (!failed)
              FavoritesStaleNotice(
                padding: EdgeInsets.fromLTRB(
                  context.layout.s3,
                  context.layout.s3,
                  context.layout.s3,
                  0,
                ),
              ),
            if (!loading && !failed && !totalEmpty && items.isNotEmpty)
              if (searching) _sectionHead(context, l10n, items.length),
            Expanded(child: body),
            if (!widget.touch && !loading && !failed && items.isNotEmpty)
              ValueListenableBuilder<String?>(
                valueListenable: _activeKey,
                builder: (BuildContext context, String? key, Widget? _) =>
                    FavoritesInspector(
                      item:
                          items
                              .where(
                                (FavoriteItem item) => item.renderKey == key,
                              )
                              .firstOrNull ??
                          items.firstOrNull,
                    ),
              ),
          ],
        ),
        if (tagItem != null) _tagsPopover(tagItem),
      ],
    );
    final Widget header = _buildHeader(context, view, views);
    final bool showRail = !widget.touch;
    final Widget content = FavoritesFileDropZone(
      inset: const EdgeInsets.all(_kDropInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          header,
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (showRail)
                  FavoritesPickerRail(
                    views: views,
                    selected: view,
                    onSelected: (FavoritesPickerView next) =>
                        setState(() => _chosenView = next),
                  ),
                Expanded(child: main),
              ],
            ),
          ),
        ],
      ),
    );
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: _onPointerDown,
      onPointerUp: _onPointerUp,
      onPointerCancel: _onPointerUp,
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: _onRootKey,
        child: widget.touch
            ? content
            : ColoredBox(
                color: context.colors.backgroundTertiary,
                child: content,
              ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    FavoritesPickerView view,
    List<FavoritesPickerView> views,
  ) {
    final layout = context.layout;
    final Widget row = FavoritesPickerHeader(
      controller: _search,
      focusNode: widget.searchFocusNode,
      onSearchActivated: widget.onSearchActivated,
      autofocus: widget.autofocusSearch,
      menuOpen: _menuOpen,
      onOpenMenu: (Rect anchor) => unawaited(_openOptions(anchor, view, views)),
    );
    if (!widget.touch) {
      final Widget padded = Padding(
        padding: EdgeInsets.all(layout.s3),
        child: row,
      );
      final Widget Function(Widget child)? decorator =
          widget.searchHeaderDecorator;
      return decorator == null ? padded : decorator(padded);
    }
    final double horizontal = widget.searchHorizontalPadding ?? layout.s3;
    final Widget padded = Padding(
      padding: EdgeInsets.fromLTRB(
        horizontal,
        widget.searchTopPadding ?? layout.s3,
        horizontal,
        widget.searchBottomPadding ?? layout.s2,
      ),
      child: row,
    );
    final ExpandableSheetDragHandlers? handlers = widget.sheetDragHandlers;
    return handlers == null ? padded : handlers.wrapChrome(padded);
  }

  Widget _sectionHead(BuildContext context, FluxerLocalizations l10n, int n) =>
      Padding(
        padding: EdgeInsets.fromLTRB(
          context.layout.s3,
          context.layout.s3,
          context.layout.s3,
          0,
        ),
        child: Semantics(
          liveRegion: true,
          child: Text(
            l10n.favoriteItemsResultsFor(n, _query.trim()),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.smallText.copyWith(
              color: context.colors.textPrimaryMuted,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              height: 16 / 12,
              letterSpacing: 0,
            ),
          ),
        ),
      );

  Widget _buildBody(
    BuildContext context,
    FluxerLocalizations l10n, {
    required List<FavoriteItem> items,
    required FavoritesPickerView view,
    required String? hintId,
    required bool failed,
    required bool loading,
    required bool totalEmpty,
  }) {
    if (failed) {
      return FavoritesEmptyState(
        icon: PhosphorIconsFill.warningCircle,
        title: l10n.favoriteItemsLoadFailed,
        text: l10n.favoriteItemsCheckConnection,
        action: FluxerButton.secondary(
          label: l10n.favoriteItemsTryAgain,
          size: FluxerButtonSize.compact,
          fitContent: true,
          onPressedAsync: () =>
              ref.read(favoriteItemsProvider.notifier).retryLoad(),
        ),
      );
    }
    if (loading) {
      return FavoritesGridSkeleton(touch: widget.touch);
    }
    if (totalEmpty) {
      return FavoritesEmptyState(
        icon: PhosphorIconsFill.star,
        title: l10n.favoriteItemsEmptyTitle,
        text: widget.touch
            ? l10n.favoriteItemsEmptyHintTouch
            : l10n.favoriteItemsEmptyHintDesktop,
        action: FluxerButton.secondary(
          label: l10n.favoriteItemsImport,
          size: FluxerButtonSize.compact,
          fitContent: true,
          onPressed: () => unawaited(pickAndImportFavorites(context)),
        ),
      );
    }
    if (items.isEmpty && _remote.pending) {
      return FavoritesGridSkeleton(touch: widget.touch);
    }
    if (items.isEmpty) {
      return FavoritesEmptyState(
        icon: PhosphorIconsFill.magnifyingGlass,
        title: l10n.favoriteItemsNoResults,
        text: view.isAll
            ? l10n.favoriteItemsTryAnotherWord
            : l10n.favoriteItemsTryAnotherSearch,
      );
    }
    return FavoritesGrid(
      items: items,
      viewKey: view,
      resetKey: (view, _query, _sort),
      touch: widget.touch,
      controller: _grid,
      scrollController: widget.scrollController,
      renamingKey: _renamingKey,
      hintId: hintId,
      canLoadMore: !_remote.exhausted,
      partialCount: _remote.partial ? _remote.scanned : null,
      onActivate: _activate,
      onHover: (FavoriteItem? item) {
        if (!widget.touch) {
          _activeKey.value = item?.renderKey;
        }
      },
      onMenu: _openTileMenu,
      onRename: _startRename,
      onRenameDone: _finishRename,
      onRemove: _remove,
      onLoadMore: _remote.loadMore,
      onDismissHint: _dismissHint,
    );
  }

  Widget _tagsPopover(FavoriteItem item) => LayoutBuilder(
    builder: (BuildContext context, BoxConstraints constraints) {
      final double width = math.min(
        FavoriteTagsEditor.maxWidth,
        constraints.maxWidth - _kPopoverInset * 2,
      );
      final Rect? tile = _tagEditorRect;
      final double maxTop = math.max(
        _kPopoverInset,
        constraints.maxHeight - FavoriteTagsEditor.height - _kPopoverInset,
      );
      final double top = tile == null
          ? _kPopoverInset
          : (tile.bottom + _kTagGap).clamp(_kPopoverInset, maxTop);
      final double left = tile == null
          ? _kPopoverInset
          : tile.left.clamp(
              _kPopoverInset,
              math.max(
                _kPopoverInset,
                constraints.maxWidth - width - _kPopoverInset,
              ),
            );
      return Stack(
        children: <Widget>[
          Positioned(
            top: top,
            left: left,
            width: width,
            child: FavoriteTagsEditor(
              key: ValueKey<String>(item.renderKey),
              item: item,
              onClose: _closeTags,
            ),
          ),
        ],
      );
    },
  );
}
