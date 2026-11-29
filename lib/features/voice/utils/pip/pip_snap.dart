import 'dart:math' as math;

import 'package:flutter/painting.dart';
import 'package:fluxer_app/features/voice/domain/pip_resize_edge.dart';

enum VoicePipCorner { topLeft, topRight, bottomLeft, bottomRight }

const double kVoicePipEdgeMargin = 8;
const double kVoicePipFlingVelocity = 280;
const Size kVoicePipCompactSize = Size.square(100);
const double kVoiceTileAvatarMaxSize = 192;

double voiceTileAvatarSize(double shortestSide) {
  return (shortestSide * 0.5).clamp(32.0, kVoiceTileAvatarMaxSize);
}

Size voicePipCardSize({
  required Size viewport,
  required bool isScreenShare,
  required bool hasVideo,
  double? aspectRatio,
}) {
  if (!isScreenShare && !hasVideo) {
    return kVoicePipCompactSize;
  }
  final double maxWidth = viewport.width < 600 ? 168 : 240;
  final double maxHeight = viewport.height * 0.38;
  final double aspect = aspectRatio ?? (isScreenShare ? 16 / 9 : 3 / 4);
  double width = maxWidth;
  double height = width / aspect;
  if (height > maxHeight) {
    height = maxHeight;
    width = height * aspect;
  }
  return Size(width, height);
}

Rect voicePipSafeRect({
  required Size viewport,
  required EdgeInsets insets,
  double margin = kVoicePipEdgeMargin,
}) {
  return Rect.fromLTRB(
    insets.left + margin,
    insets.top + margin,
    math.max(insets.left + margin, viewport.width - insets.right - margin),
    math.max(insets.top + margin, viewport.height - insets.bottom - margin),
  );
}

Offset voicePipOriginForCorner({
  required VoicePipCorner corner,
  required Rect safeRect,
  required Size cardSize,
}) {
  final double maxLeft = math.max(
    safeRect.left,
    safeRect.right - cardSize.width,
  );
  final double maxTop = math.max(
    safeRect.top,
    safeRect.bottom - cardSize.height,
  );
  switch (corner) {
    case VoicePipCorner.topLeft:
      return Offset(safeRect.left, safeRect.top);
    case VoicePipCorner.topRight:
      return Offset(maxLeft, safeRect.top);
    case VoicePipCorner.bottomLeft:
      return Offset(safeRect.left, maxTop);
    case VoicePipCorner.bottomRight:
      return Offset(maxLeft, maxTop);
  }
}

Offset voicePipDefaultOrigin({required Rect safeRect, required Size cardSize}) {
  return voicePipOriginForCorner(
    corner: VoicePipCorner.bottomRight,
    safeRect: safeRect,
    cardSize: cardSize,
  );
}

Offset voicePipSnapToNearestEdge({
  required Offset origin,
  required Size cardSize,
  required Rect safeRect,
}) {
  final Offset clamped = voicePipClampOrigin(
    origin: origin,
    cardSize: cardSize,
    safeRect: safeRect,
  );
  final double left = safeRect.left;
  final double top = safeRect.top;
  final double right = math.max(left, safeRect.right - cardSize.width);
  final double bottom = math.max(top, safeRect.bottom - cardSize.height);
  final double distLeft = (clamped.dx - left).abs();
  final double distRight = (clamped.dx - right).abs();
  final double distTop = (clamped.dy - top).abs();
  final double distBottom = (clamped.dy - bottom).abs();
  final double nearestHorizontal = math.min(distLeft, distRight);
  final double nearestVertical = math.min(distTop, distBottom);
  if (nearestHorizontal <= nearestVertical) {
    return Offset(distLeft <= distRight ? left : right, clamped.dy);
  }
  return Offset(clamped.dx, distTop <= distBottom ? top : bottom);
}

Offset voicePipOriginAfterRelease({
  required Offset origin,
  required Size cardSize,
  required Rect safeRect,
  Offset velocity = Offset.zero,
}) {
  Offset next = origin;
  if (velocity.distance >= kVoicePipFlingVelocity) {
    next += velocity * (1 / 12);
  }
  return voicePipSnapToNearestEdge(
    origin: next,
    cardSize: cardSize,
    safeRect: safeRect,
  );
}

