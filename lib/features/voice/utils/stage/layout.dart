import 'dart:math' as math;
import 'dart:ui';

import 'package:fluxer_app/features/voice/domain/stage_layout.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout_metrics.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout_row.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout_row_kind.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/focus_layout_metrics.dart';

const double _kStageLayoutPadding = 16;
const double _kStageLayoutGap = 8;
const double _kStageLayoutTopPadding = 24;
const double _kStageLayoutTitleHeight = 54;
const double _kStageLayoutMobileTitleHeight = 50;
const double _kStageLayoutTitleGap = 16;
const double _kStageLayoutMediaGap = 8;
const double _kStageLayoutHeadingHeight = 48;
const double _kStageLayoutHeadingGap = 8;
const double _kStageLayoutSectionGap = 16;
const double _kStageLayoutAudienceCell = 102;
const double _kStageLayoutAudienceRow = 98;
const double _kStageLayoutEmptyAudienceHeight = 98;
const double _kStageLayoutBottomPadding = 16;
const double _kStageLayoutSpeakerAspect = 9 / 16;
const double _kStageLayoutCompactSpeakerHeight = 112;
const double _kStageLayoutHeadingLine = 20;
const double _kStageLayoutNameLine = 18;

double _stageTextGrowth(double textScale, double line) =>
    math.max(0, (textScale - 1) * line).ceilToDouble();

int _speakerColumnsFor(double inner, {required bool panelOpen}) {
  if (inner < 424) {
    return 1;
  }
  if (inner < 624) {
    return 2;
  }
  if (inner < 824 || panelOpen) {
    return 3;
  }
  return 4;
}

int stageBalancedColumns(int count, int columns) {
  if (count <= columns) {
    return math.max(1, count);
  }
  return (count / (count / columns).ceil()).ceil();
}

StageLayoutMetrics resolveStageLayoutMetrics({
  required double containerWidth,
  required bool mobile,
  required int speakerCount,
  bool panelOpen = false,
  double? titleHeight,
  double textScale = 1,
}) {
  final double inner = math.max(0, containerWidth - _kStageLayoutPadding * 2);
  final int audienceColumns = math.max(
    1,
    (inner / _kStageLayoutAudienceCell).floor(),
  );
  final double audienceWidth = (inner / audienceColumns).floorToDouble();
  final int columns = mobile
      ? audienceColumns
      : _speakerColumnsFor(inner, panelOpen: panelOpen);
  final double columnGap = mobile ? 0 : _kStageLayoutGap;
  final double speakerWidth = mobile
      ? audienceWidth
      : math
            .max(0, (inner - columnGap * (columns - 1)) / columns)
            .floorToDouble();
  return StageLayoutMetrics(
    mobile: mobile,
    padding: _kStageLayoutPadding,
    inner: inner,
    gap: _kStageLayoutGap,
    columnGap: columnGap,
    titleHeight:
        titleHeight ??
        (mobile ? _kStageLayoutMobileTitleHeight : _kStageLayoutTitleHeight),
    headingHeight:
        _kStageLayoutHeadingHeight +
        _stageTextGrowth(textScale, _kStageLayoutHeadingLine),
    speakerColumns: mobile
        ? math.max(1, math.min(speakerCount, columns))
        : stageBalancedColumns(speakerCount, columns),
    speakerWidth: speakerWidth,
    speakerHeight: mobile
        ? _kStageLayoutCompactSpeakerHeight +
              _stageTextGrowth(textScale, _kStageLayoutNameLine)
        : (speakerWidth * _kStageLayoutSpeakerAspect).roundToDouble(),
    audienceColumns: audienceColumns,
    audienceWidth: audienceWidth,
    audienceHeight:
        _kStageLayoutAudienceRow +
        _stageTextGrowth(textScale, _kStageLayoutNameLine),
  );
}

