import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout_row_kind.dart';

@immutable
class StageLayoutRow {
  const StageLayoutRow({
    required this.kind,
    required this.top,
    required this.height,
    this.index = 0,
  });

  final StageLayoutRowKind kind;
  final double top;
  final double height;
  final int index;

  String get key => switch (kind) {
    StageLayoutRowKind.speakerRow => 'speaker-row-$index',
    _ => kind.name,
  };

  @override
  bool operator ==(Object other) =>
      other is StageLayoutRow &&
      other.kind == kind &&
      other.top == top &&
      other.height == height &&
      other.index == index;

  @override
  int get hashCode => Object.hash(kind, top, height, index);
}
