import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/button/fluxer_text_button.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';

void main() {
  Future<void> pumpButton(WidgetTester tester, VoidCallback? onPressed) =>
      tester.pumpWidget(
        pumpFluxerApp(
          child: Scaffold(
            body: Center(
              child: FluxerTextButton(
                label: testL10n.sudoEmailCodeResend,
                onPressed: onPressed,
              ),
            ),
          ),
        ),
      );

  testWidgets('works with touch, keyboard and screen readers', (tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    int presses = 0;
    await pumpButton(tester, () => presses++);

    await tester.tap(find.text(testL10n.sudoEmailCodeResend));
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(presses, 2);
    expect(
      tester.getSemantics(find.byType(FluxerTextButton)),
      isSemantics(
        label: testL10n.sudoEmailCodeResend,
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    semantics.dispose();
  });

  testWidgets('is announced as disabled without an action', (tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await pumpButton(tester, null);

    expect(
      tester.getSemantics(find.byType(FluxerTextButton)),
      isSemantics(
        label: testL10n.sudoEmailCodeResend,
        isButton: true,
        hasEnabledState: true,
        isEnabled: false,
        hasTapAction: false,
      ),
    );
    semantics.dispose();
  });
}
