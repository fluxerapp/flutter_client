import 'package:flutter/foundation.dart';

enum SplitSide { left, right }

@immutable
class TabSplit {
  const TabSplit({
    required this.leftId,
    required this.rightId,
    this.ratio = kDefaultRatio,
  });

  static const double kDefaultRatio = 0.5;
  static const double kMinRatio = 0.2;
  static const double kMaxRatio = 0.8;

  final String leftId;
  final String rightId;
  final double ratio;

  static double clampRatio(double ratio) =>
      ratio.isFinite ? ratio.clamp(kMinRatio, kMaxRatio) : kDefaultRatio;

  bool contains(String id) => id == leftId || id == rightId;

  TabSplit withRatio(double ratio) =>
      TabSplit(leftId: leftId, rightId: rightId, ratio: clampRatio(ratio));

  TabSplit get reversed =>
      TabSplit(leftId: rightId, rightId: leftId, ratio: clampRatio(1 - ratio));

  Map<String, Object?> toJson() => <String, Object?>{
    'left': leftId,
    'right': rightId,
    'ratio': ratio,
  };

  static TabSplit? tryFromJson(Object? json) {
    if (json is! Map) {
      return null;
    }
    final Object? left = json['left'];
    final Object? right = json['right'];
    final Object? ratio = json['ratio'];
    if (left is! String || right is! String || left == right) {
      return null;
    }
    return TabSplit(
      leftId: left,
      rightId: right,
      ratio: clampRatio(ratio is num ? ratio.toDouble() : kDefaultRatio),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is TabSplit &&
      other.leftId == leftId &&
      other.rightId == rightId &&
      other.ratio == ratio;

  @override
  int get hashCode => Object.hash(leftId, rightId, ratio);
}
