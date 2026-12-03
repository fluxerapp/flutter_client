import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_card/live_card.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../../helpers/input_modality_override.dart';
import '../../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../../helpers/stage_widget_test_harness.dart';

void main() {
  for (final double width in <double>[240, 300]) {
    testWidgets('live card fits a $width wide sidebar', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        pumpFluxerApp(
          overrides: <Override>[
            inputModalityOverride(touch: false),
            ...stageTestOverrides(role: StageRole.audience),
            channelByIdProvider('c1').overrideWith(
              (Ref ref) => Stream<Channel?>.value(kStageTestChannel),
            ),
            stageLiveCardProvider('g1').overrideWithValue((
              instance: const StageInstance(
                id: 's1',
                guildId: 'g1',
                channelId: 'c1',
                topic: kStageTestTopic,
              ),
              position: 0,
              counts: (speakers: 5, listeners: 1234),
            )),
          ],
          child: Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: width,
                child: const VoiceStageLiveCard(guildId: 'g1'),
              ),
            ),
          ),
        ),
      );
      await pumpFluxerFramesQuick(tester);
      expect(tester.takeException(), isNull);
      expect(find.text('Live now'), findsOneWidget);
      expect(find.text('Listen in'), findsOneWidget);
    });
  }
}
