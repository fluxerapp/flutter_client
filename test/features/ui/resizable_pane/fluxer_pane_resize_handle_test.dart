import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/resizable_pane/fluxer_pane_resize_handle.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';

void main() {
  Future<List<double>> pump(
    WidgetTester tester, {
    TextDirection direction = TextDirection.ltr,
    List<int>? ends,
  }) async {
    final List<double> widths = <double>[];
    await tester.pumpWidget(
      pumpFluxerApp(
        child: Directionality(
          textDirection: direction,
          child: Center(
            child: SizedBox(
              height: 200,
              child: FluxerPaneResizeHandle(
                width: 400,
                label: testL10n.tabsSplitResize,
                percentOf: (double width) => (width / 8).round(),
                onResize: widths.add,
                onResizeEnd: () => ends?.add(1),
              ),
            ),
          ),
        ),
      ),
    );
    return widths;
  }

  testWidgets('is an adjustable control with a label and value', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pump(tester);
    expect(
      tester.getSemantics(find.byType(FluxerPaneResizeHandle)),
      matchesSemantics(
        label: testL10n.tabsSplitResize,
        value: '50%',
        increasedValue: '52%',
        decreasedValue: '48%',
        isSlider: true,
        hasIncreaseAction: true,
        hasDecreaseAction: true,
        isFocusable: true,
        hasFocusAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('arrow keys grow toward the start side', (tester) async {
    final List<int> ends = <int>[];
    final List<double> widths = await pump(tester, ends: ends);
    Focus.of(tester.element(find.byType(MouseRegion).last)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    expect(widths, <double>[416, 384]);
    expect(ends, hasLength(2));
  });

  testWidgets('right to left flips the arrow keys', (tester) async {
    final List<double> widths = await pump(
      tester,
      direction: TextDirection.rtl,
    );
    Focus.of(tester.element(find.byType(MouseRegion).last)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    expect(widths, <double>[416]);
  });

  testWidgets('dragging toward the start grows the pane', (tester) async {
    final List<int> ends = <int>[];
    final List<double> widths = await pump(tester, ends: ends);
    await tester.drag(
      find.byType(FluxerPaneResizeHandle),
      const Offset(-60, 0),
      touchSlopX: 0,
    );
    await tester.pump();
    expect(widths.last, greaterThan(400));
    expect(ends, hasLength(1));
  });
}