Offset voicePipClampOrigin({
  required Offset origin,
  required Size cardSize,
  required Rect safeRect,
}) {
  final double minLeft = safeRect.left;
  final double minTop = safeRect.top;
  final double maxLeft = math.max(minLeft, safeRect.right - cardSize.width);
  final double maxTop = math.max(minTop, safeRect.bottom - cardSize.height);
  return Offset(
    origin.dx.clamp(minLeft, maxLeft),
    origin.dy.clamp(minTop, maxTop),
  );
}

bool voicePipShouldPlayMoveHaptic({
  required bool alreadyPlayed,
  required Offset delta,
}) {
  return !alreadyPlayed && delta.distanceSquared > 0;
}

const double kVoicePipDesktopEdgeMargin = 20;
const double kVoicePipDesktopDefaultWidth = 320;
const double kVoicePipDesktopMinWidth = 240;
const double kVoicePipDesktopRadius = 12;

const double kVoicePipDesktopAspectRatio = 16 / 9;
const double kVoicePipDesktopKeyboardStep = 16;
const double kVoicePipDesktopKeyboardLargeStep = 64;

double voicePipDesktopMaxWidth(Size viewport) =>
    math.min(viewport.width, viewport.height * kVoicePipDesktopAspectRatio) *
    0.7;

double voicePipDesktopClampWidth(double width, Size viewport) => math.max(
  kVoicePipDesktopMinWidth,
  math.min(width, voicePipDesktopMaxWidth(viewport)),
);

Size voicePipDesktopCardSize(Size viewport, {double? width}) {
  final double resolved = voicePipDesktopClampWidth(
    width ?? kVoicePipDesktopDefaultWidth,
    viewport,
  );
  return Size(resolved, resolved / kVoicePipDesktopAspectRatio);
}

({double width, Offset origin}) voicePipDesktopResize({
  required VoicePipResizeEdge edge,
  required double startWidth,
  required Offset startOrigin,
  required Offset delta,
  required Size viewport,
}) {
  final double horizontal = edge.touchesRight
      ? delta.dx
      : edge.touchesLeft
      ? -delta.dx
      : 0;
  final double vertical = edge.touchesBottom
      ? delta.dy * kVoicePipDesktopAspectRatio
      : edge.touchesTop
      ? -delta.dy * kVoicePipDesktopAspectRatio
      : 0;
  final double raw = switch (edge) {
    VoicePipResizeEdge.top || VoicePipResizeEdge.bottom => vertical,
    VoicePipResizeEdge.left || VoicePipResizeEdge.right => horizontal,
    _ => horizontal + vertical,
  };
  final double width = voicePipDesktopClampWidth(startWidth + raw, viewport);
  final double widthDelta = width - startWidth;
  final double heightDelta = widthDelta / kVoicePipDesktopAspectRatio;
  return (
    width: width,
    origin: Offset(
      startOrigin.dx - (edge.touchesLeft ? widthDelta : 0),
      startOrigin.dy - (edge.touchesTop ? heightDelta : 0),
    ),
  );
}

VoicePipCorner voicePipNearestCorner({
  required Offset origin,
  required Size cardSize,
  required Rect safeRect,
}) {
  final Offset center = origin + cardSize.center(Offset.zero);
  final bool right = center.dx > safeRect.center.dx;
  final bool bottom = center.dy > safeRect.center.dy;
  return bottom
      ? (right ? VoicePipCorner.bottomRight : VoicePipCorner.bottomLeft)
      : (right ? VoicePipCorner.topRight : VoicePipCorner.topLeft);
}

VoicePipCorner voicePipOppositeCorner(VoicePipCorner corner) =>
    switch (corner) {
      VoicePipCorner.topLeft => VoicePipCorner.bottomRight,
      VoicePipCorner.topRight => VoicePipCorner.bottomLeft,
      VoicePipCorner.bottomLeft => VoicePipCorner.topRight,
      VoicePipCorner.bottomRight => VoicePipCorner.topLeft,
    };

Offset voicePipSnapToNearestCorner({
  required Offset origin,
  required Size cardSize,
  required Rect safeRect,
}) {
  final Offset clamped = voicePipClampOrigin(
    origin: origin,
    cardSize: cardSize,
    safeRect: safeRect,
  );
  final Offset center = clamped + cardSize.center(Offset.zero);
  final bool right = center.dx > safeRect.center.dx;
  final bool bottom = center.dy > safeRect.center.dy;
  return voicePipOriginForCorner(
    corner: bottom
        ? (right ? VoicePipCorner.bottomRight : VoicePipCorner.bottomLeft)
        : (right ? VoicePipCorner.topRight : VoicePipCorner.topLeft),
    safeRect: safeRect,
    cardSize: cardSize,
  );
}
