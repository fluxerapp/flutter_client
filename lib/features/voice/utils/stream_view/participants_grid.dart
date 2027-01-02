import 'dart:math' as math;
import 'dart:ui' show Size;

import 'package:fluxer_app/features/voice/domain/stream_participants_shape.dart';

class StreamParticipantsGrid {
  const StreamParticipantsGrid({
    required this.shape,
    required this.columns,
    required this.cell,
  });

  final StreamParticipantsShape shape;
  final int columns;
  final Size cell;

  static const double kGap = 8;
}

const double _kRowHeightMin = 96;
const double _kStripHeightMax = 150;
const double _kStripAspect = 4 / 3;
const double _kColumnAspect = 16 / 9;
const int _kColumnsMax = 4;
const double _kCellWidthMax = 400;
const double _kLoneCellFactor = 0.7;

StreamParticipantsGrid resolveStreamParticipantsGrid({
  required Size area,
  required int count,
  bool column = false,
}) {
  if (column) {
    return StreamParticipantsGrid(
      shape: StreamParticipantsShape.column,
      columns: 1,
      cell: Size(area.width, area.width / _kColumnAspect),
    );
  }
  StreamParticipantsGrid? best;
  final int participants = math.max(1, count);
  for (
    int columns = 1;
    columns <= math.min(participants, _kColumnsMax);
    columns++
  ) {
    final int rows = (participants / columns).ceil();
    final double width = math.min(
      (area.width - StreamParticipantsGrid.kGap * (columns - 1)) / columns,
      columns == 1
          ? math.min(area.width * _kLoneCellFactor, _kCellWidthMax)
          : _kCellWidthMax,
    );
    final double height =
        (area.height - StreamParticipantsGrid.kGap * (rows - 1)) / rows;
    if (width <= 0 || height < math.min(_kRowHeightMin, width / 2)) {
      continue;
    }
    final Size cell = Size(width, height.clamp(width / _kColumnAspect, width));
    if (cell.height > height + 0.5) {
      continue;
    }
    if (best == null ||
        cell.width * cell.height > best.cell.width * best.cell.height) {
      best = StreamParticipantsGrid(
        shape: StreamParticipantsShape.grid,
        columns: columns,
        cell: cell,
      );
    }
  }
  if (best != null) {
    return best;
  }
  final double stripHeight = math.max(
    0,
    math.min(area.height, _kStripHeightMax),
  );
  if (stripHeight >= _kRowHeightMin && area.height < _kRowHeightMin * 2) {
    return StreamParticipantsGrid(
      shape: StreamParticipantsShape.strip,
      columns: 1,
      cell: Size(stripHeight * _kStripAspect, stripHeight),
    );
  }
  final int columns = area.width >= 600 ? 3 : 2;
  final double width = math.max(
    0,
    (area.width - StreamParticipantsGrid.kGap * (columns - 1)) / columns,
  );
  return area.height < _kRowHeightMin
      ? StreamParticipantsGrid(
          shape: StreamParticipantsShape.strip,
          columns: 1,
          cell: Size(stripHeight * _kStripAspect, stripHeight),
        )
      : StreamParticipantsGrid(
          shape: StreamParticipantsShape.grid,
          columns: columns,
          cell: Size(width, width / _kStripAspect),
        );
}
