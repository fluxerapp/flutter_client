import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/physics.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/providers/screen_reader_active_provider.dart';
import 'package:fluxer_app/features/accessibility/providers/semantics_enabled_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/providers/layout/sidebar_width_provider.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/domain/pip_resize_edge.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/pip/context_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/pip/pip_desktop.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/pip/pip_video.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/pip/resize_handles.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/pip/stream_controls.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/pending_incoming_calls_provider.dart';
import 'package:fluxer_app/features/voice/providers/pip_providers.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/pip/phone_call_layout.dart';
import 'package:fluxer_app/features/voice/utils/pip/pip_morph.dart';
import 'package:fluxer_app/features/voice/utils/pip/pip_snap.dart';
import 'package:fluxer_app/features/voice/utils/pip/pip_visibility.dart';
import 'package:fluxer_app/features/voice/utils/pip/stage_pip_tile.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';

const Key kVoiceInAppPipKey = Key('voice-in-app-pip');

class VoicePipLayer extends ConsumerStatefulWidget {
  const VoicePipLayer({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<VoicePipLayer> createState() => _VoicePipLayerState();
}

class _VoicePipLayerState extends ConsumerState<VoicePipLayer>
    with TickerProviderStateMixin {
  static const SpringDescription _kSnapSpring = SpringDescription(
    mass: 0.9,
    stiffness: 150,
    damping: 18,
  );

  late final AnimationController _moveController;
  late final AnimationController _morphController;
  late final AnimationController _settleController;
  late final CurvedAnimation _morphT;
  late final ValueNotifier<int> _paintTick;
  late final Listenable _flightTick;
  Tween<Offset>? _moveTween;
  Offset? _visualOrigin;
  var _dragging = false;
  Offset? _dragOrigin;
  var _playedMoveHaptic = false;
  var _wasOnCall = false;
  Rect? _lastSlotRect;
  VoicePipHeroFlight? _flight;
  VoicePipOverlayPhase _phase = VoicePipOverlayPhase.hidden;
  Rect? _frozenPipRect;
  var _expandWaitFrames = 0;
  var _holdCollapseAtFullscreen = false;
  Size? _pipCardSize;
  var _desktop = false;
  double? _resizeWidth;
  double _resizeStartWidth = 0;
  Offset _resizeStartOrigin = Offset.zero;
  var _resizing = false;
  final ValueNotifier<bool> _pipHovered = ValueNotifier<bool>(false);
  final GlobalKey _featuredVideoKey = GlobalKey(
    debugLabel: 'voice-pip-featured-video',
  );

  @override
  void initState() {
    super.initState();
    _moveController = AnimationController.unbounded(vsync: this)
      ..addListener(_onMoveTick)
      ..addStatusListener((AnimationStatus status) {
        if (status != AnimationStatus.completed) {
          return;
        }
        final Offset? end = _moveTween?.end;
        if (end == null) {
          return;
        }
        _visualOrigin = end;
        _markPaint();
      });
    _morphController =
        AnimationController(
          vsync: this,
          duration: kVoiceCallPhoneTransitionDuration,
        )..addStatusListener((AnimationStatus status) {
          if (status == AnimationStatus.completed &&
              _phase == VoicePipOverlayPhase.expanding) {
            _morphController.duration = kVoiceCallPhoneTransitionDuration;
            _onMorphArrivedExpanded();
          } else if (status == AnimationStatus.dismissed &&
              _phase == VoicePipOverlayPhase.collapsing) {
            _morphController.duration = kVoiceCallPhoneTransitionDuration;
            _onMorphArrivedCollapsed();
          }
        });
    _morphT = CurvedAnimation(
      parent: _morphController,
      curve: Curves.fastOutSlowIn,
      reverseCurve: Curves.fastOutSlowIn.flipped,
    );
    _morphController.addListener(_onMorphTick);
    _settleController = AnimationController(
      vsync: this,
      duration: kVoicePipSettleDuration,
    );
    _paintTick = ValueNotifier<int>(0);
    _flightTick = Listenable.merge(<Listenable>[
      _morphController,
      _settleController,
      _paintTick,
    ]);
  }

  @override
  void dispose() {
    _moveController.dispose();
    _morphT.dispose();
    _settleController.dispose();
    _morphController.dispose();
    _paintTick.dispose();
    _pipHovered.dispose();
    super.dispose();
  }

  void _onMorphTick() {
    _maybeFollowExpandSlot();
  }

  void _markPaint() {
    _paintTick.value++;
  }

  void _onMoveTick() {
    final Tween<Offset>? tween = _moveTween;
    if (tween == null) {
      return;
    }
    _visualOrigin = tween.transform(_moveController.value);
    _markPaint();
  }

  void _stopMove() {
    _moveController.stop();
    _moveTween = null;
  }

  void _setPhase(VoicePipOverlayPhase phase) {
    _phase = phase;
    ref.read(voicePipOverlayPhaseProvider.notifier).setPhase(phase);
  }

  Rect? _slotRect() => voicePipSlotRectOf(context);

  EdgeInsets _safeInsets(BuildContext context) {
    final EdgeInsets padding = MediaQuery.paddingOf(context);
    if (_desktop) {
      return EdgeInsets.only(top: padding.top);
    }
    final FluxerLayoutTheme layout = context.layout;
    double bottom = padding.bottom;
    double left = padding.left;
    final double top = padding.top;
    final double right = padding.right;
    if (isMobileLayout(context)) {
      bottom += layout.mobileBottomNavHeight + 1;
    } else {
      left +=
          layout.guildListWidth +
          watchResolvedShellChannelSidebarWidth(ref, context);
      bottom += layout.userAreaHeight;
    }
    return EdgeInsets.fromLTRB(left, top, right, bottom);
  }

  bool _hasStreamControls(String? tileId, Set<String> watchedTileIds) =>
      !_desktop && watchedTileIds.contains(tileId);

  Rect _safeRect(Size viewport, {required bool hasControls}) {
    final Rect safe = voicePipSafeRect(
      viewport: viewport,
      insets: _safeInsets(context),
      margin: _desktop ? kVoicePipDesktopEdgeMargin : kVoicePipEdgeMargin,
    );
    if (!hasControls) {
      return safe;
    }
    return Rect.fromLTRB(
      safe.left,
      safe.top,
      safe.right,
      math.max(safe.top, safe.bottom - VoicePipStreamControls.kHeight),
    );
  }

  void _animateOriginTo(Offset target, {Offset velocity = Offset.zero}) {
    final Offset start = _visualOrigin ?? target;
    final Offset delta = target - start;
    final double distance = delta.distance;
    if (distance < 0.5) {
      _visualOrigin = target;
      _markPaint();
      return;
    }
    if (MediaQuery.disableAnimationsOf(context)) {
      _stopMove();
      _visualOrigin = target;
      _markPaint();
      return;
    }
    _moveTween = Tween<Offset>(begin: start, end: target);
    final double along =
        (velocity.dx * delta.dx + velocity.dy * delta.dy) / distance;
    final double unitVelocity = (along / distance).clamp(-3.2, 3.2);
    _moveController.animateWith(
      SpringSimulation(_kSnapSpring, 0, 1, unitVelocity),
    );
  }

  Rect _expandTarget({Size? pipSize}) {
    return _slotRect() ??
        _lastSlotRect ??
        voicePipFallbackExpandRect(
          viewport: MediaQuery.sizeOf(context),
          padding: MediaQuery.paddingOf(context),
          pipSize: pipSize,
        );
  }

  void _maybeFollowExpandSlot() {
    if (_phase != VoicePipOverlayPhase.expanding &&
        _phase != VoicePipOverlayPhase.settling) {
      return;
    }
    final Rect? slot = _slotRect();
    if (slot == null) {
      return;
    }
    _lastSlotRect = slot;
    final VoicePipHeroFlight? flight = _flight;
    if (flight == null) {
      return;
    }
    final double t = _phase == VoicePipOverlayPhase.settling
        ? 1
        : _morphT.value;
    if (flight.retarget(newEnd: slot, t: t)) {
      _markPaint();
    }
  }

  void _scheduleExpandFlight() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _phase != VoicePipOverlayPhase.expanding) {
        return;
      }
      _tryStartExpandFlight();
    });
  }

  void _tryStartExpandFlight() {
    final Rect pip =
        _frozenPipRect ??
        _currentPipRect(
          featuredTileId: ref.read(voicePipFeaturedTileIdProvider),
        );
    final Rect? slot = _slotRect();
    if (slot != null) {
      _lastSlotRect = slot;
      _flight = VoicePipHeroFlight(begin: pip, end: slot);
      _startExpandAnimation();
      _markPaint();
      return;
    }
    _expandWaitFrames++;
    if (_expandWaitFrames >= 4 && _lastSlotRect != null) {
      _flight = VoicePipHeroFlight(begin: pip, end: _lastSlotRect!);
      _startExpandAnimation();
      _markPaint();
      return;
    }
    if (_expandWaitFrames >= 8) {
      _flight = VoicePipHeroFlight(
        begin: pip,
        end: _expandTarget(pipSize: pip.size),
      );
      _startExpandAnimation();
      _markPaint();
      return;
    }
    _scheduleExpandFlight();
  }

  void _startExpandAnimation() {
    if (_morphController.isAnimating || _morphController.value > 0) {
      return;
    }
    _morphController.duration = kVoiceCallPhoneTransitionDuration;
    _morphController.forward(from: 0);
  }

  void _resetSettle() {
    _settleController
      ..stop()
      ..value = 0;
  }

  void _armCollapse({required Rect pipRect}) {
    if (_phase == VoicePipOverlayPhase.collapsing ||
        _phase == VoicePipOverlayPhase.pip) {
      return;
    }
    _stopMove();
    _frozenPipRect = pipRect;
    _pipCardSize = pipRect.size;
    final Rect fromSlot =
        _lastSlotRect ?? _slotRect() ?? _expandTarget(pipSize: pipRect.size);
    _flight = VoicePipHeroFlight(begin: pipRect, end: fromSlot);
    _phase = VoicePipOverlayPhase.collapsing;
    _holdCollapseAtFullscreen = true;
  }

  void _startArmedCollapse() {
    if (!mounted || _phase != VoicePipOverlayPhase.collapsing) {
      return;
    }
    _resetSettle();
    final double from = _morphController.value == 0
        ? 1
        : _morphController.value;
    _morphController
      ..stop()
      ..duration = kVoiceCallPhoneTransitionDuration
      ..value = from;
    _holdCollapseAtFullscreen = false;
    _setPhase(VoicePipOverlayPhase.collapsing);
    _morphController.reverse(from: from);
  }

  void _beginExpand({required Rect pipRect}) {
    if (_phase == VoicePipOverlayPhase.expanding) {
      return;
    }
    _holdCollapseAtFullscreen = false;
    armVoicePipSkipPhoneEnter();
    _resetSettle();
    _stopMove();
    _frozenPipRect = pipRect;
    _pipCardSize = pipRect.size;
    _expandWaitFrames = 0;
    _flight = VoicePipHeroFlight(begin: pipRect, end: pipRect);
    _setPhase(VoicePipOverlayPhase.expanding);
    _morphController
      ..stop()
      ..value = 0;
    _markPaint();
    _scheduleExpandFlight();
  }

  void _returnToCall({required String? featuredTileId}) {
    switch (_phase) {
      case VoicePipOverlayPhase.pip:
        _beginExpand(pipRect: _currentPipRect(featuredTileId: featuredTileId));
      case VoicePipOverlayPhase.collapsing when _holdCollapseAtFullscreen:
        _hideOverlay();
      case VoicePipOverlayPhase.collapsing:
        _reverseCollapse();
      case VoicePipOverlayPhase.hidden ||
          VoicePipOverlayPhase.expanding ||
          VoicePipOverlayPhase.settling:
        break;
    }
  }

  void _reverseCollapse() {
    armVoicePipSkipPhoneEnter();
    _resetSettle();
    _stopMove();
    _expandWaitFrames = 0;
    _setPhase(VoicePipOverlayPhase.expanding);
    _morphController
      ..stop()
      ..duration = kVoiceCallPhoneTransitionDuration
      ..forward();
    _maybeFollowExpandSlot();
    _markPaint();
  }

  void _onMorphArrivedExpanded() {
    if (!mounted || _phase != VoicePipOverlayPhase.expanding) {
      return;
    }
    takeVoicePipSkipPhoneEnter();
    _lastSlotRect = _slotRect() ?? _flight?.end ?? _lastSlotRect;
    _frozenPipRect = null;
    _setPhase(VoicePipOverlayPhase.settling);
    _markPaint();
    unawaited(
      _settleController.forward(from: 0).whenComplete(_onSettleFinished),
    );
  }

  void _onSettleFinished() {
    if (!mounted || _phase != VoicePipOverlayPhase.settling) {
      return;
    }
    _lastSlotRect = _slotRect() ?? _flight?.end ?? _lastSlotRect;
    _flight = null;
    _setPhase(VoicePipOverlayPhase.hidden);
  }

  void _onMorphArrivedCollapsed() {
    if (!mounted) {
      return;
    }
    takeVoicePipSkipPhoneEnter();
    final Rect? landed = _flight?.rectAt(0) ?? _frozenPipRect;
    if (landed != null) {
      _visualOrigin = landed.topLeft;
      _pipCardSize = landed.size;
    }
    _flight = null;
    _frozenPipRect = null;
    _holdCollapseAtFullscreen = false;
    _setPhase(VoicePipOverlayPhase.pip);
    _markPaint();
  }

  void _hideOverlay() {
    _morphController.stop();
    _resetSettle();
    takeVoicePipSkipPhoneEnter();
    _flight = null;
    _frozenPipRect = null;
    _pipCardSize = null;
    _holdCollapseAtFullscreen = false;
    _setPhase(VoicePipOverlayPhase.hidden);
    _markPaint();
  }

  Widget _flightVideo({
    required Widget video,
    required double t,
    bool dragging = false,
    bool fadeOut = false,
  }) {
    final double decoration = voicePipDecorationOpacity(t);
    final Widget faded = Opacity(
      opacity: fadeOut ? decoration : 1,
      child: video,
    );
    final double radius = voicePipMorphRadius(t);
    final double lift = dragging ? 1 : decoration;
    if (_desktop) {
      return IgnorePointer(
        child: KeyedSubtree(
          key: _featuredVideoKey,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: const Color(0xFF1C1C1E),
              borderRadius: BorderRadius.circular(kVoicePipDesktopRadius),
              boxShadow: decoration <= 0.01
                  ? const <BoxShadow>[]
                  : <BoxShadow>[
                      BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, 0.4 * decoration),
                        offset: Offset(0, 8 * decoration),
                        blurRadius: 32 * decoration,
                      ),
                      BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, 0.2 * decoration),
                        offset: Offset(0, 2 * decoration),
                        blurRadius: 8 * decoration,
                      ),
                    ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(kVoicePipDesktopRadius),
              child: faded,
            ),
          ),
        ),
      );
    }
    final Widget scaled = AnimatedScale(
      key: _featuredVideoKey,
      scale: dragging ? 1.04 : 1,
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(radius),
        clipBehavior: Clip.antiAlias,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            boxShadow: lift <= 0.01
                ? const <BoxShadow>[]
                : <BoxShadow>[
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: (dragging ? 0.45 : 0.28) * lift,
                      ),
                      blurRadius: (dragging ? 22 : 16) * lift,
                      offset: Offset(0, (dragging ? 10 : 8) * lift),
                    ),
                  ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(radius),
            child: faded,
          ),
        ),
      ),
    );
    return IgnorePointer(child: scaled);
  }

  Widget _buildPip({
    required BuildContext context,
    required String tileId,
    required Widget video,
    required bool hasVideo,
    required Offset? storedOrigin,
    required bool screenReaderActive,
  }) {
    final ({String identity, VoiceParticipantTileSource source})? parsed =
        parseVoiceParticipantTileId(tileId);
    final bool isScreen =
        parsed?.source == VoiceParticipantTileSource.screenShare;
    final Size viewport = MediaQuery.sizeOf(context);
    final Size measured = _desktop
        ? voicePipDesktopCardSize(
            viewport,
            width: _resizeWidth ?? ref.read(voicePipDesktopWidthProvider),
          )
        : voicePipCardSize(
            viewport: viewport,
            isScreenShare: isScreen,
            hasVideo: hasVideo,
          );
    final Size card =
        !_desktop && _phase == VoicePipOverlayPhase.pip && _pipCardSize != null
        ? _pipCardSize!
        : measured;
    final bool hasControls = _hasStreamControls(
      tileId,
      ref.watch(voiceScreenShareWatchTileProvider),
    );
    final Rect safe = _safeRect(viewport, hasControls: hasControls);
    final Offset stored =
        storedOrigin ?? voicePipDefaultOrigin(safeRect: safe, cardSize: card);
    final Offset origin = voicePipClampOrigin(
      origin: _dragging ? (_dragOrigin ?? stored) : (_visualOrigin ?? stored),
      cardSize: card,
      safeRect: safe,
    );
    final Rect pipRect = origin & card;
    if (voicePipIsInFlight(_phase)) {
      final VoicePipHeroFlight flight =
          _flight ??
          VoicePipHeroFlight(
            begin: pipRect,
            end: _expandTarget(pipSize: pipRect.size),
          );
      final double t = _phase == VoicePipOverlayPhase.settling
          ? 1
          : (_holdCollapseAtFullscreen ? 1 : _morphT.value);
      final Rect? slot = _slotRect() ?? _lastSlotRect;
      final Rect liveRect = switch (_phase) {
        VoicePipOverlayPhase.settling => slot ?? flight.end,
        VoicePipOverlayPhase.collapsing => voicePipFlightRect(
          flight: flight,
          t: t,
          snapToSlot: false,
        ),
        _ => voicePipFlightRect(flight: flight, t: t, slot: slot),
      };
      return Positioned.fromRect(
        rect: liveRect,
        child: KeyedSubtree(
          key: kVoicePipFlightKey,
          child: _flightVideo(
            video: video,
            t: t,
            fadeOut: voiceStagePipChannelId(tileId) != null,
          ),
        ),
      );
    }
    void expandFromPip() {
      navigateToActiveVoiceSession(
        context,
        voice: ref.read(voiceSessionProvider),
      );
      _beginExpand(pipRect: pipRect);
    }

    void resizeStart() {
      _stopMove();
      _resizing = true;
      _resizeStartWidth = card.width;
      _resizeStartOrigin = origin;
      _resizeWidth = card.width;
      _visualOrigin = origin;
    }

    void resizeUpdate(VoicePipResizeEdge edge, Offset delta) {
      if (!_resizing) {
        return;
      }
      final ({double width, Offset origin}) next = voicePipDesktopResize(
        edge: edge,
        startWidth: _resizeStartWidth,
        startOrigin: _resizeStartOrigin,
        delta: delta,
        viewport: viewport,
      );
      _resizeWidth = next.width;
      _visualOrigin = voicePipClampOrigin(
        origin: next.origin,
        cardSize: Size(next.width, next.width / kVoicePipDesktopAspectRatio),
        safeRect: safe,
      );
      _markPaint();
    }

    void resizeEnd() {
      if (!_resizing) {
        return;
      }
      _resizing = false;
      final Size size = voicePipDesktopCardSize(
        viewport,
        width: _resizeWidth ?? card.width,
      );
      final Offset release = voicePipSnapToNearestCorner(
        origin: _visualOrigin ?? origin,
        cardSize: size,
        safeRect: safe,
      );
      ref.read(voicePipDesktopWidthProvider.notifier).setWidth(size.width);
      ref.read(voicePipPlacementProvider.notifier).setOffset(release);
      _resizeWidth = null;
      _markPaint();
      _animateOriginTo(release);
    }

    void applyWidth(double width) {
      final Size size = voicePipDesktopCardSize(viewport, width: width);
      final Offset target = voicePipOriginForCorner(
        corner: voicePipNearestCorner(
          origin: origin,
          cardSize: card,
          safeRect: safe,
        ),
        safeRect: safe,
        cardSize: size,
      );
      _stopMove();
      ref.read(voicePipDesktopWidthProvider.notifier).setWidth(size.width);
      ref.read(voicePipPlacementProvider.notifier).setOffset(target);
      _visualOrigin = target;
      _markPaint();
    }

    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool isStage = voiceStagePipChannelId(tileId) != null;

    void moveToCorner(VoicePipCorner corner) {
      final Offset target = voicePipOriginForCorner(
        corner: corner,
        safeRect: safe,
        cardSize: card,
      );
      _stopMove();
      ref.read(voicePipPlacementProvider.notifier).setOffset(target);
      _animateOriginTo(target);
    }

    final Map<CustomSemanticsAction, VoidCallback> pipActions =
        <CustomSemanticsAction, VoidCallback>{
          CustomSemanticsAction(label: l10n.a11yMoreOptions): () =>
              unawaited(showVoicePipContextMenu(ref, position: pipRect.center)),
          CustomSemanticsAction(label: l10n.voiceA11yPipMoveTopLeft): () =>
              moveToCorner(VoicePipCorner.topLeft),
          CustomSemanticsAction(label: l10n.voiceA11yPipMoveTopRight): () =>
              moveToCorner(VoicePipCorner.topRight),
          CustomSemanticsAction(label: l10n.voiceA11yPipMoveBottomLeft): () =>
              moveToCorner(VoicePipCorner.bottomLeft),
          CustomSemanticsAction(label: l10n.voiceA11yPipMoveBottomRight): () =>
              moveToCorner(VoicePipCorner.bottomRight),
        };

    final Positioned pip = Positioned.fromRect(
      rect: pipRect,
      child: Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? child) {
          final String participantName = ref.watch(semanticsEnabledProvider)
              ? watchVoicePipParticipantName(
                  ref,
                  tileId: tileId,
                  participantsKey: ref.watch(
                    voiceSessionProvider.select(voiceSessionParticipantsKey),
                  ),
                  guildId: ref.watch(
                    voiceSessionProvider.select(
                      (VoiceSessionState s) => s.guildId,
                    ),
                  ),
                )
              : '';
          return Semantics(
            container: true,
            explicitChildNodes: true,
            button: true,
            label: l10n.voicePipReturnToCallLabel,
            value: participantName.isEmpty
                ? ''
                : isScreen
                ? l10n.voiceA11yScreenOf(participantName)
                : participantName,
            onTap: expandFromPip,
            customSemanticsActions: pipActions,
            child: child,
          );
        },
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            ExcludeSemantics(
              excluding: !isStage,
              child: _flightVideo(video: video, t: 0, dragging: _dragging),
            ),
            FluxerGestureDetector(
              key: kVoiceInAppPipKey,
              behavior: HitTestBehavior.opaque,
              excludeFromSemantics: true,
              onTap: expandFromPip,
              onSecondaryTapUp: (TapUpDetails details) => unawaited(
                showVoicePipContextMenu(ref, position: details.globalPosition),
              ),
              onLongPress: _desktop
                  ? null
                  : () => unawaited(
                      showVoicePipContextMenu(ref, position: pipRect.center),
                    ),
              onPanStart: (_) {
                _stopMove();
                _playedMoveHaptic = false;
                _dragging = true;
                _dragOrigin = _visualOrigin ?? origin;
                _visualOrigin = _dragOrigin;
                _markPaint();
              },
              onPanUpdate: (DragUpdateDetails details) {
                if (voicePipShouldPlayMoveHaptic(
                  alreadyPlayed: _playedMoveHaptic,
                  delta: details.delta,
                )) {
                  _playedMoveHaptic = true;
                  FluxerHaptics.medium();
                }
                _dragOrigin = voicePipClampOrigin(
                  origin: (_dragOrigin ?? origin) + details.delta,
                  cardSize: card,
                  safeRect: safe,
                );
                _visualOrigin = _dragOrigin;
                _markPaint();
              },
              onPanEnd: (DragEndDetails details) {
                _playedMoveHaptic = false;
                final Offset from = _dragOrigin ?? origin;
                final Offset release = _desktop
                    ? voicePipSnapToNearestCorner(
                        origin: from,
                        cardSize: card,
                        safeRect: safe,
                      )
                    : voicePipOriginAfterRelease(
                        origin: from,
                        cardSize: card,
                        safeRect: safe,
                        velocity: details.velocity.pixelsPerSecond,
                      );
                ref.read(voicePipPlacementProvider.notifier).setOffset(release);
                _dragging = false;
                _dragOrigin = null;
                _visualOrigin = from;
                _markPaint();
                _animateOriginTo(
                  release,
                  velocity: details.velocity.pixelsPerSecond,
                );
              },
              onPanCancel: () {
                _playedMoveHaptic = false;
                final Offset from = _dragOrigin ?? _visualOrigin ?? origin;
                final Offset release = _desktop
                    ? voicePipSnapToNearestCorner(
                        origin: from,
                        cardSize: card,
                        safeRect: safe,
                      )
                    : voicePipSnapToNearestEdge(
                        origin: from,
                        cardSize: card,
                        safeRect: safe,
                      );
                ref.read(voicePipPlacementProvider.notifier).setOffset(release);
                _dragging = false;
                _dragOrigin = null;
                _visualOrigin = from;
                _markPaint();
                _animateOriginTo(release);
              },
              child: _desktop
                  ? MouseRegion(
                      cursor: _dragging
                          ? SystemMouseCursors.grabbing
                          : SystemMouseCursors.grab,
                      child: const SizedBox.expand(),
                    )
                  : const SizedBox.expand(),
            ),
            if (_desktop)
              ValueListenableBuilder<bool>(
                valueListenable: _pipHovered,
                builder: (BuildContext context, bool hovered, Widget? _) =>
                    VoicePipDesktop(
                      tileId: tileId,
                      visible: hovered || _dragging || screenReaderActive,
                      onReturnToCall: expandFromPip,
                    ),
              ),
          ],
        ),
      ),
    );
    if (!_desktop) {
      if (!hasControls) {
        return pip;
      }
      return Positioned.fromRect(
        rect: Rect.fromLTWH(
          pipRect.left,
          pipRect.top,
          pipRect.width,
          pipRect.height + VoicePipStreamControls.kHeight,
        ),
        child: Column(
          children: <Widget>[
            Expanded(child: pip.child),
            SizedBox(
              height: VoicePipStreamControls.kHeight,
              child: VoicePipStreamControls(tileId: tileId),
            ),
          ],
        ),
      );
    }
    return Positioned.fromRect(
      rect: pipRect,
      child: MouseRegion(
        onEnter: (_) => _pipHovered.value = true,
        onExit: (_) => _pipHovered.value = false,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            pip.child,
            ValueListenableBuilder<bool>(
              valueListenable: _pipHovered,
              builder: (BuildContext context, bool hovered, Widget? _) =>
                  VoicePipResizeHandles(
                    gripCorner: voicePipOppositeCorner(
                      voicePipNearestCorner(
                        origin: origin,
                        cardSize: card,
                        safeRect: safe,
                      ),
                    ),
                    label: FluxerLocalizations.of(context).voicePipResize,
                    visible: hovered || _resizing || screenReaderActive,
                    onResizeStart: resizeStart,
                    onResizeUpdate: resizeUpdate,
                    onResizeEnd: resizeEnd,
                    onGripStep: (double delta) =>
                        applyWidth(card.width + delta),
                    onGripReset: () => applyWidth(kVoicePipDesktopDefaultWidth),
                    width: card.width,
                    minWidth: kVoicePipDesktopMinWidth,
                    maxWidth: voicePipDesktopMaxWidth(viewport),
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Rect _currentPipRect({required String? featuredTileId}) {
    final Size viewport = MediaQuery.sizeOf(context);
    final ({String identity, VoiceParticipantTileSource source})? parsed =
        featuredTileId == null
        ? null
        : parseVoiceParticipantTileId(featuredTileId);
    final Size measured = _desktop
        ? voicePipDesktopCardSize(
            viewport,
            width: ref.read(voicePipDesktopWidthProvider),
          )
        : voicePipCardSize(
            viewport: viewport,
            isScreenShare:
                parsed?.source == VoiceParticipantTileSource.screenShare,
            hasVideo: ref.read(voicePipFeaturedHasVideoProvider),
          );
    final Size card =
        !_desktop && _phase == VoicePipOverlayPhase.pip && _pipCardSize != null
        ? _pipCardSize!
        : measured;
    final Rect safe = _safeRect(
      viewport,
      hasControls: _hasStreamControls(
        featuredTileId,
        ref.read(voiceScreenShareWatchTileProvider),
      ),
    );
    final Offset stored =
        ref.read(voicePipPlacementProvider) ??
        voicePipDefaultOrigin(safeRect: safe, cardSize: card);
    final Offset origin = voicePipClampOrigin(
      origin: _visualOrigin ?? stored,
      cardSize: card,
      safeRect: safe,
    );
    return origin & card;
  }

  @override
  Widget build(BuildContext context) {
    final VoicePipVisibilityInputs voice = ref.watch(
      voiceSessionProvider.select(voicePipVisibilityInputs),
    );
    _desktop = !isMobileLayout(context) && usesDesktopPointerUi(context);
    final String? featuredTileId = ref.watch(voicePipFeaturedTileIdProvider);
    final VoicePipOverlayPhase overlayPhase = ref.watch(
      voicePipOverlayPhaseProvider,
    );
    final bool onCall = ref.watch(voicePipOnSessionCallRouteProvider);
    final String? routeChannelId = ref.watch(
      routeStateProvider.select((RouteState s) => s.channelId),
    );
    final bool embedded =
        isWideLayout(context) &&
        routeChannelId != null &&
        showsEmbeddedDmVoicePanel(channelId: routeChannelId, voice: voice) &&
        !onCall;
    final bool incomingBlocking = ref
        .watch(pendingIncomingVoiceChannelIdsProvider)
        .isNotEmpty;
    final bool collapsed = voicePipShouldShowCollapsed(
      voice: voice,
      onSessionCallRoute: onCall,
      showsEmbeddedDmPanel: embedded,
      hasFeaturedVisual: featuredTileId != null,
      incomingCallBlocking: incomingBlocking,
    );
    final bool exiting = ref.watch(
      voiceCallOverlayProvider.select((VoiceCallOverlayState s) => s.isExiting),
    );

    final bool leavingCallUi =
        !onCall &&
        _wasOnCall &&
        !exiting &&
        voice.isInVoice &&
        featuredTileId != null;

    if (collapsed && _phase == VoicePipOverlayPhase.hidden && !leavingCallUi) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !collapsed) {
          return;
        }
        if (_phase != VoicePipOverlayPhase.hidden) {
          return;
        }
        _setPhase(VoicePipOverlayPhase.pip);
      });
    }

    if (onCall &&
        (_phase == VoicePipOverlayPhase.pip ||
            _phase == VoicePipOverlayPhase.collapsing)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && ref.read(voicePipOnSessionCallRouteProvider)) {
          _returnToCall(featuredTileId: featuredTileId);
        }
      });
    }

    if (leavingCallUi &&
        (_phase == VoicePipOverlayPhase.hidden ||
            _phase == VoicePipOverlayPhase.expanding ||
            _phase == VoicePipOverlayPhase.settling)) {
      _armCollapse(pipRect: _currentPipRect(featuredTileId: featuredTileId));
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _phase != VoicePipOverlayPhase.collapsing) {
          return;
        }
        _setPhase(VoicePipOverlayPhase.collapsing);
        _startArmedCollapse();
      });
    }

    final bool morphing =
        voicePipIsInFlight(_phase) || voicePipIsInFlight(overlayPhase);

    if ((!voice.isInVoice || featuredTileId == null) &&
        _phase != VoicePipOverlayPhase.hidden) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _hideOverlay();
        }
      });
    }

    _wasOnCall = onCall;

    final bool showOverlay =
        featuredTileId != null &&
        voice.isInVoice &&
        (collapsed ||
            morphing ||
            _phase == VoicePipOverlayPhase.pip ||
            overlayPhase == VoicePipOverlayPhase.pip);

    final bool hasFeaturedVideo = ref.watch(voicePipFeaturedHasVideoProvider);
    final Offset? pipPlacement = ref.watch(voicePipPlacementProvider);
    ref.watch(voicePipDesktopWidthProvider);
    final bool screenReaderActive = ref.watch(screenReaderActiveProvider);
    final Widget? featuredVideo = featuredTileId == null
        ? null
        : RepaintBoundary(
            key: ValueKey<String>(featuredTileId),
            child: VoicePipVideo(tileId: featuredTileId),
          );
    return Stack(
      children: <Widget>[
        widget.child,
        if (showOverlay && featuredVideo != null)
          AnimatedBuilder(
            animation: _flightTick,
            child: featuredVideo,
            builder: (BuildContext context, Widget? video) {
              return _buildPip(
                context: context,
                tileId: featuredTileId,
                video: video!,
                hasVideo: hasFeaturedVideo,
                storedOrigin: pipPlacement,
                screenReaderActive: screenReaderActive,
              );
            },
          ),
      ],
    );
  }
}
