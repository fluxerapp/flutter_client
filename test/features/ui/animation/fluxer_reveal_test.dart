import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_fade_switcher.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_reveal.dart';
import 'package:fluxer_app/material_ui.dart';

void main() {
  Widget app(Widget child, {bool still = false}) => Directionality(
    textDirection: TextDirection.ltr,
    child: MediaQuery(
      data: MediaQueryData(disableAnimations: still),
      child: Align(alignment: Alignment.topLeft, child: child),
    ),
  );

  double heightOf(WidgetTester tester) =>
      tester.getSize(find.byType(FluxerReveal)).height;

  testWidgets('makes room for what appears and keeps it until it is gone', (
    WidgetTester tester,
  ) async {
    const Widget row = SizedBox(height: 40, child: Text('row'));
    await tester.pumpWidget(app(const FluxerReveal(child: null)));
    expect(heightOf(tester), 0);
    await tester.pumpWidget(app(const FluxerReveal(child: row)));
    await tester.pump(const Duration(milliseconds: 100));
    expect(heightOf(tester), allOf(greaterThan(0), lessThan(40)));
    await tester.pumpAndSettle();
    expect(heightOf(tester), 40);
    await tester.pumpWidget(app(const FluxerReveal(child: null)));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('row'), findsOneWidget);
    expect(find.semantics.byLabel('row'), findsNothing);
    await tester.pumpAndSettle();
    expect(find.text('row'), findsNothing);
    expect(heightOf(tester), 0);
  });

  testWidgets('changes at once without animations', (
    WidgetTester tester,
  ) async {
    const Widget row = SizedBox(height: 40);
    await tester.pumpWidget(app(const FluxerReveal(child: null), still: true));
    await tester.pumpWidget(app(const FluxerReveal(child: row), still: true));
    expect(heightOf(tester), 40);
    await tester.pumpWidget(app(const FluxerReveal(child: null), still: true));
    expect(heightOf(tester), 0);
  });

  testWidgets('only the new text is read out while texts swap', (
    WidgetTester tester,
  ) async {
    Widget label(String text) =>
        app(FluxerFadeSwitcher(value: text, child: Text(text)));
    await tester.pumpWidget(label('before'));
    await tester.pumpWidget(label('after'));
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.text('before'), findsOneWidget);
    expect(find.bySemanticsLabel('before'), findsNothing);
    expect(find.bySemanticsLabel('after'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('before'), findsNothing);
  });
}
