import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout_metrics.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout_row.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout_row_kind.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/focus_layout_metrics.dart';
import 'package:fluxer_app/features/voice/utils/stage/layout.dart';

void main() {
  test('desktop columns follow the inner width breakpoints', () {
    int columnsFor(double width, {bool panelOpen = false}) =>
        resolveStageLayoutMetrics(
          containerWidth: width,
          mobile: false,
          speakerCount: 8,
          panelOpen: panelOpen,
        ).speakerColumns;
    expect(columnsFor(400 + 32), 1);
    expect(columnsFor(600 + 32), 2);
    expect(columnsFor(800 + 32), 3);
    expect(columnsFor(1000 + 32), 4);
    expect(columnsFor(1000 + 32, panelOpen: true), 3);
    expect(stageBalancedColumns(5, 4), 3);
    expect(stageBalancedColumns(2, 4), 2);
    expect(stageBalancedColumns(0, 4), 1);
  });

  test('speaker tiles use a 16:9 height on desktop and 112 on mobile', () {
    final StageLayoutMetrics desktop = resolveStageLayoutMetrics(
      containerWidth: 832,
      mobile: false,
      speakerCount: 4,
    );
    expect(desktop.inner, 800);
    expect(desktop.speakerWidth, 261);
    expect(desktop.speakerHeight, 147);
    final StageLayoutMetrics mobile = resolveStageLayoutMetrics(
      containerWidth: 375,
      mobile: true,
      speakerCount: 2,
    );
    expect(mobile.speakerHeight, 112);
    expect(mobile.columnGap, 0);
    expect(mobile.audienceColumns, 3);
    expect(mobile.speakerColumns, 2);
  });

  test('rows stack title, headings, speakers and audience', () {
    final StageLayoutMetrics metrics = resolveStageLayoutMetrics(
      containerWidth: 832,
      mobile: false,
      speakerCount: 2,
    );
    final StageLayout layout = buildStageRows(
      metrics: metrics,
      mediaHeight: 0,
      speakerCount: 2,
      audienceSlots: 10,
      speakersOpen: true,
      audienceOpen: true,
    );
    final List<StageLayoutRowKind> kinds = <StageLayoutRowKind>[
      for (final StageLayoutRow row in layout.rows) row.kind,
    ];
    expect(kinds.first, StageLayoutRowKind.title);
    expect(kinds[1], StageLayoutRowKind.speakersHeading);
    expect(kinds[2], StageLayoutRowKind.speakerRow);
    expect(kinds[3], StageLayoutRowKind.audienceHeading);
    expect(kinds.last, StageLayoutRowKind.audienceGrid);
    expect(layout.rows.last.height, 2 * metrics.audienceHeight);
    expect(layout.rows[1].top, 24 + 54 + 16);
    final StageLayout collapsed = buildStageRows(
      metrics: metrics,
      mediaHeight: 0,
      speakerCount: 2,
      audienceSlots: 10,
      speakersOpen: false,
      audienceOpen: false,
    );
    expect(collapsed.rows, hasLength(4));
    expect(collapsed.rows.last.collapsed, isTrue);
    expect(
      collapsed.height,
      collapsed.rows[2].top + metrics.headingHeight + 16,
    );
  });

  test('speakers in a short row are centred', () {
    final StageLayoutMetrics metrics = resolveStageLayoutMetrics(
      containerWidth: 832,
      mobile: false,
      speakerCount: 5,
    );
    final Rect last = placeStageSpeaker(
      metrics: metrics,
      firstRowTop: 0,
      index: 4,
      count: 5,
    );
    final Rect first = placeStageSpeaker(
      metrics: metrics,
      firstRowTop: 0,
      index: 0,
      count: 5,
    );
    expect(last.top, metrics.speakerHeight + metrics.gap);
    expect(last.left, greaterThan(first.left));
  });

  test('visible audience range adds one row of overscan', () {
    final StageLayoutMetrics metrics = resolveStageLayoutMetrics(
      containerWidth: 1052,
      mobile: false,
      speakerCount: 0,
    );
    expect(metrics.audienceColumns, 10);
    expect(
      visibleStageAudienceRange(
        metrics: metrics,
        firstRowTop: 400,
        scrollTop: 0,
        viewportHeight: 600,
        slots: 1000,
      ),
      (0, 49),
    );
    expect(
      visibleStageAudienceRange(
        metrics: metrics,
        firstRowTop: 0,
        scrollTop: 0,
        viewportHeight: 600,
        slots: 0,
      ),
      (0, -1),
    );
  });

  test('a media slot with a filmstrip grows by one docked strip', () {
    final StageLayoutMetrics phone = resolveStageLayoutMetrics(
      containerWidth: 375,
      mobile: true,
      speakerCount: 1,
    );
    final double single = stageMediaHeight(metrics: phone, viewportHeight: 700);
    final double strip = stageMediaHeight(
      metrics: phone,
      viewportHeight: 700,
      filmstrip: true,
    );
    expect(strip - single, 94);
    expect(voiceFocusEmbeddedLandscape(Size(phone.inner, strip)), isFalse);
  });
}
