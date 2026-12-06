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
const double _kStageLayoutDesktopTopPadding = 8;
const double _kStageLayoutMobileTitleHeight = 50;
const double _kStageLayoutTitleGap = 16;
const double _kStageLayoutFocusGap = 8;
const double _kStageLayoutHeadingHeight = 40;
const double _kStageLayoutMobileHeadingHeight = 48;
const double _kStageLayoutHeadingGap = 12;
const double _kStageLayoutSectionGap = 16;
const double _kStageLayoutNoticeGap = 8;
const double _kStageLayoutCompactSpeakerCell = 102;
const double _kStageLayoutAudienceTileMin = 76;
const double _kStageLayoutAudienceTileMax = 104;
const double _kStageLayoutAudienceTileGap = 8;
const double _kStageLayoutAudienceRow = 106;
const double _kStageLayoutEmptyAudienceHeight = 98;
const double _kStageLayoutBottomPadding = 16;
const double _kStageLayoutMobileBottomPadding = 40;
const double _kStageLayoutSpeakerAspect = 9 / 16;
const double _kStageLayoutCompactSpeakerHeight = 112;
const double _kStageLayoutFocusTileMinWidth = 168;
const int _kStageLayoutFocusMaxColumns = 6;
const double _kStageLayoutFocusMinHeight = 180;
const double _kStageLayoutFocusViewportShare = 0.68;
const double _kStageLayoutSpeakerViewportShare = 0.56;
const double _kStageLayoutSpeakerMinWidth = 168;
const double _kStageLayoutSpeakerMaxWidth = 960;
const double _kStageLayoutHeadingLine = 20;
const double _kStageLayoutNameLine = 18;

double _stageTextGrowth(double textScale, double line) =>
    math.max(0, (textScale - 1) * line).ceilToDouble();

int _speakerColumnsFor(
  double inner, {
  required bool panelOpen,
  required bool focused,
}) {
  if (focused) {
    final int fit =
        ((inner + _kStageLayoutGap) /
                (_kStageLayoutFocusTileMinWidth + _kStageLayoutGap))
            .floor();
    return math.max(1, math.min(_kStageLayoutFocusMaxColumns, fit));
  }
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

double _fittedSpeakerWidth(
  double inner,
  int columns,
  int speakerCount,
  double viewportHeight,
) {
  final double byWidth = ((inner - _kStageLayoutGap * (columns - 1)) / columns)
      .floorToDouble();
  final int rows = math.max(1, (speakerCount / columns).ceil());
  final double heightBudget =
      math.max(
        0,
        viewportHeight * _kStageLayoutSpeakerViewportShare -
            _kStageLayoutGap * (rows - 1),
      ) /
      rows;
  final double byHeight = (heightBudget / _kStageLayoutSpeakerAspect)
      .floorToDouble();
  return math.max(
    0,
    math.min(
      math.min(byWidth, _kStageLayoutSpeakerMaxWidth),
      math.max(_kStageLayoutSpeakerMinWidth, byHeight),
    ),
  );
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
  bool compact = false,
  bool focused = false,
  double viewportHeight = 0,
  double textScale = 1,
}) {
  final double inner = math.max(0, containerWidth - _kStageLayoutPadding * 2);
  final int compactColumns = math.max(
    1,
    (inner / _kStageLayoutCompactSpeakerCell).floor(),
  );
  final int audienceColumns = math.max(
    1,
    ((inner + _kStageLayoutAudienceTileGap) /
            (_kStageLayoutAudienceTileMin + _kStageLayoutAudienceTileGap))
        .floor(),
  );
  final double audienceTileWidth = math.min(
    _kStageLayoutAudienceTileMax,
    math.max(
      0,
      (inner - _kStageLayoutAudienceTileGap * (audienceColumns - 1)) /
          audienceColumns,
    ),
  );
  final double compactWidth = (inner / compactColumns).floorToDouble();
  final int columns = compact
      ? compactColumns
      : _speakerColumnsFor(inner, panelOpen: panelOpen, focused: focused);
  final double columnGap = compact ? 0 : _kStageLayoutGap;
  final int usedColumns = stageBalancedColumns(speakerCount, columns);
  double speakerWidth = compactWidth;
  if (!compact && (focused || speakerCount == 0)) {
    speakerWidth = math
        .max(0, (inner - columnGap * (columns - 1)) / columns)
        .floorToDouble();
  } else if (!compact && mobile) {
    speakerWidth = math
        .max(0, (inner - columnGap * (usedColumns - 1)) / usedColumns)
        .floorToDouble();
  } else if (!compact) {
    speakerWidth = _fittedSpeakerWidth(
      inner,
      usedColumns,
      speakerCount,
      viewportHeight,
    );
  }
  final double nameGrowth = _stageTextGrowth(textScale, _kStageLayoutNameLine);
  return StageLayoutMetrics(
    mobile: mobile,
    compact: compact,
    padding: _kStageLayoutPadding,
    inner: inner,
    gap: _kStageLayoutGap,
    columnGap: columnGap,
    titleHeight: mobile ? titleHeight ?? _kStageLayoutMobileTitleHeight : 0,
    headingHeight:
        (mobile
            ? _kStageLayoutMobileHeadingHeight
            : _kStageLayoutHeadingHeight) +
        _stageTextGrowth(textScale, _kStageLayoutHeadingLine),
    speakerColumns: compact
        ? math.max(1, math.min(speakerCount, columns))
        : usedColumns,
    speakerWidth: speakerWidth,
    speakerHeight: compact
        ? _kStageLayoutCompactSpeakerHeight + nameGrowth
        : (speakerWidth * _kStageLayoutSpeakerAspect).roundToDouble(),
    audienceColumns: audienceColumns,
    audienceTileWidth: audienceTileWidth,
    audienceHeight: _kStageLayoutAudienceRow + nameGrowth,
  );
}

