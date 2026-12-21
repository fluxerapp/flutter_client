import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/add_link/dialog.dart';
import 'package:fluxer_app/features/favorites/providers/links_provider.dart';
import 'package:fluxer_app/features/favorites/utils/links.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

Future<void> _open(
  WidgetTester tester, {
  List<String> links = const <String>[],
  List<FavoriteLinkFailure> failures = const <FavoriteLinkFailure>[],
}) async {
  tester.view.physicalSize = const Size(1200, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      child: Scaffold(
        body: Builder(
          builder: (BuildContext context) => TextButton(
            onPressed: () =>
                showAddFavoriteLinks(context, links: links, failures: failures),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

FluxerButton _addButton(WidgetTester tester) => tester.widget<FluxerButton>(
  find.widgetWithText(FluxerButton, testL10n.favoriteItemsLinkAdd),
);

void main() {
  testWidgets('counts the links pasted into the field', (
    WidgetTester tester,
  ) async {
    await _open(tester);
    expect(find.text(testL10n.favoriteItemsAddFromLinks), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsLinksLabel), findsOneWidget);
    await tester.enterText(
      find.byType(EditableText),
      'https://a.example/1.gif\nhttps://a.example/2.gif',
    );
    await tester.pump();
    expect(find.text(testL10n.favoriteItemsLinkCount(2)), findsOneWidget);
    expect(_addButton(tester).onPressed, isNotNull);
  });

  testWidgets('refuses more links than can be added at once', (
    WidgetTester tester,
  ) async {
    await _open(tester);
    await tester.enterText(
      find.byType(EditableText),
      <String>[
        for (int i = 0; i <= kMaxFavoriteLinksPerAdd; i++)
          'https://a.example/$i.gif',
      ].join(' '),
    );
    await tester.pump();
    expect(
      find.text(testL10n.favoriteItemsTooManyLinks(kMaxFavoriteLinksPerAdd)),
      findsOneWidget,
    );
    expect(_addButton(tester).onPressed, isNull);
  });

  testWidgets('asks for a link when the text has none', (
    WidgetTester tester,
  ) async {
    await _open(tester);
    await tester.enterText(find.byType(EditableText), 'no links here');
    await tester.pump();
    expect(find.text(testL10n.favoriteItemsLinkCount(0)), findsOneWidget);
    await tester.tap(find.text(testL10n.favoriteItemsLinkAdd));
    await tester.pump();
    expect(find.text(testL10n.favoriteItemsLinkInvalid), findsOneWidget);
  });

  testWidgets('lists the links that failed with their reasons', (
    WidgetTester tester,
  ) async {
    const String blocked = 'https://a.example/blocked.gif';
    const String gone = 'https://a.example/gone.gif';
    await _open(
      tester,
      links: const <String>[blocked, gone],
      failures: const <FavoriteLinkFailure>[
        FavoriteLinkFailure(url: blocked, reason: FavoriteLinkOutcome.blocked),
        FavoriteLinkFailure(url: gone, reason: FavoriteLinkOutcome.invalid),
      ],
    );
    expect(
      find.text(testL10n.favoriteItemsLinksFailedIntro(2)),
      findsOneWidget,
    );
    expect(find.text(testL10n.favoriteItemsLinkReasonBlocked), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsLinkReasonInvalid), findsOneWidget);
    expect(
      find.bySemanticsLabel(testL10n.favoriteItemsLinksFailedList),
      findsOneWidget,
    );

    await tester.enterText(find.byType(EditableText), blocked);
    await tester.pump();
    expect(
      find.text(testL10n.favoriteItemsLinksFailedIntro(1)),
      findsOneWidget,
    );
    expect(find.text(testL10n.favoriteItemsLinkReasonInvalid), findsNothing);
  });
}
