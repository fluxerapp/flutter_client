import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/input/fluxer_code_input.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';

void main() {
  late TextEditingController controller;
  late List<String> completed;

  Future<void> pumpInput(WidgetTester tester) async {
    controller = TextEditingController();
    addTearDown(controller.dispose);
    completed = <String>[];
    await tester.pumpWidget(
      pumpFluxerApp(
        child: Scaffold(
          body: FluxerCodeInput(
            controller: controller,
            label: testL10n.verificationCode,
            hint: testL10n.signInCodeHint,
            onCompleted: completed.add,
          ),
        ),
      ),
    );
  }

  testWidgets('keeps only digits and completes once', (tester) async {
    await pumpInput(tester);

    await tester.enterText(find.byType(TextFormField), '12a3');
    expect(controller.text, '123');
    expect(completed, isEmpty);

    await tester.enterText(find.byType(TextFormField), '123 456 789');
    expect(controller.text, '123456');
    expect(completed, <String>['123456']);

    controller.selection = const TextSelection.collapsed(offset: 0);
    expect(completed, hasLength(1));
  });

  testWidgets('cleans text that skips the keyboard', (tester) async {
    await pumpInput(tester);

    controller.text = 'Code: 654-321';
    expect(controller.text, '654321');
    expect(completed, <String>['654321']);
  });

  testWidgets('offers the code from the keyboard', (tester) async {
    await pumpInput(tester);

    final EditableText field = tester.widget(find.byType(EditableText));
    expect(field.autofillHints, <String>[AutofillHints.oneTimeCode]);
    expect(field.keyboardType, TextInputType.number);
    expect(find.bySemanticsLabel(testL10n.verificationCode), findsOneWidget);
  });
}
