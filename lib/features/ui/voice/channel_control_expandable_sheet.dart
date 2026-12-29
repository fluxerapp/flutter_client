import 'dart:ui' show lerpDouble;

import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart' show OrdinalSortKey;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/ui/voice/call_system_ui_sync.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_bar.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_panel_settings.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/call_grid_stage_insets.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/gestures/expandable_sheet_gestures.dart';

const double _kExpandedSheetHeightFraction = 0.88;
const double _kNarrowVoiceControlBarWidth = 360;
const Key kVoiceControlSheetDragHandleKey = Key(
  'voice-control-sheet-drag-handle',
);
const Key kVoiceControlSheetDragHeaderKey = Key(
  'voice-control-sheet-drag-header',
);
const Key kVoiceControlMorphingBarKey = Key('voice-control-morphing-bar');

class VoiceCallMobilePageLayout extends ConsumerWidget {
  const VoiceCallMobilePageLayout({
    required this.channelId,
    required this.child,
    this.topBanner,
    this.persistentControls = false,
    super.key,
  });

  final String? channelId;
  final Widget child;
  final Widget? topBanner;
  final bool persistentControls;

  static const Duration _kOverlayFade = Duration(milliseconds: 240);
  static const Duration _kControlsSlide = Duration(milliseconds: 320);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (
      bool isInVoice,
      bool isConnected,
      String? connectionId,
      String? sessionChannelId,
      String? sessionGuildId,
    ) = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => (
          s.isInVoice,
          s.isConnected,
          s.activeConnectionId,
          s.channelId,
          s.guildId,
        ),
      ),
    );
    if (!isInVoice) {
      return VoiceCallSystemUiSync(child: child);
    }
    final bool showsOverlay =
        persistentControls ||
        ref.watch(
          voiceCallOverlayProvider.select(
            (VoiceCallOverlayState state) => state.showsOverlay,
          ),
        );
    final MediaQueryData mediaQuery = MediaQuery.of(context);
    final Duration overlayFade = mediaQuery.disableAnimations
        ? Duration.zero
        : _kOverlayFade;
    final bool landscape = mediaQuery.orientation == Orientation.landscape;
    final Set<String> watchedScreenShares = ref.watch(
      voiceScreenShareWatchTileProvider,
    );
    final bool screenShareExpanded = resolveVoiceScreenShareExpanded(
      watchedTileIds: watchedScreenShares,
      landscape: landscape,
      prefs: ref.watch(voiceScreenShareFullscreenProvider),
    );
    final bool reserveHandheldControls = voiceCallReserveHandheldControls(
      context,
      showsOverlay: showsOverlay,
      screenShareExpanded: screenShareExpanded,
    );
    final EdgeInsets gridStageInsets = voiceCallGridStageInsets(
      context,
      screenShareExpanded: screenShareExpanded,
      reserveHandheldControls: reserveHandheldControls,
    );
    return VoiceScreenShareOverlaySync(
      child: VoiceCallSystemUiSync(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return Stack(
              fit: StackFit.expand,
              children: <Widget>[
                MediaQuery(
                  data: mediaQuery.copyWith(padding: gridStageInsets),
                  child: Semantics(
                    container: true,
                    sortKey: const OrdinalSortKey(1),
                    child: child,
                  ),
                ),
                if (!persistentControls)
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 0,
                    height: 88,
                    child: IgnorePointer(
                      child: AnimatedOpacity(
                        duration: overlayFade,
                        opacity: showsOverlay ? 1 : 0,
                        child: const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: <Color>[
                                Color(0x99000000),
                                Color(0x00000000),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                if (!persistentControls)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: 140,
                    child: IgnorePointer(
                      child: AnimatedOpacity(
                        duration: overlayFade,
                        opacity: showsOverlay ? 1 : 0,
                        child: const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: <Color>[
                                Color(0x99000000),
                                Color(0x00000000),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                if (topBanner != null)
                  Positioned(
                    top: context.layout.headerHeight + context.layout.s4,
                    left: 0,
                    right: 0,
                    child: topBanner!,
                  ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: AnimatedSlide(
                    duration: mediaQuery.disableAnimations
                        ? Duration.zero
                        : _kControlsSlide,
                    curve: Curves.easeOutCubic,
                    offset: showsOverlay ? Offset.zero : const Offset(0, 1.2),
                    child: AnimatedOpacity(
                      duration: overlayFade,
                      opacity: showsOverlay ? 1 : 0,
                      child: IgnorePointer(
                        ignoring: !showsOverlay,
                        child: Semantics(
                          container: true,
                          sortKey: const OrdinalSortKey(0),
                          child: VoiceChannelControlExpandableSheet(
                            channelId: channelId ?? sessionChannelId,
                            isConnected: isConnected,
                            connectionId: connectionId,
                            parentHeight: constraints.maxHeight,
                            parentWidth: constraints.maxWidth,
                            positioned: false,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class VoiceScreenShareOverlaySync extends ConsumerStatefulWidget {
  const VoiceScreenShareOverlaySync({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<VoiceScreenShareOverlaySync> createState() =>
      _VoiceScreenShareOverlaySyncState();
}

class _VoiceScreenShareOverlaySyncState
    extends ConsumerState<VoiceScreenShareOverlaySync> {
  bool _wasExpanded = false;

  @override
  Widget build(BuildContext context) {
    final bool expanded = resolveVoiceScreenShareExpanded(
      watchedTileIds: ref.watch(voiceScreenShareWatchTileProvider),
      landscape: MediaQuery.orientationOf(context) == Orientation.landscape,
      prefs: ref.watch(voiceScreenShareFullscreenProvider),
    );
    if (expanded != _wasExpanded) {
      final bool entered = expanded;
      _wasExpanded = expanded;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        final VoiceCallOverlay overlay = ref.read(
          voiceCallOverlayProvider.notifier,
        );
        if (entered) {
          overlay.hide();
        } else {
          overlay.reveal();
        }
      });
    }
    return widget.child;
  }
}

class VoiceChannelControlExpandableSheet extends ConsumerStatefulWidget {
  const VoiceChannelControlExpandableSheet({
    required this.parentHeight,
    required this.parentWidth,
    required this.isConnected,
    this.channelId,
    this.connectionId,
    this.positioned = true,
    super.key,
  });

  final String? channelId;
  final String? connectionId;
  final bool isConnected;
  final double parentHeight;
  final double parentWidth;
  final bool positioned;

  @override
  ConsumerState<VoiceChannelControlExpandableSheet> createState() =>
      _VoiceChannelControlExpandableSheetState();
}

const ScrollPhysics _kVoicePanelScrollPhysics = AlwaysScrollableScrollPhysics(
  parent: ClampingScrollPhysics(),
);
const ScrollPhysics _kVoicePanelHiddenScrollPhysics =
    NeverScrollableScrollPhysics();

class _VoiceChannelControlExpandableSheetState
    extends ConsumerState<VoiceChannelControlExpandableSheet> {
  final ScrollController _scrollController = ScrollController();
  final VelocityTracker _headerVelocityTracker = VelocityTracker.withKind(
    PointerDeviceKind.touch,
  );
  late final ValueNotifier<double> _heightNotifier;
  late final ValueNotifier<bool> _isDraggingNotifier;
  double _collapsedHeightCache = 0;
  double _expandedHeightCache = 0;
  bool _canScreenShare = false;
  bool? _dragWasPastCollapsed;
  bool _initialized = false;
  bool _panelBodyVisible = false;
  int _lastDragDirection = 0;

  @override
  void initState() {
    super.initState();
    _heightNotifier = ValueNotifier<double>(0);
    _isDraggingNotifier = ValueNotifier<bool>(false);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _refreshLayoutMetrics();
    _refreshScreenShareCapability();
    if (!_initialized) {
      updateExpandableSheetHeight(
        heightNotifier: _heightNotifier,
        nextHeight: _collapsedHeightCache,
      );
      _initialized = true;
    }
  }

  @override
  void didUpdateWidget(VoiceChannelControlExpandableSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.parentHeight != widget.parentHeight ||
        oldWidget.parentWidth != widget.parentWidth) {
      _refreshLayoutMetrics();
      final double clamped = _heightNotifier.value.clamp(
        _collapsedHeightCache,
        _expandedHeightCache,
      );
      if (clamped != _heightNotifier.value) {
        updateExpandableSheetHeight(
          heightNotifier: _heightNotifier,
          nextHeight: clamped,
        );
        _syncPanelBodyVisibility(clamped);
      }
    }
  }

  @override
  void dispose() {
    _isDraggingNotifier.dispose();
    _heightNotifier.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  double get _height => _heightNotifier.value;

  void _refreshLayoutMetrics() {
    _collapsedHeightCache = voiceChannelControlMorphingHeaderHeight();
    final double bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    const double outerPadding = kVoiceControlBarVerticalPadding * 2;
    final double available = widget.parentHeight - bottomInset - outerPadding;
    _expandedHeightCache = (available * _kExpandedSheetHeightFraction).clamp(
      _collapsedHeightCache,
      available,
    );
  }

  void _refreshScreenShareCapability() {
    final bool value = ref
        .read(screenShareCapabilityProvider)
        .maybeWhen(data: (bool canShare) => canShare, orElse: () => false);
    if (value != _canScreenShare) {
      _canScreenShare = value;
    }
  }

  double _expansionFor(double height) {
    if (_expandedHeightCache <= _collapsedHeightCache) {
      return 0;
    }
    return ((height - _collapsedHeightCache) /
            (_expandedHeightCache - _collapsedHeightCache))
        .clamp(0.0, 1.0);
  }

  void _syncPanelBodyVisibility(double height) {
    final bool shouldShow = expandableSheetIsPastCollapsedHeight(
      currentHeight: height,
      collapsedHeight: _collapsedHeightCache,
    );
    ref
        .read(voiceCallOverlayProvider.notifier)
        .setSheetExpanded(value: shouldShow);
    if (shouldShow == _panelBodyVisible) {
      return;
    }
    setState(() => _panelBodyVisible = shouldShow);
  }

  void _adjustSheetHeight(double deltaDy) {
    if (deltaDy != 0) {
      _lastDragDirection = deltaDy > 0 ? 1 : -1;
    }
    final double collapsed = _collapsedHeightCache;
    final double expanded = _expandedHeightCache;
    final double previousHeight = _height;
    final double nextHeight = (previousHeight - deltaDy).clamp(
      collapsed,
      expanded,
    );
    if (nextHeight == previousHeight && _isDraggingNotifier.value) {
      return;
    }
    _isDraggingNotifier.value = true;
    updateExpandableSheetHeight(
      heightNotifier: _heightNotifier,
      nextHeight: nextHeight,
    );
    _syncPanelBodyVisibility(nextHeight);
    _dragWasPastCollapsed = updateExpandableSheetDragHaptic(
      wasPastCollapsed: _dragWasPastCollapsed,
      previousHeight: previousHeight,
      currentHeight: nextHeight,
      collapsedHeight: collapsed,
    );
  }

  void _resetDragHaptics() {
    _dragWasPastCollapsed = null;
  }

  void _onVerticalDragStart(DragStartDetails details) {
    ref.read(voiceCallOverlayProvider.notifier).reveal();
    _headerVelocityTracker.addPosition(
      details.sourceTimeStamp ?? Duration.zero,
      details.globalPosition,
    );
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    _headerVelocityTracker.addPosition(
      details.sourceTimeStamp ?? Duration.zero,
      details.globalPosition,
    );
    _adjustSheetHeight(details.delta.dy);
  }

  double _resolveHeaderDragVelocity(DragEndDetails details) {
    final double? primary = details.primaryVelocity;
    if (primary != null && primary != 0 && _lastDragDirection != 0) {
      return primary.abs() * _lastDragDirection;
    }
    final double trackedVelocity = _headerVelocityTracker
        .getVelocity()
        .pixelsPerSecond
        .dy;
    if (trackedVelocity != 0) {
      return trackedVelocity;
    }
    final double velocityY = details.velocity.pixelsPerSecond.dy;
    if (velocityY != 0) {
      return velocityY;
    }
    return primary ?? 0;
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    final double collapsed = _collapsedHeightCache;
    final double expanded = _expandedHeightCache;
    final double velocity = _resolveHeaderDragVelocity(details);
    final double target = expandableSheetBinarySnapHeight(
      currentHeight: _height,
      velocity: velocity,
      collapsedHeight: collapsed,
      expandedHeight: expanded,
    );
    updateExpandableSheetHeight(
      heightNotifier: _heightNotifier,
      nextHeight: target,
    );
    _isDraggingNotifier.value = false;
    _lastDragDirection = 0;
    setState(() {
      _panelBodyVisible = expandableSheetIsPastCollapsedHeight(
        currentHeight: target,
        collapsedHeight: collapsed,
      );
    });
    _syncPanelBodyVisibility(target);
    _resetDragHaptics();
  }

  void _toggleSheetFromSemantics() {
    final double target = _panelBodyVisible
        ? _collapsedHeightCache
        : _expandedHeightCache;
    if (!_panelBodyVisible) {
      ref.read(voiceCallOverlayProvider.notifier).reveal();
    }
    updateExpandableSheetHeight(
      heightNotifier: _heightNotifier,
      nextHeight: target,
    );
    _syncPanelBodyVisibility(target);
  }

  bool _isPanelListAtTop() {
    return !_scrollController.hasClients || _scrollController.offset <= 0;
  }

  void _onPanelPointerMove(PointerMoveEvent event) {
    if (!_panelBodyVisible || !_isPanelListAtTop()) {
      return;
    }
    if (event.delta.dy > 0) {
      _adjustSheetHeight(event.delta.dy);
    }
  }

  void _onPanelPointerEnd(PointerEvent event) {
    if (!_isDraggingNotifier.value) {
      return;
    }
    _onVerticalDragEnd(DragEndDetails());
  }

  @override
  Widget build(BuildContext context) {
    if (widget.parentHeight <= 0 || widget.parentWidth <= 0) {
      return const SizedBox.shrink();
    }
    ref.listen(screenShareCapabilityProvider, (
      AsyncValue<bool>? previous,
      AsyncValue<bool> next,
    ) {
      final bool value = next.maybeWhen(
        data: (bool canShare) => canShare,
        orElse: () => false,
      );
      if (value != _canScreenShare && mounted) {
        setState(() => _canScreenShare = value);
      }
    });
    final double maxBarWidth = widget.parentWidth - 16;
    final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
    final StageRole? stageRole = stage == null
        ? null
        : ref.watch(stageSelfRoleProvider(stage.guildId, stage.channelId));
    final int buttonCount = voiceChannelControlButtonCount(
      canScreenShare: _canScreenShare,
      hasSoundboard: ref.watch(soundboardCallProvider) != null,
      stageRole: stageRole,
      canManageSpeakers:
          stage != null &&
          ref.watch(
            stagePermissionsProvider(
              stage.channelId,
            ).select((StagePermissions p) => p.canManageSpeakers),
          ),
    );
    final bool useNarrowControls =
        widget.parentWidth < _kNarrowVoiceControlBarWidth;
    final double collapsedWidth = voiceChannelControlMorphingCollapsedWidth(
      buttonCount: buttonCount,
      buttonSize: voiceChannelControlCircleSize(
        buttonCount: buttonCount,
        narrow: useNarrowControls,
      ),
    ).clamp(0, maxBarWidth);
    final double collapsedBarInnerWidth =
        collapsedWidth - (kVoiceControlMorphingBarBorderWidth * 2);
    final double expandedBarInnerWidth =
        maxBarWidth - (kVoiceControlMorphingBarBorderWidth * 2);
    final double homeIndicatorInset = MediaQuery.viewPaddingOf(context).bottom;
    final Widget sheet = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        SafeArea(
          top: false,
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: kVoiceControlBarVerticalPadding,
            ),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  boxShadow: kVoiceControlFloatingBarShadow,
                ),
                child: ExpandableSheetHeightBuilder(
                  heightNotifier: _heightNotifier,
                  isDraggingNotifier: _isDraggingNotifier,
                  sizeBuilder:
                      (
                        BuildContext context,
                        double height, {
                        required bool isDragging,
                        required Widget child,
                      }) {
                        final double expansion = _expansionFor(height);
                        final double barWidth =
                            lerpDouble(
                              collapsedWidth,
                              maxBarWidth,
                              expansion,
                            ) ??
                            maxBarWidth;
                        final double barRadius =
                            voiceChannelControlMorphingBarRadius(expansion);
                        final BorderRadius borderRadius = BorderRadius.circular(
                          barRadius,
                        );
                        return TickerMode(
                          enabled: !isDragging,
                          child: KeyedSubtree(
                            key: kVoiceControlMorphingBarKey,
                            child: expandableSheetAnimatedSize(
                              context: context,
                              isDragging: isDragging,
                              width: barWidth,
                              height: height,
                              child: DecoratedBox(
                                decoration:
                                    voiceChannelControlMorphingSurfaceDecoration(
                                      context,
                                      borderRadius: borderRadius,
                                    ),
                                child: ClipRRect(
                                  borderRadius: borderRadius,
                                  child: LayoutBuilder(
                                    builder:
                                        (
                                          BuildContext context,
                                          BoxConstraints constraints,
                                        ) {
                                          final double measuredBarInnerWidth =
                                              constraints.maxWidth -
                                              (kVoiceControlMorphingBarBorderWidth *
                                                  2);
                                          final double widthExpansion =
                                              voiceChannelControlMorphingWidthExpansion(
                                                barInnerWidth:
                                                    measuredBarInnerWidth,
                                                collapsedBarInnerWidth:
                                                    collapsedBarInnerWidth,
                                                expandedBarInnerWidth:
                                                    expandedBarInnerWidth,
                                              );
                                          return Column(
                                            mainAxisSize: _panelBodyVisible
                                                ? MainAxisSize.max
                                                : MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.stretch,
                                            children: <Widget>[
                                              ExpandableSheetDragTarget(
                                                key:
                                                    kVoiceControlSheetDragHeaderKey,
                                                onVerticalDragStart:
                                                    _onVerticalDragStart,
                                                onVerticalDragUpdate:
                                                    _onVerticalDragUpdate,
                                                onVerticalDragEnd:
                                                    _onVerticalDragEnd,
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment
                                                          .stretch,
                                                  children: <Widget>[
                                                    VoiceChannelControlSheetDragHandle(
                                                      key:
                                                          kVoiceControlSheetDragHandleKey,
                                                      expanded:
                                                          _panelBodyVisible,
                                                      onToggle:
                                                          _toggleSheetFromSemantics,
                                                    ),
                                                    ClipRect(
                                                      child: VoiceChannelControlBarContent(
                                                        connectionId:
                                                            widget.connectionId,
                                                        isConnected:
                                                            widget.isConnected,
                                                        style:
                                                            VoiceChannelControlBarStyle
                                                                .embedded,
                                                        barInnerWidth:
                                                            measuredBarInnerWidth,
                                                        expansion:
                                                            widthExpansion,
                                                        canScreenShare:
                                                            _canScreenShare,
                                                        useCompactControls:
                                                            useNarrowControls,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              if (_panelBodyVisible)
                                                Expanded(child: child),
                                            ],
                                          );
                                        },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                  child: RepaintBoundary(
                    child: _VoiceControlPanelSettingsBody(
                      scrollController: _scrollController,
                      channelId: widget.channelId,
                      panelBodyVisible: _panelBodyVisible,
                      onPointerMove: _onPanelPointerMove,
                      onPointerEnd: _onPanelPointerEnd,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (homeIndicatorInset > 0)
          ColoredBox(
            color: context.colors.chatBackground,
            child: SizedBox(height: homeIndicatorInset),
          ),
      ],
    );
    if (!widget.positioned) {
      return sheet;
    }
    return Positioned(left: 0, right: 0, bottom: 0, child: sheet);
  }
}

class _VoiceControlPanelSettingsBody extends StatelessWidget {
  const _VoiceControlPanelSettingsBody({
    required this.scrollController,
    required this.channelId,
    required this.panelBodyVisible,
    required this.onPointerMove,
    required this.onPointerEnd,
  });

  final ScrollController scrollController;
  final String? channelId;
  final bool panelBodyVisible;
  final void Function(PointerMoveEvent event) onPointerMove;
  final void Function(PointerEvent event) onPointerEnd;

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerMove: onPointerMove,
      onPointerUp: onPointerEnd,
      onPointerCancel: onPointerEnd,
      child: ListView(
        controller: scrollController,
        physics: panelBodyVisible
            ? _kVoicePanelScrollPhysics
            : _kVoicePanelHiddenScrollPhysics,
        padding: EdgeInsets.zero,
        children: <Widget>[
          VoiceChannelControlPanelSettings(channelId: channelId),
        ],
      ),
    );
  }
}

class VoiceChannelControlSheetDragHandle extends StatelessWidget {
  const VoiceChannelControlSheetDragHandle({
    this.expanded = false,
    this.onToggle,
    super.key,
  });

  final bool expanded;
  final VoidCallback? onToggle;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      expanded: onToggle == null ? null : expanded,
      label: FluxerLocalizations.of(context).voiceCallControlsSheetLabel,
      onTap: onToggle,
      onDismiss: expanded ? onToggle : null,
      child: SizedBox(
        height: kVoiceControlSheetHandleHeight,
        width: double.infinity,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: context.colors.backgroundModifierAccent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      ),
    );
  }
}
