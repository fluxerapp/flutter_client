import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/call_status_overlay.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_call_data.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_card_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_motion.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_tile_keys.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/pager.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_compact_grid.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_focus_view.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_paginated_grid.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_pinned_grid.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_tile_stack.dart';
import 'package:fluxer_app/features/voice/providers/call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/call_grid_stage_insets.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/call_visual_layout.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_compact_layout.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_layout_memo.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_layout_metrics.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_layout_resolver.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_main_tile.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_tile.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_tile_rects.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/shares_first.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_fullscreen.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceTouchLayout extends ConsumerStatefulWidget {
  const VoiceTouchLayout({
    required this.size,
    required this.tiles,
    required this.layout,
    required this.call,
    required this.cardBuilder,
    required this.onBackgroundTap,
    this.embedded = false,
    this.tileKeys,
    this.streamShown = false,
    super.key,
  });

  final Size size;
  final bool embedded;
  final VoiceGridTileKeys? tileKeys;
  final bool streamShown;
  final List<VoiceGridTile> tiles;
  final VoiceCallLayoutState layout;
  final VoiceGridCallData call;
  final VoiceGridCardBuilder cardBuilder;
  final VoidCallback onBackgroundTap;

  @override
  ConsumerState<VoiceTouchLayout> createState() => _VoiceTouchLayoutState();
}

class _VoiceTouchLayoutState extends ConsumerState<VoiceTouchLayout> {
  static const double _kCompactWidth = 520;
  static const double _kCompactHeight = 360;

  late final VoiceGridTileKeys _tileKeys =
      widget.tileKeys ?? VoiceGridTileKeys();
  final VoiceGridLayoutMemo<(int, Size, bool), VoiceGridPackedLayoutMetrics>
  _packedMemo =
      VoiceGridLayoutMemo<(int, Size, bool), VoiceGridPackedLayoutMetrics>();
  final VoiceGridLayoutMemo<(int, int, Size), List<Rect>> _sharesFirstMemo =
      VoiceGridLayoutMemo<(int, int, Size), List<Rect>>();
  final VoiceGridLayoutMemo<(int, int, Size), List<VoiceGridCompactPage>>
  _compactMemo =
      VoiceGridLayoutMemo<(int, int, Size), List<VoiceGridCompactPage>>();

  bool get _fullscreenInGrid =>
      widget.call.screenShareExpanded && !widget.streamShown;

  bool get _focusMode => widget.layout.mode == VoiceCallLayoutMode.focus;

  EdgeInsets _stageInsets() {
    if (widget.embedded) {
      return EdgeInsets.zero;
    }
    final bool expanded = _fullscreenInGrid;
    return voiceCallGridStageInsets(
      context,
      screenShareExpanded: expanded,
      reserveHandheldControls: voiceCallReserveHandheldControls(
        context,
        screenShareExpanded: expanded,
      ),
    );
  }

  VoiceGridTile? _watchFullscreenTile(VoiceGridTile? pinned) {
    if (!_fullscreenInGrid) {
      return null;
    }
    return fullscreenVoiceGridTile(
      widget.tiles,
      watchedTileIds: widget.call.watchedTileIds,
      currentUserId: widget.call.currentUserId,
      expandedTileId: ref.watch(
        voiceScreenShareFullscreenProvider.select(
          (VoiceScreenShareFullscreenPrefs prefs) => prefs.expandedTileId,
        ),
      ),
      pinnedTileId: pinned?.tileId,
      focusMode: _focusMode,
    );
  }

