import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_missing_fields_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';

void main() {
  Future<void> pumpButton(WidgetTester tester, List<String> fields) =>
      tester.pumpWidget(
        pumpFluxerApp(
          child: Scaffold(
            body: Center(
              child: FluxerMissingFieldsTooltip(
                fields: fields,
                child: FluxerButton.primary(
                  label: testL10n.registerSubmit,
                  onPressed: fields.isEmpty ? () {} : null,
                ),
              ),
            ),
          ),
        ),
      );

  testWidgets('tapping the disabled button lists the fields', (tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await pumpButton(tester, <String>[
      testL10n.displayNameLabel,
      testL10n.usernameLabel,
    ]);
    final String message = testL10n.missingFieldsTooltip(
      testL10n.listConjunctionPair(
        testL10n.displayNameLabel,
        testL10n.usernameLabel,
      ),
    );
    expect(
      tester.getSemantics(find.text(testL10n.registerSubmit)),
      isSemantics(
        label: testL10n.registerSubmit,
        hint: message,
        isButton: true,
        hasEnabledState: true,
        isEnabled: false,
      ),
    );

    await tester.tap(find.byType(FluxerMissingFieldsTooltip));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text(message), findsOneWidget);

    await tester.pumpAndSettle(const Duration(seconds: 1));
    semantics.dispose();
  });

  testWidgets('stays out of the way once nothing is missing', (tester) async {
    await pumpButton(tester, const <String>[]);
    await tester.tap(find.text(testL10n.registerSubmit));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text(testL10n.missingFieldsTooltip('')), findsNothing);
    expect(find.text(''), findsNothing);
  });
}
