import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/bar.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/stage_widget_test_harness.dart';

void main() {
  for (final double width in <double>[1100, 520, 360]) {
    testWidgets('stage bar lays out at $width px', (WidgetTester tester) async {
      await pumpStageTestWidget(
        tester,
        role: StageRole.invited,
        touch: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: width,
            child: const VoiceStageBar(channel: kStageTestChannel),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Live'), findsOneWidget);
      expect(find.text('Join as speaker'), findsOneWidget);
      expect(find.text('End stage'), findsOneWidget);
    });
  }
}
