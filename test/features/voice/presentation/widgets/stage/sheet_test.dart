import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/sheet.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/stage_widget_test_harness.dart';

void main() {
  testWidgets('stage sheet lays out on a phone', (WidgetTester tester) async {
    useStageTestPhoneView(tester);
    await pumpStageTestWidget(
      tester,
      role: StageRole.invited,
      child: SingleChildScrollView(
        child: Builder(
          builder: (BuildContext context) => VoiceStageSheetBody(
            channel: kStageTestChannel,
            hostContext: context,
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Join as speaker'), findsOneWidget);
    expect(find.text('Audience'), findsOneWidget);
  });
}
