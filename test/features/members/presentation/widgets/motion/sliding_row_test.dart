import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/members/presentation/widgets/motion/sliding_row.dart';
import 'package:fluxer_app/material_ui.dart';

Widget _app({required int seq, double slideFrom = 0, bool entering = false}) {
  final colorTheme = buildDarkColorTheme();
  return MaterialApp(
    theme: buildFluxerTheme(
      colorTheme: colorTheme,
      textTheme: FluxerTextTheme.fromColors(colorTheme),
      layoutTheme: FluxerLayoutTheme.scaled(),
    ),
    home: Scaffold(
      body: MemberListSlidingRow(
        motionSeq: seq,
        slideFrom: slideFrom,
        entering: entering,
        child: const SizedBox(height: 40, child: Text('row')),
      ),
    ),
  );
}

double _offsetY(WidgetTester tester) => tester
    .widget<Transform>(
      find.ancestor(of: find.text('row'), matching: find.byType(Transform)),
    )
    .transform
    .getTranslation()
    .y;

double _opacity(WidgetTester tester) => tester
    .widget<Opacity>(
      find.ancestor(of: find.text('row'), matching: find.byType(Opacity)),
    )
    .opacity;

void main() {
  testWidgets('slides from the old position back into place', (tester) async {
    await tester.pumpWidget(_app(seq: 0));
    expect(_offsetY(tester), 0);

    await tester.pumpWidget(_app(seq: 1, slideFrom: -40));
    expect(_offsetY(tester), -40);

    await tester.pump(const Duration(milliseconds: 80));
    expect(_offsetY(tester), allOf(greaterThan(-40), lessThan(0)));

    await tester.pumpAndSettle();
    expect(_offsetY(tester), 0);
    expect(_opacity(tester), 1);
  });

  testWidgets('keeps sliding from where it is when moved again', (
    tester,
  ) async {
    await tester.pumpWidget(_app(seq: 0));
    await tester.pumpWidget(_app(seq: 1, slideFrom: -40));
    await tester.pump(const Duration(milliseconds: 80));
    final double midway = _offsetY(tester);

    await tester.pumpWidget(_app(seq: 2, slideFrom: 40));
    expect(_offsetY(tester), closeTo(midway + 40, 0.001));

    await tester.pumpAndSettle();
    expect(_offsetY(tester), 0);
  });

  testWidgets('fades in entering rows', (tester) async {
    await tester.pumpWidget(_app(seq: 1, entering: true));
    expect(_opacity(tester), 0);

    await tester.pump(const Duration(milliseconds: 80));
    expect(_opacity(tester), allOf(greaterThan(0), lessThan(1)));

    await tester.pumpAndSettle();
    expect(_opacity(tester), 1);
  });

  testWidgets('a rebuild without new motion does not restart', (tester) async {
    await tester.pumpWidget(_app(seq: 3));
    await tester.pumpWidget(_app(seq: 3, slideFrom: -40));

    expect(_offsetY(tester), 0);
    await tester.pump(const Duration(milliseconds: 80));
    expect(_offsetY(tester), 0);
  });
}
