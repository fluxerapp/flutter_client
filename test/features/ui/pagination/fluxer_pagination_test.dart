import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/ui/pagination/fluxer_pagination.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/test_l10n.dart';

Widget _app(Widget child) {
  final colorTheme = buildDarkColorTheme();
  return MaterialApp(
    locale: kTestLocale,
    localizationsDelegates: fluxerLocalizationsDelegates,
    supportedLocales: FluxerLocalizations.supportedLocales,
    theme: buildFluxerTheme(
      colorTheme: colorTheme,
      textTheme: FluxerTextTheme.fromColors(colorTheme),
      layoutTheme: FluxerLayoutTheme.scaled(),
    ),
    home: Scaffold(body: child),
  );
}

void main() {
  testWidgets('page buttons are labelled and select pages', (
    WidgetTester tester,
  ) async {
    final List<int> selected = <int>[];
    await tester.pumpWidget(
      _app(
        FluxerPagination(
          currentPage: 1,
          totalPages: 3,
          onPageSelected: selected.add,
        ),
      ),
    );

    expect(
      find.bySemanticsLabel(testL10n.uiPaginationGoToPage(2)),
      findsOneWidget,
    );
    await tester.tap(find.text('2'));
    await tester.tap(find.text('1'));
    expect(selected, <int>[2]);
  });

  testWidgets('the ellipsis opens a page input that jumps to a page', (
    WidgetTester tester,
  ) async {
    final List<int> selected = <int>[];
    await tester.pumpWidget(
      _app(
        FluxerPagination(
          currentPage: 1,
          totalPages: 40,
          visibleSlots: 7,
          onPageSelected: selected.add,
        ),
      ),
    );

    await tester.tap(find.bySemanticsLabel(testL10n.uiPaginationJumpToPage));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '17');
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pumpAndSettle();

    expect(selected, <int>[17]);
    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('a single page renders nothing', (WidgetTester tester) async {
    await tester.pumpWidget(
      _app(
        FluxerPagination(currentPage: 1, totalPages: 1, onPageSelected: (_) {}),
      ),
    );

    expect(find.text('1'), findsNothing);
  });
}
