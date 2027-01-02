import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_bar.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_panel_settings.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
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

class VoiceChannelControlExpandableSheet extends ConsumerStatefulWidget {
  const VoiceChannelControlExpandableSheet({
    required this.parentHeight,
    required this.parentWidth,
    required this.isConnected,
    this.channelId,
    this.connectionId,
    this.positioned = true,
    this.atStart = false,
    super.key,
  });

  final String? channelId;
  final String? connectionId;
  final bool isConnected;
  final double parentHeight;
  final double parentWidth;
  final bool positioned;
  final bool atStart;

  @override
  ConsumerState<VoiceChannelControlExpandableSheet> createState() =>
      _VoiceChannelControlExpandableSheetState();
}

const ScrollPhysics _kVoicePanelScrollPhysics = AlwaysScrollableScrollPhysics(
  parent: ClampingScrollPhysics(),
);

class _VoiceChannelControlExpandableSheetState
    extends ConsumerState<VoiceChannelControlExpandableSheet> {
  late final _PanelScrollController _scrollController = _PanelScrollController(
    onDrag: _dragFromList,
    onDragEnd: _settle,
  );
  late final ValueNotifier<double> _heightNotifier;
  late final ValueNotifier<bool> _isDraggingNotifier;
  double _collapsedHeightCache = 0;
  double _expandedHeightCache = 0;
  bool _canScreenShare = false;
  bool? _dragWasPastCollapsed;
  bool _panelBodyVisible = false;
  double _dragStartHeight = 0;

  @override
  void initState() {
    super.initState();
    _heightNotifier = ValueNotifier<double>(0);
    _isDraggingNotifier = ValueNotifier<bool>(false);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _fitToParent();
    _refreshScreenShareCapability();
  }

  @override
  void didUpdateWidget(VoiceChannelControlExpandableSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.parentHeight != widget.parentHeight ||
        oldWidget.parentWidth != widget.parentWidth) {
      _fitToParent();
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

  void _fitToParent() {
    _collapsedHeightCache = voiceChannelControlMorphingHeaderHeight();
    final double available =
        widget.parentHeight -
        MediaQuery.viewPaddingOf(context).bottom -
        kVoiceControlBarVerticalPadding * 2;
    _expandedHeightCache = math.max(
      _collapsedHeightCache,
      math.min(
        available * _kExpandedSheetHeightFraction,
        available - MediaQuery.paddingOf(context).top,
      ),
    );
    updateExpandableSheetHeight(
      heightNotifier: _heightNotifier,
      nextHeight: _isDraggingNotifier.value
          ? _height.clamp(_collapsedHeightCache, _expandedHeightCache)
          : _panelBodyVisible
          ? _expandedHeightCache
          : _collapsedHeightCache,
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
    if (!shouldShow && _isDraggingNotifier.value) {
      return;
    }
    ref
        .read(voiceCallOverlayProvider.notifier)
        .setSheetExpanded(value: shouldShow);
    if (shouldShow == _panelBodyVisible) {
      return;
    }
    setState(() => _panelBodyVisible = shouldShow);
  }

  void _adjustSheetHeight(double deltaDy) {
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
    if (!_isDraggingNotifier.value) {
      _dragStartHeight = previousHeight;
      _isDraggingNotifier.value = true;
    }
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
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    _adjustSheetHeight(details.delta.dy);
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    _settle(details.primaryVelocity ?? 0);
  }

  bool _dragFromList(double deltaDy) {
    if (deltaDy < 0 && _height >= _expandedHeightCache) {
      return false;
    }
    _adjustSheetHeight(deltaDy);
    return true;
  }

  void _settle(double velocity) {
    if (!_isDraggingNotifier.value) {
      return;
    }
    final double target = expandableSheetSettleHeight(
      startHeight: _dragStartHeight,
      currentHeight: _height,
      velocity: velocity,
      collapsedHeight: _collapsedHeightCache,
      expandedHeight: _expandedHeightCache,
    );
    updateExpandableSheetHeight(
      heightNotifier: _heightNotifier,
      nextHeight: target,
    );
    _isDraggingNotifier.value = false;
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
        widget.parentWidth < _kNarrowVoiceControlBarWidth ||
        voiceChannelControlMorphingCollapsedWidth(
              buttonCount: buttonCount,
              buttonSize: voiceChannelControlCircleSize(
                buttonCount: buttonCount,
              ),
            ) >
            maxBarWidth;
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
              alignment: widget.atStart
                  ? AlignmentDirectional.bottomStart
                  : Alignment.bottomCenter,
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
                    child: ListView(
                      controller: _scrollController,
                      physics: _kVoicePanelScrollPhysics,
                      padding: EdgeInsets.zero,
                      children: <Widget>[
                        VoiceChannelControlPanelSettings(
                          channelId: widget.channelId,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: homeIndicatorInset),
      ],
    );
    if (!widget.positioned) {
      return sheet;
    }
    return Positioned(left: 0, right: 0, bottom: 0, child: sheet);
  }
}

class _PanelScrollController extends ScrollController {
  _PanelScrollController({required this.onDrag, required this.onDragEnd});

  final bool Function(double deltaDy) onDrag;
  final ValueChanged<double> onDragEnd;

  @override
  ScrollPosition createScrollPosition(
    ScrollPhysics physics,
    ScrollContext context,
    ScrollPosition? oldPosition,
  ) => _PanelScrollPosition(
    physics: physics,
    context: context,
    oldPosition: oldPosition,
    onDrag: onDrag,
    onDragEnd: onDragEnd,
  );
}

class _PanelScrollPosition extends ScrollPositionWithSingleContext {
  _PanelScrollPosition({
    required super.physics,
    required super.context,
    required super.oldPosition,
    required this.onDrag,
    required this.onDragEnd,
  });

  final bool Function(double deltaDy) onDrag;
  final ValueChanged<double> onDragEnd;
  bool _movedSheet = false;

  bool get _isAtTop => pixels <= minScrollExtent;

  @override
  void applyUserOffset(double delta) {
    if (_isAtTop && onDrag(delta)) {
      _movedSheet = true;
      return;
    }
    super.applyUserOffset(delta);
  }

  @override
  void goBallistic(double velocity) {
    if (!_movedSheet) {
      super.goBallistic(velocity);
      return;
    }
    _movedSheet = false;
    final bool scrolled = !_isAtTop;
    super.goBallistic(scrolled ? velocity : 0);
    onDragEnd(scrolled ? 0 : -velocity);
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
