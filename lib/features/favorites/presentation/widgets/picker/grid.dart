import 'dart:math' as math;

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/intro_hint.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/picker/tile.dart';
import 'package:fluxer_app/features/favorites/utils/media.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FavoritesGridController {
  _FavoritesGridState? _state;

  bool get hasFocusedTile => _state?._hasFocusedTile ?? false;

  void focus(String renderKey) => _state?._focusKey(renderKey);

  void focusFirst() => _state?._focusFirst();

  Rect? tileRect(String renderKey, RenderBox ancestor) =>
      _state?._tileRect(renderKey, ancestor);
}

class FavoritesGridLayout {
  const FavoritesGridLayout._();

  static const double padding = 12;
  static const double gap = 8;
  static const double minTileWidth = 160;
  static const double bottomPadding = 24;

  static const double _kGifColumnWidth = 200;
  static const int _kGifMaxColumns = 8;

  static int columnsFor(
    double width, {
    required bool touch,
    bool gifColumns = false,
  }) {
    if (gifColumns) {
      return math.max(
        2,
        math.min(
          ((width + gap) / (_kGifColumnWidth + gap)).floor(),
          _kGifMaxColumns,
        ),
      );
    }
    return math.max(touch ? 3 : 2, ((width - gap) / minTileWidth).floor());
  }

  static double laneWidth(double width, int columns) =>
      math.max(0, (width - padding * 2 - gap * (columns - 1)) / columns);
}

@immutable
class _TileSlot {
  const _TileSlot({
    required this.index,
    required this.column,
    required this.rect,
  });

  final int index;
  final int column;
  final Rect rect;
}

class FavoritesGrid extends StatefulWidget {
  const FavoritesGrid({
    required this.items,
    required this.viewKey,
    required this.resetKey,
    required this.touch,
    required this.onActivate,
    required this.onHover,
    required this.onMenu,
    required this.onRename,
    required this.onRenameDone,
    required this.onRemove,
    required this.onLoadMore,
    required this.onDismissHint,
    this.controller,
    this.scrollController,
    this.renamingKey,
    this.hintId,
    this.showGifBadge = true,
    this.gifColumns = false,
    this.canLoadMore = false,
    this.partialCount,
    super.key,
  });

  final List<FavoriteItem> items;
  final Object viewKey;
  final Object resetKey;
  final bool touch;
  final FavoritesGridController? controller;
  final ScrollController? scrollController;
  final String? renamingKey;
  final String? hintId;
  final bool showGifBadge;
  final bool gifColumns;
  final bool canLoadMore;
  final int? partialCount;
  final void Function(FavoriteItem item, {required bool shift}) onActivate;
  final ValueChanged<FavoriteItem?> onHover;
  final void Function(FavoriteItem item, Offset? position) onMenu;
  final ValueChanged<FavoriteItem> onRename;
  final void Function(FavoriteItem item, String? name) onRenameDone;
  final ValueChanged<FavoriteItem> onRemove;
  final VoidCallback onLoadMore;
  final VoidCallback onDismissHint;

  @override
  State<FavoritesGrid> createState() => _FavoritesGridState();
}

class _FavoritesGridState extends State<FavoritesGrid> {
  static const double _kOverscan = 480;
  static const double _kLoadMoreThreshold = 800;
  static const double _kHintGap = 10;
  static const double _kHintInset = 8;
  static const double _kHintMaxWidth = 272;
  static const Duration _kViewFade = Duration(milliseconds: 120);

  ScrollController? _ownController;
  final Map<String, FocusNode> _focusNodes = <String, FocusNode>{};
  final Map<String, GlobalKey> _tileKeys = <String, GlobalKey>{};
  List<_TileSlot> _slots = const <_TileSlot>[];
  double _contentHeight = 0;
  double _layoutWidth = -1;
  List<FavoriteItem>? _layoutItems;
  bool _scrollScheduled = false;
  double _builtTop = 0;
  double _builtBottom = 0;
  String? _focusedHintId;

  ScrollController get _scroll =>
      widget.scrollController ?? (_ownController ??= ScrollController());

