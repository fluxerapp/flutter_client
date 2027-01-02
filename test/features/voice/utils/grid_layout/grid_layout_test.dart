import 'dart:math' as math;
import 'dart:ui' show Offset, Rect, Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_layout.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/shares_first.dart';

const double _epsilon = 0.001;

double _usedWidth(VoiceGridPackedLayoutMetrics packed) {
  final VoiceGridLayoutMetrics metrics = packed.metrics;
  return metrics.sidePadding * 2 +
      metrics.tileWidth * metrics.columns +
      metrics.gap * (metrics.columns - 1);
}

double _usedHeight(VoiceGridPackedLayoutMetrics packed) {
  final VoiceGridLayoutMetrics metrics = packed.metrics;
  final int rows = voiceGridRowCount(packed.visibleTileCount, metrics.columns);
  return metrics.verticalPadding * 2 +
      metrics.tileHeight * rows +
      metrics.gap * (rows - 1);
}

void main() {
  group('voiceGridPlacedTileSize', () {
    test('caps a lone avatar tile on large stages', () {
      final ({double width, double height}) placed = voiceGridPlacedTileSize(
        cellWidth: 1100,
        cellHeight: 900,
        tileCount: 1,
        squareTile: true,
      );
      expect(placed.width, voiceGridMaxSquareTileSidePx);
      expect(placed.height, voiceGridMaxSquareTileSidePx);
    });

    test('caps wide grid cells without affecting phone-sized tiles', () {
      final ({double width, double height}) placed = voiceGridPlacedTileSize(
        cellWidth: 900,
        cellHeight: 700,
        tileCount: 4,
        squareTile: false,
      );
      expect(placed.width, lessThan(voiceGridMaxTileWidthPx));
      expect(placed.height, closeTo(voiceGridMaxTileHeightPx, 0.01));
      expect(placed.width / placed.height, closeTo(900 / 700, 0.01));

      final ({double width, double height}) phone = voiceGridPlacedTileSize(
        cellWidth: 360,
        cellHeight: 200,
        tileCount: 2,
        squareTile: false,
      );
      expect(phone.width, 360);
      expect(phone.height, 200);
    });
  });

  group('voiceGridFitAspect', () {
    test('centers a 16:9 box in a tall cell', () {
      final Rect fitted = voiceGridFitAspect(
        const Rect.fromLTWH(0, 100, 320, 480),
        16 / 9,
      );
      expect(fitted.width, 320);
      expect(fitted.height, closeTo(180, _epsilon));
      expect(fitted.center, const Offset(160, 340));
    });

    test('centers a 16:9 box in a wide cell', () {
      final Rect fitted = voiceGridFitAspect(
        const Rect.fromLTWH(0, 0, 800, 180),
        16 / 9,
      );
      expect(fitted.height, 180);
      expect(fitted.width, closeTo(320, _epsilon));
      expect(fitted.left, closeTo(240, _epsilon));
    });
  });

  group('voiceGridRowCount', () {
    test('emits stable row counts for every selectable column count', () {
      expect(
        <int, int>{
          1: voiceGridRowCount(0, 1),
          2: voiceGridRowCount(0, 2),
          3: voiceGridRowCount(0, 3),
          4: voiceGridRowCount(0, 4),
        },
        <int, int>{1: 1, 2: 1, 3: 1, 4: 1},
      );
      expect(
        <int, int>{
          1: voiceGridRowCount(5, 1),
          2: voiceGridRowCount(5, 2),
          3: voiceGridRowCount(5, 3),
          4: voiceGridRowCount(5, 4),
        },
        <int, int>{1: 5, 2: 3, 3: 2, 4: 2},
      );
      expect(
        <int, int>{
          1: voiceGridRowCount(10, 1),
          2: voiceGridRowCount(10, 2),
          3: voiceGridRowCount(10, 3),
          4: voiceGridRowCount(10, 4),
        },
        <int, int>{1: 10, 2: 5, 3: 4, 4: 3},
      );
    });
  });

  group('voiceGridColumnCount', () {
    test('matches the intended column breakpoints exactly', () {
      expect(
        voiceGridColumnCount(
          tileCount: 1,
          containerWidth: 1920,
          containerHeight: 1080,
        ),
        1,
      );
      expect(
        voiceGridColumnCount(
          tileCount: 2,
          containerWidth: 519,
          containerHeight: 800,
        ),
        1,
      );
      expect(
        voiceGridColumnCount(
          tileCount: 2,
          containerWidth: 520,
          containerHeight: 260,
        ),
        2,
      );
      expect(
        voiceGridColumnCount(
          tileCount: 5,
          containerWidth: 859,
          containerHeight: 800,
        ),
        2,
      );
      expect(
        voiceGridColumnCount(
          tileCount: 5,
          containerWidth: 860,
          containerHeight: 360,
        ),
        3,
      );
      expect(
        voiceGridColumnCount(
          tileCount: 10,
          containerWidth: 1179,
          containerHeight: 800,
        ),
        3,
      );
      expect(
        voiceGridColumnCount(
          tileCount: 10,
          containerWidth: 1180,
          containerHeight: 460,
        ),
        4,
      );
    });
  });

  group('resolveVoiceGridPackedLayoutMetrics', () {
    test('stacks two portrait tiles instead of side-by-side strips', () {
      final VoiceGridPackedLayoutMetrics packed =
          resolveVoiceGridPackedLayoutMetrics(
            tileCount: 2,
            containerWidth: 390,
            containerHeight: 700,
            compact: true,
          );
      expect(packed.visibleTileCount, 2);
      expect(packed.metrics.columns, 1);
      expect(
        voiceGridRowCount(packed.visibleTileCount, packed.metrics.columns),
        2,
      );
    });

    test('limits visible tiles before they fall below the minimum size', () {
      final int capacity = resolveVoiceGridPackedLayoutMetrics(
        tileCount: 64,
        containerWidth: 800,
        containerHeight: 450,
      ).visibleTileCount;
      final VoiceGridMinTileSize minSize = voiceGridMinTileSize();
      final VoiceGridPackedLayoutMetrics packed =
          resolveVoiceGridPackedLayoutMetrics(
            tileCount: 64,
            containerWidth: 800,
            containerHeight: 450,
          );
      expect(capacity, greaterThan(0));
      expect(capacity, lessThan(64));
      expect(packed.visibleTileCount, capacity);
      expect(
        packed.metrics.tileWidth,
        greaterThanOrEqualTo(minSize.minTileWidth - _epsilon),
      );
      expect(
        packed.metrics.tileHeight,
        greaterThanOrEqualTo(minSize.minTileHeight - _epsilon),
      );

      final VoiceGridPackedLayoutMetrics wide =
          resolveVoiceGridPackedLayoutMetrics(
            tileCount: 24,
            containerWidth: 1920,
            containerHeight: 1080,
          );
      expect(wide.visibleTileCount, 24);
      expect(
        wide.metrics.columns,
        greaterThan(voiceGridColumnRules.first.columns),
      );

      expect(
        resolveVoiceGridPackedLayoutMetrics(
          tileCount: 10,
          containerWidth: voiceGridMinTileWidthPx / 2,
          containerHeight: 90,
        ).visibleTileCount,
        0,
      );
    });

    test('does not force an oversized fallback tile when none fit', () {
      final VoiceGridPackedLayoutMetrics packed =
          resolveVoiceGridPackedLayoutMetrics(
            tileCount: 8,
            containerWidth: 640,
            containerHeight: 0,
            compact: true,
          );
      expect(packed.visibleTileCount, 0);
      expect(packed.metrics.tileWidth, 0);
      expect(packed.metrics.tileHeight, 0);
    });

    test('packs compact tiles across a wide short viewport', () {
      final VoiceGridPackedLayoutMetrics packed =
          resolveVoiceGridPackedLayoutMetrics(
            tileCount: 64,
            containerWidth: 1920,
            containerHeight: 120,
            compact: true,
          );
      expect(packed.visibleTileCount, greaterThan(8));
      expect(packed.metrics.columns, packed.visibleTileCount);
      expect(
        voiceGridRowCount(packed.visibleTileCount, packed.metrics.columns),
        1,
      );
      expect(
        packed.metrics.tileWidth,
        greaterThanOrEqualTo(voiceGridCompactMinTileWidthPx - _epsilon),
      );
      expect(_usedWidth(packed), lessThanOrEqualTo(1920 + _epsilon));
      expect(_usedHeight(packed), lessThanOrEqualTo(120 + _epsilon));
    });

    test('packs compact tiles down a tall narrow viewport', () {
      final VoiceGridPackedLayoutMetrics packed =
          resolveVoiceGridPackedLayoutMetrics(
            tileCount: 64,
            containerWidth: 180,
            containerHeight: 1200,
            compact: true,
          );
      expect(packed.visibleTileCount, greaterThan(8));
      expect(packed.metrics.columns, 1);
      expect(
        voiceGridRowCount(packed.visibleTileCount, packed.metrics.columns),
        packed.visibleTileCount,
      );
      expect(
        packed.metrics.tileWidth,
        greaterThanOrEqualTo(voiceGridCompactMinTileWidthPx - _epsilon),
      );
      expect(_usedWidth(packed), lessThanOrEqualTo(180 + _epsilon));
      expect(_usedHeight(packed), lessThanOrEqualTo(1200 + _epsilon));
    });
  });

  group('resolveVoiceGridCompactLayout', () {
    test('stacks two people as squares', () {
      final VoiceGridCompactLayout layout = resolveVoiceGridCompactLayout(
        cameraCount: 2,
        screenShareCount: 0,
        containerWidth: 390,
        containerHeight: 700,
      );
      expect(layout.rects, hasLength(2));
      final Rect first = layout.rects[0];
      final Rect second = layout.rects[1];
      expect(first.width, closeTo(first.height, 0.51));
      expect(second.width, closeTo(first.width, 0.51));
      expect(second.left, closeTo(first.left, 0.51));
      expect(second.top, greaterThan(first.bottom));
      expect(first.width, lessThan(366));
      expect(layout.fits, isTrue);
    });

    test('uses two columns of squares for four and five people', () {
      final VoiceGridCompactLayout four = resolveVoiceGridCompactLayout(
        cameraCount: 4,
        screenShareCount: 0,
        containerWidth: 390,
        containerHeight: 700,
      );
      expect(four.rects[1].left, greaterThan(four.rects[0].right - _epsilon));
      expect(four.rects[1].top, closeTo(four.rects[0].top, 0.51));
      expect(four.rects[2].top, greaterThan(four.rects[0].bottom));
      expect(four.rects[0].width, closeTo(four.rects[0].height, 0.51));
      expect(four.rects[3].width, closeTo(four.rects[0].width, 0.51));

      final VoiceGridCompactLayout five = resolveVoiceGridCompactLayout(
        cameraCount: 5,
        screenShareCount: 0,
        containerWidth: 390,
        containerHeight: 700,
      );
      expect(five.rects, hasLength(5));
      expect(five.rects[1].left, greaterThan(five.rects[0].right - _epsilon));
      expect(five.rects[4].width, closeTo(five.rects[0].width, 0.51));
      expect(five.rects[4].height, closeTo(five.rects[4].width, 0.51));
      expect(five.rects[4].left, greaterThan(five.rects[0].left + 1));
      expect(five.rects[4].top, greaterThan(five.rects[2].top));
    });

    test('puts a wide first stream above smaller streams and cameras', () {
      final VoiceGridCompactLayout layout = resolveVoiceGridCompactLayout(
        cameraCount: 4,
        screenShareCount: 3,
        containerWidth: 390,
        containerHeight: 700,
      );
      expect(layout.fits, isTrue);
      expect(layout.rects, hasLength(7));
      final List<Rect> shares = layout.rects.take(3).toList();
      final List<Rect> cameras = layout.rects.skip(3).toList();
      for (final Rect share in shares) {
        expect(share.width / share.height, closeTo(16 / 9, 0.05));
      }
      expect(shares[0].width, closeTo(366, 1));
      expect(shares[1].top, greaterThan(shares[0].bottom));
      expect(shares[2].top, shares[1].top);
      expect(shares[1].width, lessThan(shares[0].width / 2 + _epsilon));
      for (final Rect camera in cameras) {
        expect(camera.top, greaterThan(shares[1].bottom));
        expect(camera.bottom, lessThanOrEqualTo(700));
      }
    });

    test('uses three columns once seven people are in the call', () {
      final VoiceGridCompactLayout layout = resolveVoiceGridCompactLayout(
        cameraCount: 7,
        screenShareCount: 0,
        containerWidth: 390,
        containerHeight: 700,
      );
      expect(
        layout.rects[1].left,
        greaterThan(layout.rects[0].right - _epsilon),
      );
      expect(
        layout.rects[2].left,
        greaterThan(layout.rects[1].right - _epsilon),
      );
      expect(layout.rects[2].top, closeTo(layout.rects[0].top, 0.51));
      expect(layout.rects[0].width, closeTo(layout.rects[0].height, 0.51));
    });

    test('uses more columns before it gives up on a short screen', () {
      final VoiceGridCompactLayout layout = resolveVoiceGridCompactLayout(
        cameraCount: 5,
        screenShareCount: 0,
        containerWidth: 320,
        containerHeight: 400,
      );
      expect(layout.fits, isTrue);
      expect(layout.rects[2].top, layout.rects[0].top);
    });
  });

  group('resolveVoiceGridCompactPages', () {
    List<VoiceGridCompactPage> pages(int cameras, int shares, double height) =>
        resolveVoiceGridCompactPages(
          cameraCount: cameras,
          screenShareCount: shares,
          containerWidth: 390,
          containerHeight: height,
          pagerHeight: 24,
        );

    test('keeps a call that fits on one page', () {
      expect(pages(5, 0, 640), hasLength(1));
      expect(pages(4, 3, 700), hasLength(1));
    });

    test('pages a big call without dropping or squashing anyone', () {
      for (final (int cameras, int shares) in <(int, int)>[
        (20, 0),
        (50, 0),
        (20, 2),
        (9, 4),
      ]) {
        final List<VoiceGridCompactPage> result = pages(cameras, shares, 600);
        expect(result.length, greaterThan(1));
        expect(
          result.fold(0, (int n, VoiceGridCompactPage p) => n + p.cameraCount),
          cameras,
        );
        expect(
          result.fold(
            0,
            (int n, VoiceGridCompactPage p) => n + p.screenShareCount,
          ),
          shares,
        );
        for (final VoiceGridCompactPage page in result) {
          expect(page.layout.fits, isTrue);
          for (final Rect rect in page.layout.rects) {
            expect(rect.height, greaterThanOrEqualTo(80));
            expect(rect.bottom, lessThanOrEqualTo(577));
          }
        }
      }
    });

    for (final Size size in const <Size>[
      Size(320, 400),
      Size(375, 560),
      Size(390, 660),
      Size(392, 640),
      Size(430, 740),
    ]) {
      test('two streams match each other and the cameras at $size', () {
        final List<Rect> rects = resolveVoiceGridCompactLayout(
          cameraCount: 4,
          screenShareCount: 2,
          containerWidth: size.width,
          containerHeight: size.height,
        ).rects;
        expect(rects[1].size, rects[0].size);
        expect(rects[1].left, rects[0].left);
        expect(rects[0].left, closeTo(rects[2].left, 1));
        expect(rects[0].right, closeTo(rects[3].right, 1));
      });
    }

    for (final Size size in const <Size>[Size(834, 1050), Size(1194, 680)]) {
      test('tablet streams line up with the cameras at $size', () {
        final List<Rect> rects = resolveVoiceGridSharesFirstRects(
          screenShareCount: 2,
          cameraCount: 4,
          size: size,
        );
        double left(Iterable<Rect> tiles) =>
            tiles.map((Rect r) => r.left).reduce(math.min);
        double right(Iterable<Rect> tiles) =>
            tiles.map((Rect r) => r.right).reduce(math.max);
        final Iterable<Rect> streams = rects.take(2);
        final Iterable<Rect> cameras = rects.skip(2);
        expect(left(streams), closeTo(left(cameras), 0.01));
        expect(right(streams), closeTo(right(cameras), 0.01));
        expect(right(cameras), lessThanOrEqualTo(size.width));
        expect(rects.last.bottom, lessThanOrEqualTo(size.height));
      });
    }

    test('an open Duo uses its width for the streams and one camera row', () {
      const Size stage = Size(867, 467);
      final List<Rect> rects = resolveVoiceGridSharesFirstRects(
        screenShareCount: 2,
        cameraCount: 4,
        size: stage,
      );
      expect(rects.take(2).map((Rect r) => r.top).toSet(), hasLength(1));
      expect(rects.skip(2).map((Rect r) => r.top).toSet(), hasLength(1));
      expect(
        rects.last.right - rects.first.left,
        greaterThan(stage.width * 0.9),
      );
    });

    test('one stream on a wide short stage has the cameras beside it', () {
      const Size stage = Size(867, 467);
      final List<Rect> rects = resolveVoiceGridSharesFirstRects(
        screenShareCount: 1,
        cameraCount: 4,
        size: stage,
      );
      expect(rects.first.width, greaterThan(stage.width * 0.7));
      for (final Rect camera in rects.skip(1)) {
        expect(camera.left, greaterThan(rects.first.right));
        expect(camera.right, lessThanOrEqualTo(stage.width));
      }
      expect(rects[1].top, closeTo(rects.first.top, 0.01));
      expect(rects.last.bottom, closeTo(rects.first.bottom, 0.01));
    });
  });
}
