import 'package:flutter/foundation.dart';

@immutable
class StageLayoutMetrics {
  const StageLayoutMetrics({
    required this.mobile,
    required this.compact,
    required this.padding,
    required this.inner,
    required this.gap,
    required this.columnGap,
    required this.titleHeight,
    required this.headingHeight,
    required this.speakerColumns,
    required this.speakerWidth,
    required this.speakerHeight,
    required this.audienceColumns,
    required this.audienceTileWidth,
    required this.audienceHeight,
  });

  final bool mobile;
  final bool compact;
  final double padding;
  final double inner;
  final double gap;
  final double columnGap;
  final double titleHeight;
  final double headingHeight;
  final int speakerColumns;
  final double speakerWidth;
  final double speakerHeight;
  final int audienceColumns;
  final double audienceTileWidth;
  final double audienceHeight;
}
