import 'dart:math' as math;
import 'dart:ui' show Offset, Rect, Size;

import 'package:fluxer_app/features/voice/utils/grid_layout/grid_layout_config.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_layout_resolver.dart';

const double _kGap = voiceGridDefaultGapPx;
const double _kUnevenRowFactor = 0.9;
const int _kSideColumnsMax = 2;

typedef _Block = ({int count, int columns, Size cell});

List<Rect> resolveVoiceGridSharesFirstRects({
  required int screenShareCount,
  required int cameraCount,
  required Size size,
}) {
  if (screenShareCount <= 0 || cameraCount <= 0) {
    return const <Rect>[];
  }
  const double padding = voiceGridEdgePaddingPx;
  final Size area = Size(
    math.max(0, size.width - padding * 2),
    math.max(0, size.height - padding * 2),
  );
  final List<(bool, _Block, _Block)> candidates = <(bool, _Block, _Block)>[
    for (int shares = 1; shares <= screenShareCount; shares++)
      for (int cameras = shares; cameras <= cameraCount; cameras++)
        _stacked(area, (screenShareCount, shares), (cameraCount, cameras)),
    for (
      int cameras = 1;
      cameras <= math.min(_kSideColumnsMax, cameraCount);
      cameras++
    )
      _beside(area, screenShareCount, (cameraCount, cameras)),
  ];
  (bool, _Block, _Block)? best;
  double bestScore = 0;
  for (final (bool, _Block, _Block) candidate in candidates) {
    final (_, _Block shares, _Block cameras) = candidate;
    if (cameras.cell.width < voiceGridCompactMinTileWidthPx ||
        shares.cell.width < cameras.cell.width - 1) {
      continue;
    }
    final double score = _score(shares) + _score(cameras);
    if (score > bestScore) {
      best = candidate;
      bestScore = score;
    }
  }
  if (best == null) {
    return const <Rect>[];
  }
  final (bool isBeside, _Block shares, _Block cameras) = best;
  final Size sharesSize = _blockSize(shares);
  final Size camerasSize = _blockSize(cameras);
  if (isBeside) {
    final double left =
        (size.width - sharesSize.width - _kGap - camerasSize.width) / 2;
    return <Rect>[
      ..._place(
        shares,
        Offset(left, (size.height - sharesSize.height) / 2),
        sharesSize.width,
      ),
      ..._place(
        cameras,
        Offset(
          left + sharesSize.width + _kGap,
          (size.height - camerasSize.height) / 2,
        ),
        camerasSize.width,
      ),
    ];
  }
  final double top =
      (size.height - sharesSize.height - _kGap - camerasSize.height) / 2;
  return <Rect>[
    ..._place(shares, Offset(0, top), size.width),
    ..._place(cameras, Offset(0, top + sharesSize.height + _kGap), size.width),
  ];
}

(bool, _Block, _Block) _stacked(
  Size area,
  (int, int) shares,
  (int, int) cameras,
) {
  final (int shareCount, int shareColumns) = shares;
  final (int cameraCount, int cameraColumns) = cameras;
  final int shareRows = voiceGridRowCount(shareCount, shareColumns);
  final int cameraRows = voiceGridRowCount(cameraCount, cameraColumns);
  final double gaps = _kGap * (shareRows + cameraRows - 1);
  final double fittingWidth =
      (math.max(0, area.height - gaps) * voiceGridTileAspectRatio +
          _kGap * shareRows * (shareColumns - 1) / shareColumns +
          _kGap * cameraRows * (cameraColumns - 1) / cameraColumns) /
      (shareRows / shareColumns + cameraRows / cameraColumns);
  final double width = math.min(area.width, fittingWidth);
  Size cell(int columns) =>
      _cellOfWidth((width - _kGap * (columns - 1)) / columns);
  return (
    false,
    (count: shareCount, columns: shareColumns, cell: cell(shareColumns)),
    (count: cameraCount, columns: cameraColumns, cell: cell(cameraColumns)),
  );
}

(bool, _Block, _Block) _beside(Size area, int shareCount, (int, int) cameras) {
  final (int cameraCount, int cameraColumns) = cameras;
  final int cameraRows = voiceGridRowCount(cameraCount, cameraColumns);
  final double fittingHeight =
      ((area.width - _kGap * cameraColumns) / voiceGridTileAspectRatio +
          _kGap * (shareCount - 1) / shareCount +
          _kGap * cameraColumns * (cameraRows - 1) / cameraRows) /
      (1 / shareCount + cameraColumns / cameraRows);
  final double height = math.min(area.height, fittingHeight);
  Size cell(int rows) => _cellOfWidth(
    math.max(0, height - _kGap * (rows - 1)) / rows * voiceGridTileAspectRatio,
  );
  return (
    true,
    (count: shareCount, columns: 1, cell: cell(shareCount)),
    (count: cameraCount, columns: cameraColumns, cell: cell(cameraRows)),
  );
}

Size _cellOfWidth(double width) =>
    Size(width, width / voiceGridTileAspectRatio);

double _score(_Block block) {
  final double covered = block.count * block.cell.width * block.cell.height;
  return block.count % block.columns == 0
      ? covered
      : covered * _kUnevenRowFactor;
}

Size _blockSize(_Block block) {
  final int rows = voiceGridRowCount(block.count, block.columns);
  return Size(
    block.columns * block.cell.width + _kGap * (block.columns - 1),
    rows * block.cell.height + _kGap * (rows - 1),
  );
}

List<Rect> _place(_Block block, Offset origin, double width) {
  final Size cell = block.cell;
  return List<Rect>.generate(block.count, (int index) {
    final int row = index ~/ block.columns;
    final int items = math.min(
      block.columns,
      block.count - row * block.columns,
    );
    final double rowWidth = items * cell.width + _kGap * (items - 1);
    return Rect.fromLTWH(
      origin.dx +
          (width - rowWidth) / 2 +
          (index - row * block.columns) * (cell.width + _kGap),
      origin.dy + row * (cell.height + _kGap),
      cell.width,
      cell.height,
    );
  });
}
