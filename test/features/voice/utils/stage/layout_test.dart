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

  test('speaker tiles use a 16:9 height on desktop and 112 when compact', () {
    final StageLayoutMetrics desktop = resolveStageLayoutMetrics(
      containerWidth: 832,
      mobile: false,
      speakerCount: 4,
      viewportHeight: 1000,
    );
    expect(desktop.inner, 800);
    expect(desktop.titleHeight, 0);
    expect(desktop.speakerColumns, 2);
    expect(desktop.speakerWidth, 396);
    expect(desktop.speakerHeight, 223);
    final StageLayoutMetrics mobile = resolveStageLayoutMetrics(
      containerWidth: 375,
      mobile: true,
      speakerCount: 2,
      compact: true,
    );
    expect(mobile.compact, isTrue);
    expect(mobile.titleHeight, 50);
    expect(mobile.speakerHeight, 112);
    expect(mobile.columnGap, 0);
    expect(mobile.audienceColumns, 4);
    expect(mobile.audienceTileWidth, closeTo(79.75, 0.01));
    expect(mobile.speakerColumns, 2);
  });

  test('few speakers on a short viewport are fitted to its height', () {
    final StageLayoutMetrics metrics = resolveStageLayoutMetrics(
      containerWidth: 1600,
      mobile: false,
      speakerCount: 1,
      viewportHeight: 400,
    );
    expect(metrics.speakerColumns, 1);
    expect(metrics.speakerWidth, 398);
    expect(metrics.speakerHeight, 224);
    final StageLayoutMetrics wide = resolveStageLayoutMetrics(
      containerWidth: 1600,
      mobile: false,
      speakerCount: 1,
      viewportHeight: 4000,
    );
    expect(wide.speakerWidth, 960);
  });

  test('a focused tile takes the top of the canvas', () {
    final StageLayoutMetrics metrics = resolveStageLayoutMetrics(
      containerWidth: 1032,
      mobile: false,
      speakerCount: 3,
      focused: true,
      viewportHeight: 800,
    );
    expect(metrics.speakerColumns, 3);
    expect(metrics.speakerWidth, 193);
    final double focus = stageFocusHeightFor(
      metrics: metrics,
      viewportHeight: 800,
    );
    expect(focus, 544);
    final Rect rect = placeStageFocus(
      metrics: metrics,
      focusHeight: focus,
      noticeHeight: 0,
      aspect: 16 / 9,
    );
    expect(rect.height, 544);
    expect(rect.width, 967);
    expect(rect.top, 8);
    expect(rect.left, 16 + 16);
    final StageLayout layout = buildStageRows(
      metrics: metrics,
      focusHeight: focus,
      speakerCount: 0,
      audienceSlots: 0,
      speakersOpen: true,
      audienceOpen: true,
    );
    expect(layout.rows.first.kind, StageLayoutRowKind.speakersHeading);
    expect(layout.rows.first.top, 8 + 544 + 8);
    expect(
      layout.rows.map((StageLayoutRow row) => row.kind),
      isNot(contains(StageLayoutRowKind.speakerEmpty)),
    );
  });

  test('a docked filmstrip sits under the focused tile on touch', () {
    final StageLayoutMetrics metrics = resolveStageLayoutMetrics(
      containerWidth: 375,
      mobile: true,
      speakerCount: 1,
      focused: true,
      viewportHeight: 900,
    );
    final double plain = stageFocusHeightFor(
      metrics: metrics,
      viewportHeight: 900,
    );
    final double docked = stageFocusHeightFor(
      metrics: metrics,
      viewportHeight: 900,
      filmstrip: true,
    );
    expect(docked, plain + voiceFocusDockedFilmstripExtent());
    final Rect main = placeStageFocus(
      metrics: metrics,
      focusHeight: docked,
      noticeHeight: 0,
      aspect: 16 / 9,
      filmstrip: true,
    );
    expect(main.width, 343);
    expect(main.height, 193);
    final Rect strip = placeStageFilmstrip(
      metrics: metrics,
      focusHeight: docked,
      noticeHeight: 0,
    );
    expect(strip.left, 0);
    expect(strip.width, 375);
    expect(strip.height, 76);
    expect(strip.top, main.bottom + voiceFocusFilmstripGap);
    expect(strip.bottom + voiceFocusEmbeddedInset, 24 + 50 + 16 + docked);
  });

  test('section headings are touch sized on mobile', () {
    expect(
      resolveStageLayoutMetrics(
        containerWidth: 375,
        mobile: true,
        speakerCount: 1,
      ).headingHeight,
      48,
    );
    expect(
      resolveStageLayoutMetrics(
        containerWidth: 1032,
        mobile: false,
        speakerCount: 1,
      ).headingHeight,
      40,
    );
  });

  test('the invite notice and start prompt reserve space', () {
    final StageLayoutMetrics metrics = resolveStageLayoutMetrics(
      containerWidth: 832,
      mobile: false,
      speakerCount: 1,
      viewportHeight: 800,
    );
    final StageLayout plain = buildStageRows(
      metrics: metrics,
      focusHeight: 0,
      speakerCount: 1,
      audienceSlots: 4,
      speakersOpen: true,
      audienceOpen: true,
    );
    final StageLayout notice = buildStageRows(
      metrics: metrics,
      focusHeight: 0,
      speakerCount: 1,
      audienceSlots: 4,
      speakersOpen: true,
      audienceOpen: true,
      noticeHeight: 56,
      bottomReserve: 96,
    );
    expect(notice.rows.first.kind, StageLayoutRowKind.notice);
    expect(notice.rows.first.top, 8);
    expect(notice.rows.first.height, 48);
    expect(notice.rows[1].top, plain.rows.first.top + 56);
    expect(notice.height, plain.height + 56 + 96);
  });

  test('rows stack title, headings, speakers and audience', () {
    final StageLayoutMetrics metrics = resolveStageLayoutMetrics(
      containerWidth: 375,
      mobile: true,
      speakerCount: 2,
      compact: true,
    );
    final StageLayout layout = buildStageRows(
      metrics: metrics,
      focusHeight: 0,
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
    expect(layout.rows.last.height, 3 * metrics.audienceHeight);
    expect(layout.rows[1].top, 24 + 50 + 16);
    expect(layout.height, layout.rows.last.top + layout.rows.last.height + 40);
    final StageLayout collapsed = buildStageRows(
      metrics: metrics,
      focusHeight: 0,
      speakerCount: 2,
      audienceSlots: 10,
      speakersOpen: false,
      audienceOpen: false,
    );
    expect(collapsed.rows, hasLength(4));
    expect(collapsed.rows.last.collapsed, isTrue);
    expect(
      collapsed.height,
      collapsed.rows[2].top + metrics.headingHeight + 40,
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
    expect(metrics.audienceColumns, 12);
    expect(
      visibleStageAudienceRange(
        metrics: metrics,
        firstRowTop: 400,
        scrollTop: 0,
        viewportHeight: 600,
        slots: 1000,
      ),
      (0, 47),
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
}
