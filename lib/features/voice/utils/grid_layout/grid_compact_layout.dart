import 'dart:math' as math;
import 'dart:ui' show Rect, Size;

import 'package:fluxer_app/features/voice/utils/grid_layout/grid_layout_config.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_layout_resolver.dart';

class VoiceGridCompactLayout {
  const VoiceGridCompactLayout({required this.rects, required this.fits});

  final List<Rect> rects;
  final bool fits;
}

class VoiceGridCompactPage {
  const VoiceGridCompactPage({
    required this.screenShareCount,
    required this.cameraCount,
    required this.layout,
  });

  final int screenShareCount;
  final int cameraCount;
  final VoiceGridCompactLayout layout;

  int get tileCount => screenShareCount + cameraCount;
}

const int _kCompactPageTilesMax = 12;
const double _kShareFirstMinCellHeight = voiceGridCompactMinTileHeightPx;

class _CompactMeasure {
  const _CompactMeasure({
    required this.columns,
    required this.side,
    required this.blockHeight,
    required this.fits,
  });

  final int columns;
  final double side;
  final double blockHeight;
  final bool fits;
}

double _finite(double value) {
  if (!value.isFinite) {
    return 0;
  }
  return math.max(0, value);
}

double _pixel(double value) => value.roundToDouble();

_CompactMeasure _measureCameras({
  required int cameraCount,
  required double availableWidth,
  required double availableHeight,
  required double gap,
}) {
  final int preferred = cameraCount >= 7
      ? 3
      : cameraCount >= 3
      ? 2
      : 1;
  _CompactMeasure measure = _measureCameraColumns(
    cameraCount: cameraCount,
    columns: preferred,
    availableWidth: availableWidth,
    availableHeight: availableHeight,
    gap: gap,
  );
  for (
    int columns = preferred + 1;
    !measure.fits && columns <= math.min(3, cameraCount);
    columns++
  ) {
    measure = _measureCameraColumns(
      cameraCount: cameraCount,
      columns: columns,
      availableWidth: availableWidth,
      availableHeight: availableHeight,
      gap: gap,
    );
  }
  return measure;
}

_CompactMeasure _measureCameraColumns({
  required int cameraCount,
  required int columns,
  required double availableWidth,
  required double availableHeight,
  required double gap,
}) {
  final int rows = voiceGridRowCount(cameraCount, columns);
  final double naturalSide = math.max(
    0,
    (availableWidth - gap * (columns - 1)) / columns,
  );
  final double fittingSide = math.max(
    0,
    (availableHeight - gap * (rows - 1)) / rows,
  );
  final double floorSide = math.min(
    voiceGridCompactMinTileWidthPx,
    naturalSide,
  );
  final double side = math
      .max(floorSide, math.min(naturalSide, fittingSide))
      .floorToDouble();
  final double blockHeight = rows * side + gap * (rows - 1);
  return _CompactMeasure(
    columns: columns,
    side: side,
    blockHeight: blockHeight,
    fits: blockHeight <= availableHeight + 1,
  );
}

VoiceGridCompactLayout _placeCameras({
  required int cameraCount,
  required Rect area,
  required double gap,
}) {
  final _CompactMeasure measure = _measureCameras(
    cameraCount: cameraCount,
    availableWidth: area.width,
    availableHeight: area.height,
    gap: gap,
  );
  return VoiceGridCompactLayout(
    fits: measure.fits,
    rects: _placeRows(
      count: cameraCount,
      columns: measure.columns,
      cell: Size.square(measure.side),
      area: area,
      top: area.top + math.max(0, (area.height - measure.blockHeight) / 2),
      gap: gap,
    ),
  );
}

List<Rect> _placeRows({
  required int count,
  required int columns,
  required Size cell,
  required Rect area,
  required double top,
  required double gap,
}) {
  return List<Rect>.generate(count, (int index) {
    final int row = index ~/ columns;
    final int column = index - row * columns;
    final int items = math.min(columns, count - row * columns);
    final double rowWidth = items * cell.width + gap * (items - 1);
    return Rect.fromLTWH(
      _pixel(
        area.left + (area.width - rowWidth) / 2 + column * (cell.width + gap),
      ),
      _pixel(top + row * (cell.height + gap)),
      cell.width,
      cell.height,
    );
  });
}

VoiceGridCompactLayout _placeSharesFirst({
  required int cameraCount,
  required int screenShareCount,
  required Rect area,
  required double gap,
}) {
  final VoiceGridCompactLayout two = _placeSharesFirstWith(
    cameraColumns: math.min(2, math.max(1, cameraCount)),
    cameraCount: cameraCount,
    screenShareCount: screenShareCount,
    area: area,
    gap: gap,
  );
  if (two.fits || cameraCount < 3) {
    return two;
  }
  return _placeSharesFirstWith(
    cameraColumns: 3,
    cameraCount: cameraCount,
    screenShareCount: screenShareCount,
    area: area,
    gap: gap,
  );
}

