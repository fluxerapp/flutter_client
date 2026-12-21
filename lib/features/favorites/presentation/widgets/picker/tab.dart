import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/chat/providers/pickers/gif_provider.dart';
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
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/tile.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/upload/drop_zone.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/upload/pick.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/providers/intro_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/services/remote_results.dart';
import 'package:fluxer_app/features/favorites/services/transfer.dart';
import 'package:fluxer_app/features/favorites/utils/collection.dart';
import 'package:fluxer_app/features/favorites/utils/labels.dart';
import 'package:fluxer_app/features/favorites/utils/provider_gifs.dart';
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
  bool showProviderGifs,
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
  String? _keyboardKey;
  FocusNode? _ownSearchFocus;
  String? _renamingKey;
  String? _tagEditorKey;
  Rect? _tagEditorRect;
  String? _hintId;
  static const double _kDropInset = 8;

  bool _menuOpen = false;
  bool _pressStartedWhileEditing = false;
  _ItemsKey? _itemsKey;
  ({FavoritesCollection collection, bool showProviderGifs})? _visibleKey;
  List<FavoriteItem> _visible = const <FavoriteItem>[];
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
    _ownSearchFocus?.dispose();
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

  FocusNode get _searchFocus =>
      widget.searchFocusNode ??
      (_ownSearchFocus ??= FocusNode(debugLabel: 'favorites-search'));

  void _clearSelection() {
    _keyboardKey = null;
    _activeKey.value = null;
  }

  void _setView(FavoritesPickerView view) {
    setState(() {
      _chosenView = view;
      _clearSelection();
    });
  }

  void _setSort(FavoriteSort sort) {
    setState(() {
      _sort = sort;
      _clearSelection();
    });
    ref
        .read(localSettingsStoreProvider)
        .write(LocalSettingKeys.favoritesPickerSort, sort.name);
  }

  void _onQueryChanged() {
    if (_search.text != _query) {
      setState(() {
        _query = _search.text;
        _clearSelection();
      });
    }
  }

  void _onRemoteChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  FavoriteItem? get _keyboardItem {
    final String? key = _keyboardKey ?? _activeKey.value;
    if (key == null) {
      return null;
    }
    for (final FavoriteItem item in _items) {
      if (item.renderKey == key) {
        return item;
      }
    }
    return null;
  }

  KeyEventResult _handleGridKey(KeyEvent event) {
    if (event is KeyUpEvent || _items.isEmpty || !_searchFocus.hasFocus) {
      return KeyEventResult.ignored;
    }
    final LogicalKeyboardKey key = event.logicalKey;
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter) {
      if (event is KeyDownEvent) {
        _activate(
          _keyboardItem ?? _items.first,
          shift: HardwareKeyboard.instance.isShiftPressed,
        );
      }
      return KeyEventResult.handled;
    }
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final FavoriteTileArrow? arrow = switch (key) {
      LogicalKeyboardKey.arrowUp => FavoriteTileArrow.up,
      LogicalKeyboardKey.arrowDown => FavoriteTileArrow.down,
      LogicalKeyboardKey.arrowLeft =>
        rtl ? FavoriteTileArrow.right : FavoriteTileArrow.left,
      LogicalKeyboardKey.arrowRight =>
        rtl ? FavoriteTileArrow.left : FavoriteTileArrow.right,
      _ => null,
    };
    if (arrow == null) {
      return KeyEventResult.ignored;
    }
    final FavoriteItem? current = _keyboardItem;
    final String next = current == null
        ? _items.first.renderKey
        : _grid.neighborOf(current.renderKey, arrow) ?? current.renderKey;
    _selectFromKeyboard(next);
    return KeyEventResult.handled;
  }

  void _selectFromKeyboard(String renderKey) {
    _grid.reveal(renderKey);
    _activeKey.value = renderKey;
    if (renderKey == _keyboardKey) {
      return;
    }
    setState(() => _keyboardKey = renderKey);
    final FavoriteItem? item = _keyboardItem;
    if (item != null) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(context);
      announceForScreenReader(
        context,
        favoriteSendLabel(
          l10n,
          item,
          canRestore: ref.read(favoritesCopiesProvider).canRestore(item),
        ),
      );
    }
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

  List<FavoriteItem> _visibleItems(
    FavoritesCollection collection, {
    required bool showProviderGifs,
  }) {
    final ({FavoritesCollection collection, bool showProviderGifs}) key = (
      collection: collection,
      showProviderGifs: showProviderGifs,
    );
    final ({FavoritesCollection collection, bool showProviderGifs})? previous =
        _visibleKey;
    if (previous != null &&
        identical(previous.collection, collection) &&
        previous.showProviderGifs == showProviderGifs) {
      return _visible;
    }
    _visibleKey = key;
    return _visible = showProviderGifs
        ? collection.items
        : withoutProviderGifs(collection.items).toList(growable: false);
  }

  List<FavoritesPickerView> _views(
    FavoritesCollection collection,
    List<FavoriteItem> visible, {
    required bool showProviderGifs,
  }) {
    final bool hasUsed = showProviderGifs
        ? collection.hasUsed
        : visible.any((FavoriteItem item) => item.lastUsedAt != null);
    final bool hasGifs =
        showProviderGifs ||
        visible.any((FavoriteItem item) => item.kind == sdk.FavoriteKind.gif);
    return <FavoritesPickerView>[
      FavoritesPickerView.all,
      if (hasUsed) FavoritesPickerView.recentlyUsed,
      for (final sdk.FavoriteKind kind in collection.presentKinds)
        if (kind != sdk.FavoriteKind.gif || hasGifs)
          FavoritesPickerView.ofKind(kind),
    ];
  }

  List<FavoriteItem> _resolveItems(
    FavoritesCollection collection,
    List<FavoriteItem> visible,
    FavoritesPickerView view, {
    required bool showProviderGifs,
  }) {
    final String filterQuery = _query.trim().isEmpty ? '' : _query;
    final _ItemsKey key = (
      collection: collection,
      showProviderGifs: showProviderGifs,
      view: view,
      query: filterQuery,
      sort: _sort,
      remote: _remote.items,
    );
    final _ItemsKey? previous = _itemsKey;
    if (previous != null &&
        identical(previous.collection, key.collection) &&
        previous.showProviderGifs == key.showProviderGifs &&
        previous.view == key.view &&
        previous.query == key.query &&
        previous.sort == key.sort &&
        identical(previous.remote, key.remote)) {
      return _items;
    }
    final Iterable<FavoriteItem> pool = view.recent
        ? visible.where((FavoriteItem item) => item.lastUsedAt != null)
        : visible;
    final List<FavoriteItem> merged = mergeFavoritesResults(
      filterFavoriteItems(pool, kind: view.kind, query: filterQuery),
      showProviderGifs
          ? _remote.items
          : withoutProviderGifs(_remote.items).toList(growable: false),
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
      if (copies.canUploadAgain(item)) {
        unawaited(pickFavoriteRestore(context, item));
      } else if (copies.canRestore(item)) {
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
      onView: _setView,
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
    final bool showProviderGifs = ref.watch(
      deviceFlagProvider(LocalSettingKeys.favoritesPickerShowProviderGifs),
    );
    final List<FavoriteItem> visible = _visibleItems(
      collection,
      showProviderGifs: showProviderGifs,
    );
    final List<FavoritesPickerView> views = _views(
      collection,
      visible,
      showProviderGifs: showProviderGifs,
    );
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
    final List<FavoriteItem> items = _resolveItems(
      collection,
      visible,
      view,
      showProviderGifs: showProviderGifs,
    );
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
    final bool needsMorePages =
        !loading && !failed && items.isEmpty && !_remote.exhausted;
    if (needsMorePages && !_remote.failed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _remote.loadMore();
        }
      });
    }
    final bool providerGifsHidden =
        !showProviderGifs &&
        visible.isEmpty &&
        items.isEmpty &&
        _remote.exhausted &&
        collection.items.isNotEmpty;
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
      needsMorePages: needsMorePages,
      providerGifsHidden: providerGifsHidden && !searching,
      providerName: providerGifsHidden && !searching
          ? ref.watch(activeGifProviderProvider).value?.displayName
          : null,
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
                    onSelected: _setView,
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
      focusNode: _searchFocus,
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
    required bool needsMorePages,
    required bool providerGifsHidden,
    required String? providerName,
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
    if (providerGifsHidden && providerName != null) {
      return FavoritesEmptyState(
        icon: PhosphorIconsFill.eyeSlash,
        title: l10n.favoriteItemsProviderGifsHidden(providerName),
        text: l10n.favoriteItemsAllProviderGifs(providerName),
        action: FluxerButton.secondary(
          label: l10n.favoriteItemsShowProviderGifs(providerName),
          size: FluxerButtonSize.compact,
          fitContent: true,
          onPressed: () => ref
              .read(
                deviceFlagProvider(
                  LocalSettingKeys.favoritesPickerShowProviderGifs,
                ).notifier,
              )
              .set(value: true),
        ),
      );
    }
    if (needsMorePages && _remote.failed) {
      return FavoritesEmptyState(
        icon: PhosphorIconsFill.warningCircle,
        title: l10n.favoriteItemsLoadFailed,
        text: l10n.favoriteItemsCheckConnection,
        action: FluxerButton.secondary(
          label: l10n.favoriteItemsTryAgain,
          size: FluxerButtonSize.compact,
          fitContent: true,
          onPressed: _remote.loadMore,
        ),
      );
    }
    if (needsMorePages ||
        providerGifsHidden ||
        (items.isEmpty && _remote.pending)) {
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
      selectedKey: _keyboardKey,
      onHover: (FavoriteItem? item) {
        if (!widget.touch) {
          _activeKey.value = item?.renderKey;
          if (_keyboardKey != null) {
            setState(() => _keyboardKey = null);
          }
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
