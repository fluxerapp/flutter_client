import 'dart:math' as math;

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/notifications/domain/in_app_message.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/in_app/card.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/in_app/content.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/in_app/deck_motion.dart';
import 'package:fluxer_app/features/shell/navigation/shell_chat_back.dart';
import 'package:fluxer_app/material_ui.dart';

class InAppNotificationSlot extends StatefulWidget {
  const InAppNotificationSlot({
    required this.message,
    required this.index,
    required this.motion,
    required this.progress,
    required this.animateIn,
    super.key,
  });

  final InAppMessage message;
  final int index;
  final InAppNotificationDeckMotion motion;
  final Animation<double> progress;
  final bool animateIn;

  @override
  State<InAppNotificationSlot> createState() => _InAppNotificationSlotState();
}

class _InAppNotificationSlotState extends State<InAppNotificationSlot>
    with SingleTickerProviderStateMixin {
  static const double _kPeekOffset = 8;
  static const double _kScaleStep = 0.05;
  static const double _kDimStep = 0.14;
  static const double _kVisibleDepth = 2;
  static const double _kMaxRotation = 0.06;

  late final AnimationController _appear;
  late final Listenable _animation;

  @override
  void initState() {
    super.initState();
    _appear = AnimationController(vsync: this, value: widget.animateIn ? 0 : 1);
    _animation = Listenable.merge(<Listenable>[
      widget.motion.listenable,
      _appear,
    ]);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _appear.duration = context.motion.panel;
    if (_appear.value < 1 && !_appear.isAnimating) {
      _appear.forward();
    }
  }

  @override
  void dispose() {
    _appear.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool front = widget.index == 0;
    final Color background = shellChannelHeaderBackgroundColor(context);
    return IgnorePointer(
      ignoring: !front,
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _animation,
          child: RepaintBoundary(
            child: InAppNotificationContent(
              message: widget.message,
              progress: front ? widget.progress : null,
            ),
          ),
          builder: (BuildContext context, Widget? content) {
            final InAppNotificationDeckMotion motion = widget.motion;
            final double depth = motion.depth(widget.index);
            final double drag = front ? motion.drag.value : 0;
            final double scale = 1 - _kScaleStep * depth;
            final double rotation = front
                ? _kMaxRotation * (drag / math.max(motion.width, 1))
                : 0;
            final double cardOpacity =
                ((1 + _kVisibleDepth - depth).clamp(0, 1) *
                        _appear.value *
                        (front ? motion.frontOpacity : 1))
                    .clamp(0, 1);
            final double dim = _kDimStep * depth.clamp(0, _kVisibleDepth);
            final double contentOpacity = (1 - depth).clamp(0, 1);
            return Transform(
              alignment: Alignment.bottomCenter,
              transform: Matrix4.identity()
                ..translateByDouble(drag, _kPeekOffset * depth, 0, 1)
                ..rotateZ(rotation)
                ..scaleByDouble(scale, scale, 1, 1),
              child: Opacity(
                opacity: cardOpacity,
                child: InAppNotificationCard(
                  background: background,
                  dim: dim,
                  child: Opacity(opacity: contentOpacity, child: content),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
