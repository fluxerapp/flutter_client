import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/surface/surface.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../../helpers/stage_widget_test_harness.dart';

void main() {
  const List<Size> sizes = <Size>[
    Size(375, 812),
    Size(640, 800),
    Size(1280, 800),
  ];

  for (final StageRole role in <StageRole>[
    StageRole.speaker,
    StageRole.audience,
  ]) {
    for (final Size size in sizes) {
      testWidgets(
        'connected stage lays out for ${role.name} at ${size.width}',
        (WidgetTester tester) async {
          useStageTestView(tester, size);
          await pumpStageTestWidget(
            tester,
            role: role,
            touch: size.width < 768,
            child: VoiceStageSurface(
              guildId: 'g1',
              channel: kStageTestChannel,
              connected: true,
              mobile: size.width < 768,
            ),
          );
          expect(tester.takeException(), isNull);
          expect(find.text('Speakers'), findsOneWidget);
          expect(find.text('Audience'), findsOneWidget);
        },
      );
    }
  }

  for (final Size size in sizes) {
    testWidgets('prejoin lays out at ${size.width}', (
      WidgetTester tester,
    ) async {
      useStageTestView(tester, size);
      await pumpStageTestWidget(
        tester,
        role: StageRole.audience,
        touch: size.width < 768,
        child: VoiceStageSurface(
          guildId: 'g1',
          channel: kStageTestChannel,
          connected: false,
          mobile: size.width < 768,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Join stage'), findsOneWidget);
    });
  }
}
