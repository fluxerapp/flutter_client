import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/icon_button.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/tab.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_actions.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_layout.dart';
import 'package:fluxer_app/features/ui/scroller/fluxer_edge_fade_scroll_view.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class LocationTabStrip extends ConsumerStatefulWidget {
  const LocationTabStrip({
    this.controlSize = kLocationTabHeight,
    this.dragGap = 48,
    super.key,
  });

  final double controlSize;
  final double dragGap;

  @override
  ConsumerState<LocationTabStrip> createState() => _LocationTabStripState();
}

class _LocationTabStripState extends ConsumerState<LocationTabStrip> {
  static const double _kGap = 2;
  static const double _kNavMargin = 4;

  final ScrollController _scroll = ScrollController();
  final Map<String, FocusNode> _nodes = <String, FocusNode>{};
  final Map<String, GlobalKey> _keys = <String, GlobalKey>{};

  @override
  void initState() {
    super.initState();
    ref
      ..listenManual<int>(
        locationTabsProvider.select((state) => state.limitRefusals),
        (int? previous, int next) {
          if (previous != null && next > previous) {
            showTabLimitToast(ref);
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
    final List<LocationTab> tabs = ref.read(locationTabsProvider).tabs;
    final int index = tabs.indexWhere(
      (LocationTab tab) => _nodes[tab.id]?.hasPrimaryFocus ?? false,
    );
    if (index < 0) {
      return KeyEventResult.ignored;
    }
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final int count = tabs.length;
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
    final String id = tabs[target].id;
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

  void _syncNodes(List<LocationTab> tabs) {
    final Set<String> ids = <String>{
      for (final LocationTab tab in tabs) tab.id,
    };
    for (final String id in ids) {
      _nodes.putIfAbsent(id, () => FocusNode(debugLabel: 'LocationTab'));
      _keys.putIfAbsent(id, GlobalKey.new);
    }
    for (final String stale
        in _nodes.keys.where((String id) => !ids.contains(id)).toList()) {
      final FocusNode node = _nodes.remove(stale)!;
      _keys.remove(stale);
      WidgetsBinding.instance.addPostFrameCallback((_) => node.dispose());
    }
    for (final LocationTab tab in tabs) {
      _nodes[tab.id]!.skipTraversal =
          tab.id != ref.read(locationTabsProvider).activeId;
    }
  }

  Widget _buildTabs(LocationTabsState state, double available) {
    final Map<String, double> widths = locationTabWidths(state, available);
    return Listener(
      onPointerSignal: _onPointerSignal,
      child: FluxerEdgeFadeScrollView(
        controller: _scroll,
        axis: Axis.horizontal,
        child: Row(
          spacing: kLocationTabGap,
          children: <Widget>[
            for (final (int index, LocationTab tab) in state.tabs.indexed)
              KeyedSubtree(
                key: _keys[tab.id],
                child: LocationTabView(
                  tab: tab,
                  position: index + 1,
                  count: state.tabs.length,
                  width: widths[tab.id]!,
                  height: widget.controlSize,
                  focusNode: _nodes[tab.id]!,
                  onClosedFromKeyboard: _focusActive,
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final LocationTabsState state = ref.watch(locationTabsProvider);
    final LocationTabs tabs = ref.read(locationTabsProvider.notifier);
    _syncNodes(state.tabs);
    final double control = widget.controlSize;
    final double fixed = control * 3 + _kGap * 3 + _kNavMargin + widget.dragGap;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.tabsLabel,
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
                  LocationTabIconButton(
                    icon: PhosphorIconsBold.arrowLeft,
                    label: l10n.tabsBack,
                    hitArea: Size.square(control),
                    enabled: state.canGoBack,
                    onTap: tabs.goBack,
                  ),
                  const SizedBox(width: _kGap),
                  LocationTabIconButton(
                    icon: PhosphorIconsBold.arrowRight,
                    label: l10n.tabsForward,
                    hitArea: Size.square(control),
                    enabled: state.canGoForward,
                    onTap: tabs.goForward,
                  ),
                  const SizedBox(width: _kGap + _kNavMargin),
                  Flexible(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: available),
                      child: _buildTabs(state, available),
                    ),
                  ),
                  const SizedBox(width: _kGap),
                  LocationTabIconButton(
                    icon: PhosphorIconsBold.plus,
                    label: l10n.tabsNew,
                    tooltip: state.atLimit
                        ? l10n.tabsLimitTooltip
                        : l10n.tabsNew,
                    hitArea: Size.square(control),
                    enabled: !state.atLimit,
                    onTap: () => openNewLocationTab(ref),
                  ),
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