StageLayout buildStageRows({
  required StageLayoutMetrics metrics,
  required double mediaHeight,
  required int speakerCount,
  required int audienceSlots,
  required bool speakersOpen,
  required bool audienceOpen,
  double? emptySpeakerHeight,
}) {
  final List<StageLayoutRow> rows = <StageLayoutRow>[];
  double top = _kStageLayoutTopPadding;
  rows.add(
    StageLayoutRow(
      kind: StageLayoutRowKind.title,
      top: top,
      height: metrics.titleHeight,
    ),
  );
  top += metrics.titleHeight + _kStageLayoutTitleGap;
  if (mediaHeight > 0) {
    top += mediaHeight + _kStageLayoutMediaGap;
  }
  rows.add(
    StageLayoutRow(
      kind: StageLayoutRowKind.speakersHeading,
      top: top,
      height: metrics.headingHeight,
    ),
  );
  top += metrics.headingHeight;
  if (speakersOpen) {
    top += _kStageLayoutHeadingGap;
    final int speakerRows = (speakerCount / metrics.speakerColumns).ceil();
    if (speakerRows == 0) {
      final double height = emptySpeakerHeight ?? metrics.speakerHeight;
      rows.add(
        StageLayoutRow(
          kind: StageLayoutRowKind.speakerEmpty,
          top: top,
          height: height,
        ),
      );
      top += height;
    }
    for (int row = 0; row < speakerRows; row++) {
      rows.add(
        StageLayoutRow(
          kind: StageLayoutRowKind.speakerRow,
          top: top,
          height: metrics.speakerHeight,
          index: row,
        ),
      );
      top += metrics.speakerHeight + (row < speakerRows - 1 ? metrics.gap : 0);
    }
  }
  top += _kStageLayoutSectionGap;
  rows.add(
    StageLayoutRow(
      kind: StageLayoutRowKind.audienceHeading,
      top: top,
      height: metrics.headingHeight,
    ),
  );
  top += metrics.headingHeight;
  final double audienceTop = top + _kStageLayoutHeadingGap;
  final double audienceHeight = audienceSlots == 0
      ? _kStageLayoutEmptyAudienceHeight
      : (audienceSlots / metrics.audienceColumns).ceil() *
            metrics.audienceHeight;
  rows.add(
    StageLayoutRow(
      kind: audienceSlots == 0
          ? StageLayoutRowKind.audienceEmpty
          : StageLayoutRowKind.audienceGrid,
      top: audienceTop,
      height: audienceHeight,
      collapsed: !audienceOpen,
    ),
  );
  if (audienceOpen) {
    top = audienceTop + audienceHeight;
  }
  return StageLayout(
    rows: List<StageLayoutRow>.unmodifiable(rows),
    height: top + _kStageLayoutBottomPadding,
  );
}

double stageMediaTop(StageLayoutMetrics metrics) =>
    _kStageLayoutTopPadding + metrics.titleHeight + _kStageLayoutTitleGap;

double stageMediaHeight({
  required StageLayoutMetrics metrics,
  required double viewportHeight,
  bool filmstrip = false,
}) {
  final double preferred = math.max(viewportHeight * 0.5, 160);
  final double main = math.min(
    math.min(preferred, 420),
    metrics.inner * 9 / 16,
  );
  return (main + (filmstrip ? voiceFocusDockedFilmstripExtent() : 0))
      .roundToDouble();
}

Rect placeStageSpeaker({
  required StageLayoutMetrics metrics,
  required double firstRowTop,
  required int index,
  required int count,
}) {
  final int row = index ~/ metrics.speakerColumns;
  final int column = index % metrics.speakerColumns;
  final int inRow = math.min(
    metrics.speakerColumns,
    count - row * metrics.speakerColumns,
  );
  final double used =
      inRow * metrics.speakerWidth + metrics.columnGap * (inRow - 1);
  final double offset = math.max(0, (metrics.inner - used) / 2).floorToDouble();
  return Rect.fromLTWH(
    metrics.padding +
        offset +
        column * (metrics.speakerWidth + metrics.columnGap),
    firstRowTop + row * (metrics.speakerHeight + metrics.gap),
    metrics.speakerWidth,
    metrics.speakerHeight,
  );
}

Rect placeStageAudience({
  required StageLayoutMetrics metrics,
  required double firstRowTop,
  required int index,
}) {
  final int row = index ~/ metrics.audienceColumns;
  final int column = index % metrics.audienceColumns;
  final double offset =
      ((metrics.inner - metrics.audienceColumns * metrics.audienceWidth) / 2)
          .floorToDouble();
  return Rect.fromLTWH(
    metrics.padding + offset + column * metrics.audienceWidth,
    firstRowTop + row * metrics.audienceHeight,
    metrics.audienceWidth,
    metrics.audienceHeight,
  );
}

(int, int) visibleStageAudienceRange({
  required StageLayoutMetrics metrics,
  required double firstRowTop,
  required double scrollTop,
  required double viewportHeight,
  required int slots,
}) {
  if (slots == 0) {
    return (0, -1);
  }
  final double stride = metrics.audienceHeight;
  final int firstRow = math.max(
    0,
    ((scrollTop - firstRowTop) / stride).floor() - 1,
  );
  final int lastRow = math.max(
    0,
    ((scrollTop + viewportHeight - firstRowTop) / stride).ceil() + 1,
  );
  final int first = math.min(slots - 1, firstRow * metrics.audienceColumns);
  final int last = math.min(
    slots - 1,
    (lastRow + 1) * metrics.audienceColumns - 1,
  );
  return (first, last);
}
