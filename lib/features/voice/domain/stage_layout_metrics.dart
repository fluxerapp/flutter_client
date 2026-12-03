import 'package:flutter/foundation.dart';

@immutable
class StageLayoutMetrics {
  const StageLayoutMetrics({
    required this.mobile,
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
    required this.audienceWidth,
    required this.audienceHeight,
  });

  final bool mobile;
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
  final double audienceWidth;
  final double audienceHeight;
}
