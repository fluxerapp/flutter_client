import 'dart:math' as math;
import 'dart:ui';

const double kVoiceSystemPipSourceHintTolerance = 1;

Rect? voiceSystemPipSourceHint({required Rect? rect, required Size? viewSize}) {
  if (rect == null || viewSize == null || rect.isEmpty || viewSize.isEmpty) {
    return null;
  }
  const double tolerance = kVoiceSystemPipSourceHintTolerance;
  if (rect.left < -tolerance ||
      rect.top < -tolerance ||
      rect.right > viewSize.width + tolerance ||
      rect.bottom > viewSize.height + tolerance) {
    return null;
  }
  final Rect snapped = Rect.fromLTRB(
    math.max(rect.left, 0).ceilToDouble(),
    math.max(rect.top, 0).ceilToDouble(),
    math.min(rect.right, viewSize.width).floorToDouble(),
    math.min(rect.bottom, viewSize.height).floorToDouble(),
  );
  return snapped.isEmpty ? null : snapped;
}