  bool get _hasFocusedTile =>
      _focusNodes.values.any((FocusNode node) => node.hasFocus);

  @override
  void initState() {
    super.initState();
    widget.controller?._state = this;
    _scroll.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(FavoritesGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?._state = null;
      widget.controller?._state = this;
    }
    if (oldWidget.scrollController != widget.scrollController) {
      (oldWidget.scrollController ?? _ownController)?.removeListener(_onScroll);
      _scroll.addListener(_onScroll);
    }
    if (oldWidget.resetKey != widget.resetKey) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _scroll.hasClients) {
          _scroll.jumpTo(_scroll.position.minScrollExtent);
        }
      });
    }
    if (!identical(oldWidget.items, widget.items)) {
      _pruneNodes();
    }
  }

  @override
  void dispose() {
    if (widget.controller?._state == this) {
      widget.controller?._state = null;
    }
    _scroll.removeListener(_onScroll);
    _ownController?.dispose();
    for (final FocusNode node in _focusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  void _pruneNodes() {
    final Set<String> keys = <String>{
      for (final FavoriteItem item in widget.items) item.renderKey,
    };
    _focusNodes.removeWhere((String key, FocusNode node) {
      if (keys.contains(key)) {
        return false;
      }
      node.dispose();
      return true;
    });
    _tileKeys.removeWhere((String key, GlobalKey _) => !keys.contains(key));
  }

  FocusNode _nodeFor(String key) =>
      _focusNodes.putIfAbsent(key, () => FocusNode(debugLabel: 'fav-$key'));

  GlobalKey _tileKeyFor(String key) =>
      _tileKeys.putIfAbsent(key, () => GlobalKey(debugLabel: 'fav-tile-$key'));

  bool get _windowCovered {
    if (!_scroll.hasClients) {
      return false;
    }
    final ScrollPosition position = _scroll.position;
    if (!position.hasViewportDimension) {
      return false;
    }
    const double margin = _kOverscan / 2;
    return position.pixels - margin >= _builtTop &&
        position.pixels + position.viewportDimension + margin <= _builtBottom;
  }

  void _onScroll() {
    _maybeLoadMore();
    if (_scrollScheduled || _windowCovered) {
      return;
    }
    _scrollScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollScheduled = false;
      if (mounted) {
        setState(() {});
      }
    });
  }

  void _maybeLoadMore() {
    if (!widget.canLoadMore || !_scroll.hasClients) {
      return;
    }
    final ScrollPosition position = _scroll.position;
    if (!position.hasContentDimensions) {
      return;
    }
    if (position.pixels + position.viewportDimension >=
        position.maxScrollExtent +
            position.viewportDimension -
            _kLoadMoreThreshold) {
      widget.onLoadMore();
    }
  }

  void _computeLayout(double width) {
    if (_layoutWidth == width && identical(_layoutItems, widget.items)) {
      return;
    }
    _layoutWidth = width;
    _layoutItems = widget.items;
    final int columns = FavoritesGridLayout.columnsFor(
      width,
      touch: widget.touch,
      gifColumns: widget.gifColumns,
    );
    final double lane = FavoritesGridLayout.laneWidth(width, columns);
    final List<double> heights = List<double>.filled(
      columns,
      FavoritesGridLayout.padding,
    );
    final List<_TileSlot> slots = <_TileSlot>[];
    for (int index = 0; index < widget.items.length; index++) {
      int column = 0;
      for (int candidate = 1; candidate < columns; candidate++) {
        if (heights[candidate] < heights[column] - 0.5) {
          column = candidate;
        }
      }
      final double height = (lane * favoriteTileAspect(widget.items[index]))
          .roundToDouble();
      final double left =
          FavoritesGridLayout.padding +
          column * (lane + FavoritesGridLayout.gap);
      slots.add(
        _TileSlot(
          index: index,
          column: column,
          rect: Rect.fromLTWH(left, heights[column], lane, height),
        ),
      );
      heights[column] += height + FavoritesGridLayout.gap;
    }
    _slots = slots;
    final double bottom = heights.fold<double>(0, math.max);
    _contentHeight = widget.items.isEmpty
        ? 0
        : bottom - FavoritesGridLayout.gap + FavoritesGridLayout.bottomPadding;
  }

  int _indexOfKey(String key) =>
      widget.items.indexWhere((FavoriteItem item) => item.renderKey == key);

  _TileSlot? _slotOfKey(String key) {
    final int index = _indexOfKey(key);
    if (index < 0 || index >= _slots.length) {
      return null;
    }
    return _slots[index];
  }

  void _ensureVisible(_TileSlot slot, {double extra = 0}) {
    if (!_scroll.hasClients) {
      return;
    }
    final ScrollPosition position = _scroll.position;
    final double top = slot.rect.top - FavoritesGridLayout.padding;
    final double bottom =
        slot.rect.bottom + FavoritesGridLayout.padding + extra;
    double? target;
    if (top < position.pixels) {
      target = top;
    } else if (bottom > position.pixels + position.viewportDimension) {
      target = bottom - position.viewportDimension;
    }
    if (target != null) {
      _scroll.jumpTo(
        target.clamp(position.minScrollExtent, position.maxScrollExtent),
      );
    }
  }

  void _focusKey(String key, {double extra = 0}) {
    final _TileSlot? slot = _slotOfKey(key);
    if (slot == null) {
      return;
    }
    _ensureVisible(slot, extra: extra);
    final FocusNode node = _nodeFor(key);
    setState(() {});
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && node.context != null) {
        node.requestFocus();
      }
    });
  }

  void _focusFirst() {
    if (widget.items.isNotEmpty) {
      _focusKey(widget.items.first.renderKey);
    }
  }

  Rect? _tileRect(String key, RenderBox ancestor) {
    final RenderObject? box = _tileKeys[key]?.currentContext
        ?.findRenderObject();
    if (box is! RenderBox || !box.hasSize || !box.attached) {
      return null;
    }
    return box.localToGlobal(Offset.zero, ancestor: ancestor) & box.size;
  }

  void _onArrow(FavoriteItem item, FavoriteTileArrow arrow) {
    final _TileSlot? current = _slotOfKey(item.renderKey);
    if (current == null) {
      return;
    }
    _TileSlot? next;
    switch (arrow) {
      case FavoriteTileArrow.up:
      case FavoriteTileArrow.down:
        final bool down = arrow == FavoriteTileArrow.down;
        for (final _TileSlot slot in _slots) {
          if (slot.column != current.column || slot.index == current.index) {
            continue;
          }
          final bool after = slot.rect.top > current.rect.top;
          if (after != down) {
            continue;
          }
          if (next == null ||
              (down
                  ? slot.rect.top < next.rect.top
                  : slot.rect.top > next.rect.top)) {
            next = slot;
          }
        }
      case FavoriteTileArrow.left:
      case FavoriteTileArrow.right:
        final int column =
            current.column + (arrow == FavoriteTileArrow.right ? 1 : -1);
        final double center = current.rect.center.dy;
        double best = double.infinity;
        for (final _TileSlot slot in _slots) {
          if (slot.column != column) {
            continue;
          }
          final double distance = (slot.rect.center.dy - center).abs();
          if (distance < best) {
            best = distance;
            next = slot;
          }
        }
    }
    if (next != null) {
      _focusKey(widget.items[next.index].renderKey);
    }
  }

  void _syncHintFocus() {
    final String? hintId = widget.hintId;
    if (hintId == null || _focusedHintId == hintId) {
      if (hintId == null) {
        _focusedHintId = null;
      }
      return;
    }
    final int index = widget.items.indexWhere(
      (FavoriteItem item) => item.id == hintId,
    );
    if (index < 0) {
      return;
    }
    _focusedHintId = hintId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusKey(
          widget.items[index].renderKey,
          extra: widget.touch
              ? 0
              : _kHintGap + FavoritesIntroHint.estimatedHeight,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        if (width <= 0) {
          return const SizedBox.shrink();
        }
        _computeLayout(width);
        _syncHintFocus();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _maybeLoadMore();
          }
        });
        final double offset = _scroll.hasClients ? _scroll.offset : 0;
        final double viewport = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : MediaQuery.sizeOf(context).height;
        final double visibleTop = offset - _kOverscan;
        final double visibleBottom = offset + viewport + _kOverscan;
        _builtTop = visibleTop;
        _builtBottom = visibleBottom;
        final int? hintIndex = widget.hintId == null
            ? null
            : widget.items.indexWhere(
                (FavoriteItem item) => item.id == widget.hintId,
              );
        final bool hasHint =
            hintIndex != null && hintIndex >= 0 && hintIndex < _slots.length;
        final _TileSlot? hintSlot = hasHint && !widget.touch
            ? _slots[hintIndex]
            : null;
        final double hintWidth = math.min(
          _kHintMaxWidth,
          width - _kHintInset * 2,
        );
        final double hintLeft = hintSlot == null
            ? 0
            : hintSlot.rect.left.clamp(
                _kHintInset,
                math.max(_kHintInset, width - hintWidth - _kHintInset),
              );
        final List<Widget> tiles = <Widget>[
          for (final _TileSlot slot in _slots)
            if (slot.rect.bottom >= visibleTop &&
                    slot.rect.top <= visibleBottom ||
                (_focusNodes[widget.items[slot.index].renderKey]?.hasFocus ??
                    false))
              Positioned.fromRect(
                key: ValueKey<String>(widget.items[slot.index].renderKey),
                rect: slot.rect,
                child: RepaintBoundary(
                  child: KeyedSubtree(
                    key: _tileKeyFor(widget.items[slot.index].renderKey),
                    child: _buildTile(widget.items[slot.index]),
                  ),
                ),
              ),
        ];
        final Widget content = SizedBox(
          height:
              _contentHeight +
              (hintSlot == null ? 0 : FavoritesIntroHint.estimatedHeight),
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              ...tiles,
              if (hintSlot != null)
                Positioned(
                  top: hintSlot.rect.bottom + _kHintGap,
                  left: hintLeft,
                  width: hintWidth,
                  child: FavoritesIntroHint(
                    arrowOffset: math.max(
                      10,
                      hintSlot.rect.left -
                          hintLeft +
                          hintSlot.rect.width / 2 -
                          5,
                    ),
                    touch: widget.touch,
                    onDismiss: widget.onDismissHint,
                  ),
                ),
            ],
          ),
        );
        final int? partial = widget.partialCount;
        return TweenAnimationBuilder<double>(
          key: ValueKey<Object>(widget.viewKey),
          tween: Tween<double>(begin: 0, end: 1),
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : _kViewFade,
          curve: Curves.easeOut,
          builder: (BuildContext context, double value, Widget? child) =>
              Opacity(opacity: value, child: child),
          child: SingleChildScrollView(
            controller: _scroll,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (hasHint && widget.touch)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      FavoritesGridLayout.padding,
                      FavoritesGridLayout.padding,
                      FavoritesGridLayout.padding,
                      0,
                    ),
                    child: FavoritesIntroHint(
                      touch: true,
                      onDismiss: widget.onDismissHint,
                    ),
                  ),
                content,
                if (partial != null)
                  Padding(
                    padding: EdgeInsets.all(context.layout.s3),
                    child: Text(
                      l10n.favoriteItemsShowingNewest(partial),
                      textAlign: TextAlign.center,
                      style: context.textStyles.bodySmall.copyWith(
                        color: context.colors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTile(FavoriteItem item) => FavoriteTile(
    item: item,
    focusNode: _nodeFor(item.renderKey),
    touch: widget.touch,
    renaming: widget.renamingKey == item.renderKey,
    showGifBadge: widget.showGifBadge && !widget.touch,
    highlighted: widget.hintId == item.id,
    onActivate: widget.onActivate,
    onHover: widget.onHover,
    onMenu: widget.onMenu,
    onRename: widget.onRename,
    onRenameDone: widget.onRenameDone,
    onRemove: widget.onRemove,
    onArrow: _onArrow,
  );
}
