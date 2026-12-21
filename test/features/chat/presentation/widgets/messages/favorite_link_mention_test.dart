import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_mention.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

void main() {
  testWidgets('a favorite link shows as a star pill with its file name', (
    WidgetTester tester,
  ) async {
    int taps = 0;
    await tester.pumpWidget(
      pumpFluxerApp(
        child: Scaffold(
          body: Center(
            child: FavoriteLinkMention(
              filename: 'wave.gif',
              onTap: () => taps++,
            ),
          ),
        ),
      ),
    );
    expect(find.text('wave.gif'), findsOneWidget);
    expect(find.byIcon(PhosphorIconsFill.star), findsOneWidget);
    final Finder pill = find.bySemanticsLabel(
      testL10n.favoriteLinkOpen('wave.gif'),
    );
    expect(pill, findsOneWidget);
    await tester.tap(find.text('wave.gif'));
    await tester.pump();
    expect(taps, 1);
    tester.semantics.tap(
      find.semantics.byLabel(testL10n.favoriteLinkOpen('wave.gif')),
    );
    await tester.pump();
    expect(taps, 2);
  });
}