VoiceGridCompactLayout _placeSharesFirstWith({
  required int cameraColumns,
  required int cameraCount,
  required int screenShareCount,
  required Rect area,
  required double gap,
}) {
  final int smallShares = screenShareCount - 1;
  final int shareColumns = math.min(2, math.max(1, smallShares));
  final int shareRows = smallShares == 0
      ? 0
      : voiceGridRowCount(smallShares, shareColumns);
  final int cameraRows = cameraCount == 0
      ? 0
      : voiceGridRowCount(cameraCount, cameraColumns);
  final double cameraWidth = _pixel(
    (area.width - gap * (cameraColumns - 1)) / cameraColumns,
  );
  final double wideCamera = math.max(
    cameraWidth / voiceGridTileAspectRatio,
    math.min(_kShareFirstMinCellHeight, cameraWidth),
  );
  final int rows = 1 + shareRows + cameraRows;
  final double gaps = gap * (rows - 1);
  final bool evenShares = smallShares == 1;
  final double smallShareHeight = evenShares
      ? 0
      : _pixel(
          (area.width - gap * (shareColumns - 1)) /
              shareColumns /
              voiceGridTileAspectRatio,
        );
  final double fixed = shareRows * smallShareHeight + gaps;
  final int mainRows = evenShares ? 2 : 1;
  final double naturalMain = area.width / voiceGridTileAspectRatio;
  final double mainHeight = _pixel(
    math.min(
      naturalMain,
      math.max(
        math.min(naturalMain, voiceGridCompactMinTileHeightPx),
        (area.height - fixed - cameraRows * wideCamera) / mainRows,
      ),
    ),
  );
  final double cameraHeight = cameraRows == 0
      ? 0
      : _pixel(
          ((area.height - fixed - mainRows * mainHeight) / cameraRows).clamp(
            wideCamera,
            math.max(wideCamera, cameraWidth),
          ),
        );
  final double blockHeight =
      fixed + mainRows * mainHeight + cameraRows * cameraHeight;
  final double top = area.top + math.max(0, (area.height - blockHeight) / 2);
  final double shareHeight = evenShares ? mainHeight : smallShareHeight;
  final double shareWidth = evenShares
      ? area.width
      : _pixel((area.width - gap * (shareColumns - 1)) / shareColumns);
  final double sharesTop = top + mainHeight + gap;
  return VoiceGridCompactLayout(
    fits: blockHeight <= area.height + rows,
    rects: <Rect>[
      Rect.fromLTWH(_pixel(area.left), _pixel(top), area.width, mainHeight),
      ..._placeRows(
        count: smallShares,
        columns: shareColumns,
        cell: Size(shareWidth, shareHeight),
        area: area,
        top: sharesTop,
        gap: gap,
      ),
      ..._placeRows(
        count: cameraCount,
        columns: cameraColumns,
        cell: Size(cameraWidth, cameraHeight),
        area: area,
        top: sharesTop + shareRows * (shareHeight + gap),
        gap: gap,
      ),
    ],
  );
}

VoiceGridCompactLayout resolveVoiceGridCompactLayout({
  required int cameraCount,
  required int screenShareCount,
  required double containerWidth,
  required double containerHeight,
}) {
  final int cameras = math.max(0, cameraCount);
  final int shares = math.max(0, screenShareCount);
  final int tileCount = cameras + shares;
  final double width = _pixel(_finite(containerWidth));
  final double height = _pixel(_finite(containerHeight));
  if (tileCount == 0 || width == 0 || height == 0) {
    return VoiceGridCompactLayout(
      rects: List<Rect>.filled(tileCount, Rect.zero),
      fits: true,
    );
  }
  final double gap = voiceGridGap(
    tileCount: tileCount,
    containerHeight: height,
    compact: true,
  );
  final ({double sidePadding, double verticalPadding}) padding =
      voiceGridPadding(
        containerWidth: width,
        containerHeight: height,
        compact: true,
      );
  final Rect area = Rect.fromLTRB(
    padding.sidePadding,
    padding.verticalPadding,
    math.max(padding.sidePadding, width - padding.sidePadding),
    math.max(padding.verticalPadding, height - padding.verticalPadding),
  );
  return shares == 0
      ? _placeCameras(cameraCount: cameras, area: area, gap: gap)
      : _placeSharesFirst(
          cameraCount: cameras,
          screenShareCount: shares,
          area: area,
          gap: gap,
        );
}

List<VoiceGridCompactPage> resolveVoiceGridCompactPages({
  required int cameraCount,
  required int screenShareCount,
  required double containerWidth,
  required double containerHeight,
  required double pagerHeight,
}) {
  VoiceGridCompactPage page(int shares, int cameras, double height) =>
      VoiceGridCompactPage(
        screenShareCount: shares,
        cameraCount: cameras,
        layout: resolveVoiceGridCompactLayout(
          cameraCount: cameras,
          screenShareCount: shares,
          containerWidth: containerWidth,
          containerHeight: height,
        ),
      );

  if (cameraCount + screenShareCount <= _kCompactPageTilesMax) {
    final VoiceGridCompactPage single = page(
      screenShareCount,
      cameraCount,
      containerHeight,
    );
    if (single.layout.fits) {
      return <VoiceGridCompactPage>[single];
    }
  }
  final double pageHeight = math.max(0, containerHeight - pagerHeight);
  final List<VoiceGridCompactPage> pages = <VoiceGridCompactPage>[];
  int shares = screenShareCount;
  int cameras = cameraCount;
  while (shares + cameras > 0) {
    int count = math.min(shares + cameras, _kCompactPageTilesMax);
    VoiceGridCompactPage next;
    do {
      final int pageShares = math.min(shares, count);
      next = page(pageShares, count - pageShares, pageHeight);
      count--;
    } while (!next.layout.fits && count > 0);
    pages.add(next);
    shares -= next.screenShareCount;
    cameras -= next.cameraCount;
  }
  return pages;
}