double _stageTopPadding(StageLayoutMetrics metrics) => metrics.titleHeight > 0
    ? _kStageLayoutTopPadding
    : _kStageLayoutDesktopTopPadding;

double _stageTitleBlock(StageLayoutMetrics metrics) =>
    metrics.titleHeight > 0 ? metrics.titleHeight + _kStageLayoutTitleGap : 0;

double _stageFilmstripExtent(bool filmstrip) =>
    filmstrip ? voiceFocusDockedFilmstripExtent() : 0;

double stageFocusHeightFor({
  required StageLayoutMetrics metrics,
  required double viewportHeight,
  double noticeHeight = 0,
  bool filmstrip = false,
}) {
  final double strip = _stageFilmstripExtent(filmstrip);
  final double above =
      _stageTopPadding(metrics) + _stageTitleBlock(metrics) + noticeHeight;
  final double below =
      _kStageLayoutFocusGap +
      metrics.headingHeight +
      _kStageLayoutHeadingGap +
      metrics.speakerHeight +
      _kStageLayoutSectionGap +
      metrics.headingHeight +
      _kStageLayoutBottomPadding;
  final double byWidth = metrics.inner * _kStageLayoutSpeakerAspect;
  final double byViewport = math.max(
    _kStageLayoutFocusMinHeight,
    math.min(
      viewportHeight * _kStageLayoutFocusViewportShare,
      viewportHeight - above - below - strip,
    ),
  );
  return (math.min(byWidth, byViewport) + strip).roundToDouble();
}

StageLayout buildStageRows({
  required StageLayoutMetrics metrics,
  required double focusHeight,
  required int speakerCount,
  required int audienceSlots,
  required bool speakersOpen,
  required bool audienceOpen,
  double noticeHeight = 0,
  double bottomReserve = 0,
}) {
  final List<StageLayoutRow> rows = <StageLayoutRow>[];
  double top = _stageTopPadding(metrics);
  if (metrics.titleHeight > 0) {
    rows.add(
      StageLayoutRow(
        kind: StageLayoutRowKind.title,
        top: top,
        height: metrics.titleHeight,
      ),
    );
    top += metrics.titleHeight + _kStageLayoutTitleGap;
  }
  if (noticeHeight > 0) {
    rows.add(
      StageLayoutRow(
        kind: StageLayoutRowKind.notice,
        top: top,
        height: noticeHeight - _kStageLayoutNoticeGap,
      ),
    );
    top += noticeHeight;
  }
  if (focusHeight > 0) {
    top += focusHeight + _kStageLayoutFocusGap;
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
    if (speakerRows == 0 && focusHeight == 0) {
      rows.add(
        StageLayoutRow(
          kind: StageLayoutRowKind.speakerEmpty,
          top: top,
          height: metrics.speakerHeight,
        ),
      );
      top += metrics.speakerHeight;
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
    height:
        top +
        (metrics.mobile
            ? _kStageLayoutMobileBottomPadding
            : _kStageLayoutBottomPadding) +
        bottomReserve,
  );
}

double _stageFocusTop(StageLayoutMetrics metrics, double noticeHeight) =>
    _stageTopPadding(metrics) + _stageTitleBlock(metrics) + noticeHeight;

Rect placeStageFocus({
  required StageLayoutMetrics metrics,
  required double focusHeight,
  required double noticeHeight,
  required double aspect,
  bool filmstrip = false,
}) {
  final double main = focusHeight - _stageFilmstripExtent(filmstrip);
  final double width = math.min(metrics.inner, (main * aspect).roundToDouble());
  final double height = math.min(
    main,
    (metrics.inner / aspect).roundToDouble(),
  );
  return Rect.fromLTWH(
    metrics.padding + ((metrics.inner - width) / 2).floorToDouble(),
    _stageFocusTop(metrics, noticeHeight) +
        ((main - height) / 2).floorToDouble(),
    width,
    height,
  );
}

Rect placeStageFilmstrip({
  required StageLayoutMetrics metrics,
  required double focusHeight,
  required double noticeHeight,
}) {
  final double extent = voiceFocusDockedFilmstripExtent();
  return Rect.fromLTWH(
    0,
    _stageFocusTop(metrics, noticeHeight) +
        focusHeight -
        extent +
        voiceFocusFilmstripGap,
    metrics.inner + metrics.padding * 2,
    extent - voiceFocusFilmstripGap - voiceFocusEmbeddedInset,
  );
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
  return Rect.fromLTWH(
    metrics.padding +
        column * (metrics.audienceTileWidth + _kStageLayoutAudienceTileGap),
    firstRowTop + row * metrics.audienceHeight,
    metrics.audienceTileWidth,
    metrics.audienceHeight - _kStageLayoutAudienceTileGap,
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
