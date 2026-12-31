import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/ui/popout/fluxer_popout.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Widget buildTestApp(Widget child) {
  final colorTheme = buildDarkColorTheme();
  return MaterialApp(
    theme: buildFluxerTheme(
      colorTheme: colorTheme,
      textTheme: FluxerTextTheme.fromColors(colorTheme),
      layoutTheme: FluxerLayoutTheme.scaled(),
    ),
    localizationsDelegates: FluxerLocalizations.localizationsDelegates,
    supportedLocales: FluxerLocalizations.supportedLocales,
    home: Scaffold(body: child),
  );
}

void main() {
  group('FluxerPopout', () {
    testWidgets('open popout keeps anchor and content in the semantics tree', (
      tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      await tester.pumpWidget(
        buildTestApp(
          FluxerPopout(
            semanticLabel: 'Probe popup',
            anchorBuilder: (context, toggle) =>
                TextButton(onPressed: toggle, child: const Text('Anchor')),
            contentBuilder: (context, close) => const Text('Popout Content'),
          ),
        ),
      );
      await tester.tap(find.text('Anchor'));
      await tester.pumpAndSettle();

      final List<String> labels = tester.semantics
          .simulatedAccessibilityTraversal()
          .map((node) => node.label)
          .toList();
      expect(labels, containsAllInOrder(<String>['Anchor', 'Popout Content']));
      handle.dispose();
    });

    testWidgets('content is not visible initially', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          FluxerPopout(
            anchorBuilder: (context, toggle) =>
                TextButton(onPressed: toggle, child: const Text('Anchor')),
            contentBuilder: (context, close) => const Padding(
              padding: EdgeInsets.all(8),
              child: Text('Popout Content'),
            ),
          ),
        ),
      );

      expect(find.text('Anchor'), findsOneWidget);
      expect(find.text('Popout Content'), findsNothing);
    });

    testWidgets('shows content when anchor is tapped', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          FluxerPopout(
            anchorBuilder: (context, toggle) =>
                TextButton(onPressed: toggle, child: const Text('Anchor')),
            contentBuilder: (context, close) => const Padding(
              padding: EdgeInsets.all(8),
              child: Text('Popout Content'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Anchor'));
      await tester.pumpAndSettle();

      expect(find.text('Popout Content'), findsOneWidget);
    });

    testWidgets('a rising popout never covers its anchor', (tester) async {
      tester.view
        ..physicalSize = const Size(800, 600)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        buildTestApp(
          Align(
            alignment: Alignment.bottomCenter,
            child: FluxerPopout(
              rises: true,
              position: FluxerPopoutPosition.above,
              anchorBuilder: (context, toggle) =>
                  TextButton(onPressed: toggle, child: const Text('Anchor')),
              contentBuilder: (context, close) => const SingleChildScrollView(
                child: SizedBox(height: 2000, child: Text('Tall')),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Anchor'));
      await tester.pumpAndSettle();
      expect(
        tester.getBottomLeft(find.byType(SingleChildScrollView)).dy,
        lessThanOrEqualTo(tester.getTopLeft(find.byType(TextButton)).dy),
      );
      expect(
        tester.getTopLeft(find.byType(SingleChildScrollView)).dy,
        greaterThanOrEqualTo(0),
      );
    });

    testWidgets('dismiss barrier closes the popout', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          FluxerPopout(
            anchorBuilder: (context, toggle) =>
                TextButton(onPressed: toggle, child: const Text('Anchor')),
            contentBuilder: (context, close) => const Padding(
              padding: EdgeInsets.all(8),
              child: Text('Popout Content'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Anchor'));
      await tester.pumpAndSettle();
      expect(find.text('Popout Content'), findsOneWidget);

      await tester.tapAt(const Offset(700, 500));
      await tester.pumpAndSettle();
      expect(find.text('Popout Content'), findsNothing);
    });

    testWidgets('close callback hides content', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          FluxerPopout(
            anchorBuilder: (context, toggle) =>
                TextButton(onPressed: toggle, child: const Text('Anchor')),
            contentBuilder: (context, close) =>
                TextButton(onPressed: close, child: const Text('Close Me')),
          ),
        ),
      );

      await tester.tap(find.text('Anchor'));
      await tester.pumpAndSettle();
      expect(find.text('Close Me'), findsOneWidget);

      await tester.tap(find.text('Close Me'));
      await tester.pumpAndSettle();
      expect(find.text('Close Me'), findsNothing);
    });
  });
}
