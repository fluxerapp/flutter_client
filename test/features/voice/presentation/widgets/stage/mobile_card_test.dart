import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/mobile_card.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/stage_widget_test_harness.dart';

void main() {
  testWidgets('mobile stage card lays out on a phone', (
    WidgetTester tester,
  ) async {
    useStageTestPhoneView(tester);
    await pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      child: const Align(
        alignment: Alignment.topCenter,
        child: VoiceStageMobileCard(channel: kStageTestChannel),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('1,234 listening'), findsOneWidget);
  });
}
