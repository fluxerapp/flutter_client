import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout_row.dart';

@immutable
class StageLayout {
  const StageLayout({required this.rows, required this.height});

  final List<StageLayoutRow> rows;
  final double height;
}
