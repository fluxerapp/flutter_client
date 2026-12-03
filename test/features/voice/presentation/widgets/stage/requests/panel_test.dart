import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/panel.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../../helpers/stage_widget_test_harness.dart';

void main() {
  testWidgets('requests panel lists raised hands at panel width', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester, const Size(1280, 800));
    await pumpStageTestWidget(
      tester,
      role: StageRole.speaker,
      touch: false,
      child: const Align(
        alignment: Alignment.centerRight,
        child: SizedBox(
          width: 340,
          child: VoiceStageRequestsPanel(channel: kStageTestChannel),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Requests to speak'), findsWidgets);
    expect(find.text('listener 0'), findsOneWidget);
    expect(find.text('listener 2'), findsNothing);
  });
}
