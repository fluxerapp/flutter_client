import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/strip_item.dart';
import 'package:fluxer_app/features/shell/domain/tab_arrangement.dart';
import 'package:fluxer_app/features/shell/domain/tab_group.dart';
import 'package:fluxer_app/features/shell/domain/tab_split.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/group_chip.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/icon_button.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/strip_item_slot.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/tab.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tab_info_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/split_drop_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/split_pair_provider.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_layout.dart';
import 'package:fluxer_app/features/shell/utils/strip_drag.dart';
import 'package:fluxer_app/features/ui/scroller/fluxer_edge_fade_scroll_view.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class LocationTabStrip extends ConsumerStatefulWidget {
  const LocationTabStrip({
    this.controlSize = kLocationTabHeight,
    this.hitHeight = kLocationTabHeight,
    this.dragGap = 48,
    this.showTabs = true,
    this.showNavigation = true,
    super.key,
  });

  final double controlSize;
  final double hitHeight;
  final double dragGap;
  final bool showTabs;
  final bool showNavigation;

  @override
  ConsumerState<LocationTabStrip> createState() => _LocationTabStripState();
}

class _LocationTabStripState extends ConsumerState<LocationTabStrip> {
  static const double _kGap = 2;
  static const double _kNavMargin = 4;
  static const Duration _kMove = Duration(milliseconds: 180);

  final ScrollController _scroll = ScrollController();
  final Map<String, FocusNode> _nodes = <String, FocusNode>{};
  final Map<String, GlobalKey> _keys = <String, GlobalKey>{};
  List<StripBox> _boxes = const <StripBox>[];
  Set<String>? _shown;
  String? _order;
  bool _isMoving = false;
  Timer? _moveTimer;
  StripDrag? _drag;
  bool _dragEnded = false;
  SplitSide? _dropSide;
  late final SplitDropPreview _dropPreview = ref.read(
    splitDropPreviewProvider.notifier,
  );
  TabSplit? _pair;
  bool _pairShown = false;