  @override
  Widget build(BuildContext context) {
    final EdgeInsets insets = _stageInsets();
    final Size stage = Size(
      math.max(0, widget.size.width - insets.horizontal),
      math.max(0, widget.size.height - insets.vertical),
    );
    return SizedBox.fromSize(
      size: widget.size,
      child: FluxerGestureDetector(
        behavior: HitTestBehavior.translucent,
        excludeFromSemantics: true,
        onTap: widget.onBackgroundTap,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            Padding(padding: insets, child: _buildStage(stage)),
            VoiceCallStatusOverlay(
              channelId: widget.call.channelId,
              guildId: widget.call.guildId,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStage(Size stage) {
    final List<VoiceGridTile> tiles = widget.tiles;
    final bool compact =
        stage.width < _kCompactWidth || stage.height < _kCompactHeight;
    final VoiceGridTile? pinned = tiles.byId(widget.layout.pinnedTileId);
    final VoiceGridTile? fullscreen = _watchFullscreenTile(pinned);
    if (fullscreen != null) {
      return _buildFocus(stage, fullscreen, compact: compact);
    }
    if (widget.embedded) {
      return _buildEmbedded(stage, pinned);
    }
    if (compact &&
        !_focusMode &&
        pinned == null &&
        stage.height >= stage.width) {
      return _buildCompact(stage);
    }
    final VoiceGridPackedLayoutMetrics packed = _packedMemo.resolve(
      (tiles.length, stage, compact),
      () => resolveVoiceGridPackedLayoutMetrics(
        tileCount: tiles.length,
        containerWidth: stage.width,
        containerHeight: stage.height,
        compact: compact,
      ),
    );
    switch (resolveVoiceCallVisualLayout(
      isFocusMode: _focusMode,
      pinnedTileId: pinned?.tileId,
      tileCount: tiles.length,
      visibleTileCount: packed.visibleTileCount,
    )) {
      case VoiceCallVisualLayout.packedGrid:
        final List<VoiceGridTile> ordered = _sharesFirst();
        final List<Rect> sharesFirst = _sharesFirstRects(ordered, stage);
        return _ControlsShift(
          child: VoiceTouchTileStack(
            size: stage,
            tiles: ordered,
            rects: sharesFirst.isNotEmpty
                ? sharesFirst
                : voiceGridTileRects(metrics: packed.metrics, tiles: ordered),
            tileKeys: _tileKeys,
            cardBuilder: widget.cardBuilder,
          ),
        );
      case VoiceCallVisualLayout.paginatedGrid:
        return VoiceTouchPaginatedGrid(
          size: stage,
          tiles: _sharesFirst(),
          tilesPerPage: packed.visibleTileCount,
          compact: compact,
          tileKeys: _tileKeys,
          cardBuilder: widget.cardBuilder,
        );
      case VoiceCallVisualLayout.pinnedGrid:
        return _ControlsShift(
          child: VoiceTouchPinnedGrid(
            size: stage,
            pinned: pinned!,
            secondary: tiles.without(pinned.tileId),
            compact: compact,
            tileKeys: _tileKeys,
            cardBuilder: widget.cardBuilder,
          ),
        );
      case VoiceCallVisualLayout.focus:
        if (tiles.isEmpty) {
          return const SizedBox.expand();
        }
        return _ControlsShift(
          child: _buildFocus(stage, pinned ?? _autoMain(), compact: compact),
        );
    }
  }

  VoiceGridTile _autoMain() => autoMainVoiceGridTile(
    widget.tiles,
    watchedTileIds: widget.call.watchedTileIds,
    currentUserId: widget.call.currentUserId,
  );

  Widget _buildEmbedded(Size stage, VoiceGridTile? pinned) {
    final List<VoiceGridTile> tiles = widget.tiles;
    if (tiles.isEmpty) {
      return const SizedBox.expand();
    }
    final VoiceGridTile? only =
        pinned ?? (tiles.length == 1 ? tiles.single : null);
    if (only != null) {
      return SizedBox.fromSize(
        size: stage,
        child: KeyedSubtree(
          key: _tileKeys.of(only.tileId),
          child: widget.cardBuilder(only, VoiceGridCardSlot(size: stage)),
        ),
      );
    }
    return _buildFocus(stage, _autoMain(), compact: true, embedded: true);
  }

  List<VoiceGridTile> _sharesFirst() => <VoiceGridTile>[
    for (final VoiceGridTile tile in widget.tiles)
      if (tile.isScreenShare) tile,
    for (final VoiceGridTile tile in widget.tiles)
      if (!tile.isScreenShare) tile,
  ];

  List<Rect> _sharesFirstRects(List<VoiceGridTile> ordered, Size stage) {
    final int shares = ordered
        .where((VoiceGridTile tile) => tile.isScreenShare)
        .length;
    return _sharesFirstMemo.resolve(
      (ordered.length - shares, shares, stage),
      () => resolveVoiceGridSharesFirstRects(
        screenShareCount: shares,
        cameraCount: ordered.length - shares,
        size: stage,
      ),
    );
  }

  Widget _buildCompact(Size stage) {
    final List<VoiceGridTile> tiles = _sharesFirst();
    int shares = 0;
    while (shares < tiles.length && tiles[shares].isScreenShare) {
      shares++;
    }
    final int cameras = tiles.length - shares;
    final List<VoiceGridCompactPage> pages = _compactMemo.resolve(
      (cameras, shares, stage),
      () => resolveVoiceGridCompactPages(
        cameraCount: cameras,
        screenShareCount: shares,
        containerWidth: stage.width,
        containerHeight: stage.height,
        pagerHeight: VoiceTouchPager.kDotsHeight,
      ),
    );
    if (pages.length <= 1) {
      return _ControlsShift(
        child: VoiceTouchCompactGrid(
          size: stage,
          layout: pages.isEmpty
              ? const VoiceGridCompactLayout(rects: <Rect>[], fits: true)
              : pages.single.layout,
          tiles: tiles,
          tileKeys: _tileKeys,
          cardBuilder: widget.cardBuilder,
        ),
      );
    }
    final Size pageSize = Size(
      stage.width,
      math.max(0, stage.height - VoiceTouchPager.kDotsHeight),
    );
    return VoiceTouchPager(
      pageCount: pages.length,
      pageBuilder: (BuildContext _, int index) {
        final int start = pages
            .take(index)
            .fold(0, (int sum, VoiceGridCompactPage p) => sum + p.tileCount);
        return VoiceTouchTileStack(
          key: ValueKey<int>(index),
          size: pageSize,
          tiles: tiles.sublist(start, start + pages[index].tileCount),
          rects: pages[index].layout.rects,
          tileKeys: _tileKeys,
          cardBuilder: widget.cardBuilder,
        );
      },
    );
  }

  Widget _buildFocus(
    Size stage,
    VoiceGridTile main, {
    required bool compact,
    bool embedded = false,
  }) {
    return VoiceTouchFocusView(
      size: stage,
      embedded: embedded,
      main: main,
      secondary: widget.tiles.without(main.tileId),
      compact: compact,
      call: widget.call,
      cardBuilder: widget.cardBuilder,
    );
  }
}

class _ControlsShift extends ConsumerWidget {
  const _ControlsShift({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool controlsHidden =
        isHandheldVoiceOverlay(context) &&
        !ref.watch(
          voiceCallOverlayProvider.select(
            (VoiceCallOverlayState state) => state.showsOverlay,
          ),
        );
    final double shift = controlsHidden
        ? voiceCallHiddenControlsShift(context)
        : 0;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: shift),
      duration: voiceGridMoveDuration(context),
      curve: kVoiceGridMoveCurve,
      builder: (BuildContext _, double offset, Widget? child) =>
          Transform.translate(offset: Offset(0, offset), child: child),
      child: RepaintBoundary(child: child),
    );
  }
}
