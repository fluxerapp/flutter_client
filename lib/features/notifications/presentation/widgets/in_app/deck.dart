import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/physics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/navigate_to_content.dart';
import 'package:fluxer_app/core/theme/fluxer_motion_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/notifications/domain/in_app_message.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/in_app/deck_motion.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/in_app/slot.dart';
import 'package:fluxer_app/features/notifications/providers/in_app_queue_provider.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class InAppNotificationDeck extends ConsumerStatefulWidget {
  const InAppNotificationDeck({this.onOpen, super.key});

  static const Duration kDisplayDuration = Duration(seconds: 5);

  final void Function(InAppMessage message)? onOpen;

  @override
  ConsumerState<InAppNotificationDeck> createState() =>
      _InAppNotificationDeckState();
}

class _InAppNotificationDeckState extends ConsumerState<InAppNotificationDeck>
    with TickerProviderStateMixin {
  static const int _kRenderedCards = 4;
  static const double _kEnterOffset = -30;
  static const double _kSwipeThreshold = 0.35;
  static const double _kFlingVelocity = 700;
  static const double _kExitFactor = 1.3;
  static const double _kRightResistance = 0.25;
  static const double _kUpDismissDistance = 24;
  static const double _kUpDismissVelocity = 400;
  static const double _kUpFadeDistance = 80;
  static const double _kDownResistance = 0.2;
  static const int _kMinFlyOffMillis = 140;
  static const int _kMaxFlyOffMillis = 320;
  static const SpringDescription _kSettleSpring = SpringDescription(
    mass: 1,
    stiffness: 500,
    damping: 38,
  );

  late final AnimationController _timer;
  late final AnimationController _presence;
  late final AnimationController _vertical;
  late final CurvedAnimation _presenceCurve;
  late final InAppNotificationDeckMotion _motion;
  late final Listenable _deckAnimation;

  String? _activeId;
  bool _pressed = false;
  bool _dragging = false;
  bool _leaving = false;

  @override
  void initState() {
    super.initState();
    _timer = AnimationController(
      vsync: this,
      duration: InAppNotificationDeck.kDisplayDuration,
    )..addStatusListener(_onTimerStatus);
    _presence = AnimationController(
      vsync: this,
      duration: FluxerMotionTheme.panelDuration,
    );
    _presenceCurve = CurvedAnimation(
      parent: _presence,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    );
    _vertical = AnimationController.unbounded(vsync: this);
    _motion = InAppNotificationDeckMotion(
      drag: AnimationController.unbounded(vsync: this),
      shift: AnimationController(vsync: this, value: 1),
    );
    _deckAnimation = Listenable.merge(<Listenable>[_presenceCurve, _vertical]);
    ref.listenManual<List<InAppMessage>>(
      inAppQueueProvider,
      (_, List<InAppMessage> next) => _onQueueChanged(next),
      fireImmediately: true,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _presence.duration = context.motion.panel;
    _motion.shiftCurve = context.motion.emphasizedCurve;
  }

  @override
  void dispose() {
    _presenceCurve.dispose();
    _presence.dispose();
    _vertical.dispose();
    _timer.dispose();
    _motion.drag.dispose();
    _motion.shift.dispose();
    super.dispose();
  }

  bool get _reduceMotion => context.motion.panel == Duration.zero;

  InAppQueue get _queue => ref.read(inAppQueueProvider.notifier);

  void _onQueueChanged(List<InAppMessage> next) {
    if (next.isEmpty) {
      _activeId = null;
      _leaving = false;
      _timer.stop();
      _presence.value = 0;
      _vertical.value = 0;
      _motion.reset();
      return;
    }
    final String nextId = next.first.messageId;
    if (nextId == _activeId) {
      return;
    }
    final bool wasEmpty = _activeId == null;
    _activeId = nextId;
    _leaving = false;
    if (wasEmpty) {
      _motion.reset();
      _vertical.value = 0;
      _presence.forward(from: 0);
    } else {
      _motion.startShift(
        duration: _reduceMotion ? Duration.zero : context.motion.slow,
      );
      if (_presence.value < 1) {
        _presence.forward();
      }
    }
    _timer.value = 0;
    _resumeTimer();
  }

  void _resumeTimer() {
    if (_pressed || _dragging || _leaving || _activeId == null) {
      return;
    }
    _timer.forward();
  }

  void _onTimerStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed) {
      return;
    }
    final List<InAppMessage> items = ref.read(inAppQueueProvider);
    if (items.length > 1) {
      unawaited(_flyOff(velocity: 0));
    } else {
      unawaited(_exitDeck(_queue.advance));
    }
  }

  Future<void> _flyOff({required double velocity}) async {
    final String? id = _activeId;
    if (id == null) {
      return;
    }
    _leaving = true;
    _timer.stop();
    final double target = -_motion.width * _kExitFactor;
    final AnimationController drag = _motion.drag;
    if (_reduceMotion) {
      drag.value = target;
    } else if (velocity == 0) {
      await drag
          .animateTo(
            target,
            duration: context.motion.slow,
            curve: Curves.easeInCubic,
          )
          .orCancel
          .catchError((Object _) {});
    } else {
      final double distance = (target - drag.value).abs();
      final int millis = (distance / velocity.abs() * 1000).round().clamp(
        _kMinFlyOffMillis,
        _kMaxFlyOffMillis,
      );
      await drag
          .animateTo(
            target,
            duration: Duration(milliseconds: millis),
            curve: Curves.easeOutCubic,
          )
          .orCancel
          .catchError((Object _) {});
    }
    if (mounted && _activeId == id) {
      _queue.advance();
    }
  }

  Future<void> _exitDeck(VoidCallback onDone) async {
    final String? id = _activeId;
    if (id == null) {
      return;
    }
    _leaving = true;
    _timer.stop();
    await _presence.reverse().orCancel.catchError((Object _) {});
    if (mounted && _activeId == id) {
      onDone();
    }
  }

  void _settle(AnimationController controller, double velocity) {
    if (_reduceMotion) {
      controller.value = 0;
      return;
    }
    unawaited(
      controller
          .animateWith(
            SpringSimulation(_kSettleSpring, controller.value, 0, velocity),
          )
          .orCancel
          .catchError((Object _) {}),
    );
  }

  void _onPointerDown(PointerDownEvent _) {
    _pressed = true;
    _timer.stop();
  }

  void _onPointerUp(PointerEvent _) {
    _pressed = false;
    _resumeTimer();
  }

  void _onHorizontalDragStart(DragStartDetails _) {
    if (_leaving) {
      return;
    }
    _dragging = true;
    _timer.stop();
    _motion.drag.stop();
  }

  void _onHorizontalDragUpdate(DragUpdateDetails details) {
    if (_leaving) {
      return;
    }
    final double delta = details.primaryDelta ?? details.delta.dx;
    final double current = _motion.drag.value;
    _motion.drag.value =
        current + (current + delta > 0 ? delta * _kRightResistance : delta);
  }

  void _onHorizontalDragEnd(DragEndDetails details) {
    if (_leaving) {
      return;
    }
    _dragging = false;
    final double velocity = details.velocity.pixelsPerSecond.dx;
    final double offset = _motion.drag.value;
    if (offset < -_motion.width * _kSwipeThreshold ||
        (velocity < -_kFlingVelocity && offset < 0)) {
      unawaited(_flyOff(velocity: velocity < 0 ? velocity : -1));
      return;
    }
    _settle(_motion.drag, velocity);
    _resumeTimer();
  }

  void _onDragCancel() {
    if (_leaving) {
      return;
    }
    _dragging = false;
    _settle(_motion.drag, 0);
    _settle(_vertical, 0);
    _resumeTimer();
  }

  void _onVerticalDragStart(DragStartDetails _) {
    if (_leaving) {
      return;
    }
    _dragging = true;
    _timer.stop();
    _vertical.stop();
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    if (_leaving) {
      return;
    }
    final double delta = details.primaryDelta ?? details.delta.dy;
    final double current = _vertical.value;
    _vertical.value =
        current + (current + delta > 0 ? delta * _kDownResistance : delta);
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    if (_leaving) {
      return;
    }
    _dragging = false;
    final double velocity = details.velocity.pixelsPerSecond.dy;
    if (_vertical.value < -_kUpDismissDistance ||
        velocity < -_kUpDismissVelocity) {
      unawaited(_exitDeck(_queue.clear));
      return;
    }
    _settle(_vertical, velocity);
    _resumeTimer();
  }

  void _open(InAppMessage message) {
    final void Function(InAppMessage)? onOpen = widget.onOpen;
    if (onOpen != null) {
      onOpen(message);
    } else {
      navigateToContentVia(ref, message.path);
    }
    _queue.removeChannel(message.channelId);
  }

  @override
  Widget build(BuildContext context) {
    final List<InAppMessage> items = ref.watch(inAppQueueProvider);
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }
    final InAppMessage active = items.first;
    final int visible = math.min(items.length, _kRenderedCards);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? subtitle = active.subtitle;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        _motion.width = constraints.maxWidth;
        return AnimatedBuilder(
          animation: _deckAnimation,
          builder: (BuildContext context, Widget? child) {
            final double up = _vertical.value < 0 ? _vertical.value : 0;
            final double fade = (1 + up / _kUpFadeDistance).clamp(0, 1);
            return Transform.translate(
              offset: Offset(
                0,
                _kEnterOffset * (1 - _presenceCurve.value) + _vertical.value,
              ),
              child: Opacity(
                opacity: (_presenceCurve.value * fade).clamp(0, 1),
                child: child,
              ),
            );
          },
          child: Semantics(
            container: true,
            liveRegion: true,
            button: true,
            label: <String>[
              active.title,
              if (subtitle != null && subtitle.isNotEmpty) subtitle,
              active.body,
            ].join(', '),
            hint: l10n.inAppNotificationSemanticsHint,
            onTap: () => _open(active),
            onDismiss: () => unawaited(_flyOff(velocity: 0)),
            child: Listener(
              onPointerDown: _onPointerDown,
              onPointerUp: _onPointerUp,
              onPointerCancel: _onPointerUp,
              child: FluxerGestureDetector(
                behavior: HitTestBehavior.opaque,
                excludeFromSemantics: true,
                onTap: () => _open(active),
                onHorizontalDragStart: _onHorizontalDragStart,
                onHorizontalDragUpdate: _onHorizontalDragUpdate,
                onHorizontalDragEnd: _onHorizontalDragEnd,
                onHorizontalDragCancel: _onDragCancel,
                onVerticalDragStart: _onVerticalDragStart,
                onVerticalDragUpdate: _onVerticalDragUpdate,
                onVerticalDragEnd: _onVerticalDragEnd,
                onVerticalDragCancel: _onDragCancel,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: <Widget>[
                    for (int i = visible - 1; i >= 0; i--)
                      InAppNotificationSlot(
                        key: ValueKey<String>(items[i].messageId),
                        message: items[i],
                        index: i,
                        motion: _motion,
                        progress: _timer,
                        animateIn: i > 0,
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