  @override
  void initState() {
    super.initState();
    ref
      ..listenManual<int>(
        locationTabsProvider.select((state) => state.limitRefusals),
        (int? previous, int next) {
          if (previous != null && next > previous) {
            showTabLimitToast(ref.container);
          }
        },
      )
      ..listenManual<bool>(
        quickSwitcherProvider.select((state) => state.isOpen),
        (bool? previous, bool open) {
          if (!open && (previous ?? false)) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                ref.read(locationTabsProvider.notifier).cancelNewTab();
              }
            });
          }
        },
      )
      ..listenManual<String?>(
        locationTabsProvider.select((state) => state.activeId),
        (_, String? id) => _reveal(id),
        fireImmediately: true,
      );
  }

  @override
  void dispose() {
    if (_dropSide != null) {
      _dropPreview.show(null);
    }
    _moveTimer?.cancel();
    HardwareKeyboard.instance.removeHandler(_cancelDragOnEscape);
    _scroll.dispose();
    for (final FocusNode node in _nodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  void _reveal(String? id) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final BuildContext? target = _keys[id]?.currentContext;
      if (mounted && target != null && target.mounted) {
        Scrollable.ensureVisible(
          target,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        );
        Scrollable.ensureVisible(
          target,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
        );
      }
    });
  }

  void _onPointerSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent ||
        event.scrollDelta.dx != 0 ||
        !_scroll.hasClients ||
        _scroll.position.maxScrollExtent <= 0) {
      return;
    }
    GestureBinding.instance.pointerSignalResolver.register(event, (_) {
      _scroll.jumpTo(
        (_scroll.offset + event.scrollDelta.dy).clamp(
          0,
          _scroll.position.maxScrollExtent,
        ),
      );
    });
  }

  KeyEventResult _onKey(KeyEvent event) {
    if (event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final List<StripItem> items = ref.read(locationTabsProvider).stripItems;
    final int index = items.indexWhere(
      (StripItem item) => _nodes[item.id]?.hasPrimaryFocus ?? false,
    );
    if (index < 0) {
      return KeyEventResult.ignored;
    }
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final int count = items.length;
    final LogicalKeyboardKey key = event.logicalKey;
    final int target;
    if (key == LogicalKeyboardKey.arrowRight) {
      target = (index + (rtl ? -1 : 1) + count) % count;
    } else if (key == LogicalKeyboardKey.arrowLeft) {
      target = (index + (rtl ? 1 : -1) + count) % count;
    } else if (key == LogicalKeyboardKey.home) {
      target = 0;
    } else if (key == LogicalKeyboardKey.end) {
      target = count - 1;
    } else {
      return KeyEventResult.ignored;
    }
    final String id = items[target].id;
    _nodes[id]?.requestFocus();
    _reveal(id);
    return KeyEventResult.handled;
  }

  void _focusActive() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _nodes[ref.read(locationTabsProvider).activeId]?.requestFocus();
      }
    });
  }

  void _syncNodes(List<StripItem> items, String? activeId) {
    final Set<String> ids = <String>{
      for (final StripItem item in items) item.id,
    };
    for (final String id in ids) {
      _nodes.putIfAbsent(id, () => FocusNode(debugLabel: 'LocationTabStrip'));
      _keys.putIfAbsent(id, GlobalKey.new);
    }
    for (final String stale
        in _nodes.keys.where((String id) => !ids.contains(id)).toList()) {
      final FocusNode node = _nodes.remove(stale)!;
      _keys.remove(stale);
      WidgetsBinding.instance.addPostFrameCallback((_) => node.dispose());
    }
    for (final String id in ids) {
      _nodes[id]!.skipTraversal = id != activeId;
    }
  }

  void _startMoving() {
    _isMoving = true;
    _moveTimer?.cancel();
    _moveTimer = Timer(_kMove, () {
      if (mounted) {
        setState(() => _isMoving = false);
      }
    });
  }

  void _noteOrder(List<StripItem> items) {
    final String order = items
        .map(
          (StripItem item) => switch (item) {
            GroupStripItem(:final TabGroup group) =>
              '${group.id}${group.collapsed}${group.name}',
            TabStripItem(:final LocationTab tab) => '${tab.id}${tab.groupId}',
          },
        )
        .join(' ');
    if (_order != null && _order != order) {
      _startMoving();
      if (_drag case final StripDrag drag) {
        HardwareKeyboard.instance.removeHandler(_cancelDragOnEscape);
        _drag = null;
        _dropSide = null;
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => _dropPreview.show(null),
        );
        _dragEnded = items.any((StripItem item) => item.id == drag.id);
      }
    }
    _order = order;
  }

  SplitSide? _splitSideAt(String id, Offset global) {
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return null;
    }
    final double stripBottom = box.localToGlobal(Offset(0, box.size.height)).dy;
    final SplitSide? side = ref
        .read(splitDropAreaProvider)
        .sideAt(global, stripBottom: stripBottom);
    return side != null &&
            ref.read(locationTabsProvider.notifier).canDropToSplit(id, side)
        ? side
        : null;
  }

  void _showDrop(SplitSide? side) {
    _dropSide = side;
    _dropPreview.show(side);
  }

  void _onDrag(String id, double delta, Offset global) {
    if (_dragEnded) {
      return;
    }
    StripDrag? drag = _drag;
    if (drag == null) {
      drag = StripDrag.begin(
        ref.read(locationTabsProvider),
        id,
        boxes: _boxes,
        gap: kLocationTabGap,
      );
      if (drag == null) {
        return;
      }
      _drag = drag;
      HardwareKeyboard.instance.addHandler(_cancelDragOnEscape);
    }
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final SplitSide? side = drag.isGroup ? null : _splitSideAt(id, global);
    _showDrop(side);
    setState(() => drag!.follow(side != null ? 0 : (rtl ? -delta : delta)));
  }

  void _endDrag({bool keepsPlace = true}) {
    final StripDrag? drag = _drag;
    if (drag == null) {
      return;
    }
    HardwareKeyboard.instance.removeHandler(_cancelDragOnEscape);
    final SplitSide? side = keepsPlace ? _dropSide : null;
    _showDrop(null);
    final StripSlot? change = keepsPlace && side == null ? drag.change : null;
    setState(() {
      _drag = null;
      _startMoving();
    });
    if (side != null) {
      ref.read(locationTabsProvider.notifier).dropToSplit(drag.id, side);
    } else if (change != null) {
      ref.read(locationTabsProvider.notifier).place(drag.id, change);
    }
  }

  void _finishDrag() {
    _endDrag();
    _dragEnded = false;
  }

  void _abortDrag() {
    _endDrag(keepsPlace: false);
    _dragEnded = false;
  }

  bool _cancelDragOnEscape(KeyEvent event) {
    if (event is! KeyDownEvent ||
        event.logicalKey != LogicalKeyboardKey.escape ||
        _drag == null) {
      return false;
    }
    _endDrag(keepsPlace: false);
    _dragEnded = true;
    return true;
  }

  void _openMenu(String id) {
    final BuildContext? target = _keys[id]?.currentContext;
    if (target == null || !target.mounted) {
      return;
    }
    final LocationTabsState state = ref.read(locationTabsProvider);
    final Offset position = stripMenuPosition(target);
    final LocationTab? tab = state.tabWithId(id);
    unawaited(
      tab == null
          ? showTabGroupMenu(ref, id, position: position)
          : showLocationTabMenu(ref, tab, position: position),
    );
  }

  Map<CustomSemanticsAction, VoidCallback> _moveActions(
    LocationTabsState state,
    String id,
  ) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final int right = Directionality.of(context) == TextDirection.rtl ? -1 : 1;
    final LocationTabs tabs = ref.read(locationTabsProvider.notifier);
    return <CustomSemanticsAction, VoidCallback>{
      if (state.canShift(id, -right))
        CustomSemanticsAction(label: l10n.tabsShortcutMoveLeft): () =>
            tabs.shift(id, -right),
      if (state.canShift(id, right))
        CustomSemanticsAction(label: l10n.tabsShortcutMoveRight): () =>
            tabs.shift(id, right),
    };
  }

  Widget _buildItem(
    LocationTabsState state,
    StripItem item, {
    required double width,
    required int position,
    required int count,
  }) {
    final StripDrag? drag = _drag;
    switch (item) {
      case GroupStripItem(:final TabGroup group):
        return SizedBox(
          width: width,
          child: TabGroupChip(
            group: group,
            count: state.tabsInGroup(group.id).length,
            height: widget.hitHeight,
            focusNode: _nodes[group.id]!,
            semanticsActions: _moveActions(state, group.id),
            isDropTarget: drag?.dropGroupId == group.id,
          ),
        );
      case TabStripItem(:final LocationTab tab):
        final bool dragged = drag?.id == tab.id;
        return LocationTabView(
          tab: tab,
          position: position,
          count: count,
          width: width,
          height: widget.hitHeight,
          focusNode: _nodes[tab.id]!,
          onClosedFromKeyboard: _focusActive,
          isDragged: dragged,
          semanticsActions: _moveActions(state, tab.id),
          splitHalf: tab.id == _pair?.leftId
              ? SplitSide.left
              : tab.id == _pair?.rightId
              ? SplitSide.right
              : null,
          splitShown: _pairShown && (_pair?.contains(tab.id) ?? false),
          tint: state
              .groupWithId(dragged ? drag?.slot?.groupId : tab.groupId)
              ?.color
              .color,
        );
    }
  }

  Widget _buildTabs(
    LocationTabsState state,
    List<StripItem> items,
    Map<String, LocationTabActivity> activity,
    double available,
  ) {
    final Map<String, double> chips = <String, double>{
      for (final StripItem item in items)
        if (item is GroupStripItem)
          item.id: TabGroupChip.widthOf(
            context,
            item.group,
            activity[item.id]!,
          ),
    };
    final List<LocationTab> tabs = state.visibleTabs;
    final String? focusedId = state.focusedTabId;
    final TabSplit? pair = _pairShown ? _pair : null;
    final Map<String, double> widths = locationTabWidths(
      tabs,
      focusedId,
      chips.values.fold(
        available,
        (double room, double chip) => room - chip - kLocationTabGap,
      ),
      partnerId: pair == null
          ? null
          : focusedId == pair.leftId
          ? pair.rightId
          : pair.leftId,
    );
    _boxes = layOutStrip(
      items,
      widthOf: (StripItem item) => chips[item.id] ?? widths[item.id]!,
      gap: kLocationTabGap,
      joinedAfterId: _pair?.leftId,
    );
    final Set<String>? shown = _shown;
    _shown = <String>{for (final StripItem item in items) item.id};
    final StripDrag? drag = _drag;
    final bool still = context.motion.normal == Duration.zero;
    final Duration move = still || drag == null && !_isMoving
        ? Duration.zero
        : _kMove;
    final List<(StripItem, StripBox)> placed = <(StripItem, StripBox)>[
      for (final (int index, StripItem item) in items.indexed)
        (item, _boxes[index]),
    ];
    return Listener(
      onPointerSignal: _onPointerSignal,
      child: FluxerEdgeFadeScrollView(
        controller: _scroll,
        axis: Axis.horizontal,
        child: SizedBox(
          width: _boxes.isEmpty ? 0 : _boxes.last.start + _boxes.last.width,
          height: widget.hitHeight,
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              for (final bool moving in const <bool>[false, true])
                for (final (StripItem item, StripBox box) in placed)
                  if ((drag?.moves(item.id) ?? false) == moving)
                    AnimatedPositionedDirectional(
                      key: ValueKey<String>(item.id),
                      duration: moving ? Duration.zero : move,
                      curve: Curves.ease,
                      start: drag?.startOf(box) ?? box.start,
                      top: 0,
                      bottom: 0,
                      child: StripItemSlot(
                        key: _keys[item.id],
                        id: item.id,
                        entrance:
                            still || shown == null || shown.contains(item.id)
                            ? Duration.zero
                            : _kMove,
                        onDrag: _onDrag,
                        onDragEnd: _finishDrag,
                        onDragCancel: _abortDrag,
                        onHold: _openMenu,
                        child: _buildItem(
                          state,
                          item,
                          width: box.width,
                          position: item is TabStripItem
                              ? tabs.indexOf(item.tab) + 1
                              : 0,
                          count: tabs.length,
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final LocationTabsState state = ref.watch(locationTabsProvider);
    final LocationTabs tabs = ref.read(locationTabsProvider.notifier);
    final List<StripItem> items = state.stripItems;
    _pair = ref.watch(splitPairProvider)?.split;
    _pairShown = _pair != null && _pair?.leftId == state.activeId;
    final Map<String, LocationTabActivity> activity =
        <String, LocationTabActivity>{
          for (final StripItem item in items)
            if (item is GroupStripItem)
              item.id: ref.watch(tabGroupActivityProvider(item.id)),
        };
    _syncNodes(items, state.activeId);
    _noteOrder(items);
    final double control = widget.controlSize;
    final Size hitArea = Size(control, widget.hitHeight);
    final double fixed =
        (widget.showNavigation ? control * 2 + _kGap * 2 + _kNavMargin : 0) +
        (widget.showTabs ? control + _kGap : 0) +
        widget.dragGap;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: widget.showTabs ? l10n.tabsLabel : null,
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: (_, KeyEvent event) => _onKey(event),
        child: FocusTraversalGroup(
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final double available = math.max(
                0,
                constraints.maxWidth - fixed,
              );
              return Row(
                children: <Widget>[
                  if (widget.showNavigation) ...<Widget>[
                    LocationTabIconButton(
                      icon: PhosphorIconsBold.arrowLeft,
                      label: l10n.tabsBack,
                      hitArea: hitArea,
                      enabled: state.canGoBack,
                      onTap: tabs.goBack,
                    ),
                    const SizedBox(width: _kGap),
                    LocationTabIconButton(
                      icon: PhosphorIconsBold.arrowRight,
                      label: l10n.tabsForward,
                      hitArea: hitArea,
                      enabled: state.canGoForward,
                      onTap: tabs.goForward,
                    ),
                    const SizedBox(width: _kGap + _kNavMargin),
                  ],
                  if (widget.showTabs) ...<Widget>[
                    Flexible(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: available),
                        child: _buildTabs(state, items, activity, available),
                      ),
                    ),
                    const SizedBox(width: _kGap),
                    LocationTabIconButton(
                      icon: PhosphorIconsBold.plus,
                      label: l10n.tabsNew,
                      tooltip: state.atLimit
                          ? l10n.tabsLimitTooltip
                          : l10n.tabsNew,
                      hitArea: hitArea,
                      enabled: !state.atLimit,
                      onTap: () => unawaited(openNewLocationTab(ref)),
                    ),
                  ],
                  SizedBox(width: widget.dragGap),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
