import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pip_card.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/stage_widget_test_harness.dart';

void main() {
  for (final Size size in <Size>[const Size(100, 100), const Size(320, 180)]) {
    testWidgets('stage pip card fits ${size.width}x${size.height}', (
      WidgetTester tester,
    ) async {
      await pumpStageTestWidget(
        tester,
        role: StageRole.audience,
        child: Center(
          child: SizedBox.fromSize(
            size: size,
            child: const VoiceStagePipCard(guildId: 'g1', channelId: 'c1'),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  }
}
