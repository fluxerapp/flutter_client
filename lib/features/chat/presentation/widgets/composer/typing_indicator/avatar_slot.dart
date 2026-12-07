import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/typing_avatar_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/typing_indicator/avatar_overflow_badge.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/material_ui.dart';

class TypingAvatarSlot extends StatelessWidget {
  const TypingAvatarSlot({
    required this.layout,
    required this.outlineColor,
    this.previous,
    this.progress = kAlwaysCompleteAnimation,
    super.key,
  });

  static const double _kAvatarSize = 12;
  static const double _kOverlap = -4;
  static const double _kOutline = 1;
  static const double _kStep = _kAvatarSize + _kOverlap;
  static const double _kRingSize = _kAvatarSize + _kOutline * 2;
  static const double _kEnterHold = 0.2;
  static const double _kEnterHoldTravel = 0.8;
  static const double _kHiddenScale = 0.8;

  final TypingAvatarLayout layout;
  final TypingAvatarLayout? previous;
  final Animation<double> progress;
  final Color outlineColor;

  static double widthOf(TypingAvatarLayout layout) =>
      widthForTotal(layout.users.length);

  static double widthForTotal(int total) {
    final int visibleCount = TypingAvatarLayout.visibleCountFor(total);
    if (total > visibleCount) {
      return visibleCount * _kStep +
          TypingAvatarOverflowBadge.kWidth +
          _kOutline;
    }
    return _kAvatarSize +
        _kStep * math.max(0, visibleCount - 1) +
        _kOutline * 2;
  }

  @override
  Widget build(BuildContext context) {
    final Color accent = context.colors.backgroundModifierAccent;
    final double direction = Directionality.of(context) == TextDirection.rtl
        ? -1
        : 1;
    return SizedBox(
      width: widthOf(layout),
      height: _kRingSize,
      child: AnimatedBuilder(
        animation: progress,
        builder: (BuildContext context, Widget? _) {
          final double t = progress.value;
          final TypingAvatarLayout? from = t < 1 ? previous : null;
          final double width = widthOf(layout);
          final double previousWidth = from == null ? width : widthOf(from);
          final double growth = math.max(0, width - previousWidth);
          final double shrink = math.max(0, previousWidth - width);
          final List<Widget> children = <Widget>[];
          for (int i = 0; i < layout.visibleCount; i++) {
            final TypingUserEntry user = layout.users[i];
            final bool entering = from != null && i >= from.visibleCount;
            children.add(
              _positioned(
                key: ValueKey<String>('current-${user.userId}'),
                start: i * _kStep,
                child: _avatar(user, accent),
                transform: entering
                    ? _enter(t, -math.min(growth, i * _kStep) * direction)
                    : null,
              ),
            );
          }
          if (layout.showsOverflow) {
            final double start = layout.visibleCount * _kStep;
            final bool entering = from != null && !from.showsOverflow;
            children.add(
              _positioned(
                key: const ValueKey<String>('current-overflow'),
                start: start,
                child: _badge(layout.hiddenCount),
                transform: entering
                    ? _enter(t, -math.min(growth, start) * direction)
                    : null,
              ),
            );
          }
          if (from != null) {
            for (int i = layout.visibleCount; i < from.visibleCount; i++) {
              final TypingUserEntry user = from.users[i];
              children.add(
                _positioned(
                  key: ValueKey<String>('leaving-${user.userId}'),
                  start: i * _kStep,
                  child: _avatar(user, accent),
                  transform: _leave(
                    t,
                    -math.min(shrink, i * _kStep) * direction,
                  ),
                ),
              );
            }
            if (from.showsOverflow && !layout.showsOverflow) {
              final double start = from.visibleCount * _kStep;
              children.add(
                _positioned(
                  key: const ValueKey<String>('leaving-overflow'),
                  start: start,
                  child: _badge(from.hiddenCount),
                  transform: _leave(t, -math.min(shrink, start) * direction),
                ),
              );
            }
          }
          return Stack(clipBehavior: Clip.none, children: children);
        },
      ),
    );
  }

  _ItemTransform _enter(double t, double startX) {
    if (t <= _kEnterHold) {
      return (
        opacity: 0,
        dx: lerpDouble(startX, startX * _kEnterHoldTravel, t / _kEnterHold)!,
        scale: _kHiddenScale,
      );
    }
    final double phase = (t - _kEnterHold) / (1 - _kEnterHold);
    return (
      opacity: phase,
      dx: lerpDouble(startX * _kEnterHoldTravel, 0, phase)!,
      scale: lerpDouble(_kHiddenScale, 1, phase)!,
    );
  }

  _ItemTransform _leave(double t, double endX) {
    return (
      opacity: 1 - t,
      dx: endX * t,
      scale: lerpDouble(1, _kHiddenScale, t)!,
    );
  }

  Widget _positioned({
    required Key key,
    required double start,
    required Widget child,
    required _ItemTransform? transform,
  }) {
    Widget item = child;
    if (transform != null) {
      item = Opacity(
        opacity: transform.opacity.clamp(0, 1),
        child: Transform.translate(
          offset: Offset(transform.dx, 0),
          child: Transform.scale(scale: transform.scale, child: item),
        ),
      );
    }
    return PositionedDirectional(key: key, start: start, top: 0, child: item);
  }

  Widget _avatar(TypingUserEntry user, Color accent) {
    return SizedBox.square(
      dimension: _kRingSize,
      child: DecoratedBox(
        decoration: BoxDecoration(shape: BoxShape.circle, color: outlineColor),
        child: Center(
          child: DecoratedBox(
            decoration: BoxDecoration(shape: BoxShape.circle, color: accent),
            child: FluxerAvatar.user(
              userId: user.userId,
              imageUrl: user.display.avatarUrl,
              fallbackText: user.display.displayName,
              avatarColor: user.display.avatarColor,
              size: _kAvatarSize,
              showStatus: false,
            ),
          ),
        ),
      ),
    );
  }

  Widget _badge(int hiddenCount) {
    return TypingAvatarOverflowBadge(
      hiddenCount: hiddenCount,
      height: _kAvatarSize,
      outlineWidth: _kOutline,
      outlineColor: outlineColor,
    );
  }
}

typedef _ItemTransform = ({double opacity, double dx, double scale});
