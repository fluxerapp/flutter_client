import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/ui/voice/voice_channel_control_bar.dart';
import 'package:fluxer_app/features/voice/domain/stage_listener_action.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/input_modality_override.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/pump_fluxer_app.dart';

void main() {
  test('stage controls follow the role', () {
    expect(
      voiceChannelControlButtonCount(
        canScreenShare: true,
        stageAction: StageListenerAction.raiseHand,
      ),
      3,
    );
    expect(
      voiceChannelControlButtonCount(
        canScreenShare: true,
        stageAction: StageListenerAction.raiseHand,
        canSpeakOnStage: true,
      ),
      4,
    );
    expect(
      voiceChannelControlButtonCount(
        canScreenShare: true,
        stageAction: StageListenerAction.none,
      ),
      2,
    );
    expect(
      voiceChannelControlButtonCount(canScreenShare: true, stageSpeaker: true),
      5,
    );
    expect(
      voiceChannelControlButtonCount(
        canScreenShare: true,
        stageSpeaker: true,
        stageMediaBlocked: true,
      ),
      3,
    );
    expect(
      voiceChannelControlButtonCount(
        canScreenShare: true,
        stageSpeaker: true,
        stageMediaBlocked: true,
        videoOn: true,
      ),
      4,
    );
    expect(voiceChannelControlButtonCount(canScreenShare: true), 5);
  });

  testWidgets('touch controls show the hand and stage mute for listeners', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          inputModalityOverride(touch: true),
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          stageSessionChannelProvider.overrideWithValue((
            guildId: 'g1',
            channelId: 'c1',
          )),
          stageSessionListenerActionProvider.overrideWithValue(
            StageListenerAction.raiseHand,
          ),
          stageSessionMediaBlockedProvider.overrideWithValue(true),
          stageSessionCanSpeakOnStageProvider.overrideWithValue(false),
        ],
        child: const Scaffold(
          body: Center(
            child: VoiceChannelControlBarContent(
              isConnected: true,
              canScreenShare: true,
            ),
          ),
        ),
      ),
    );
    await pumpFluxerFramesQuick(tester);
    expect(tester.takeException(), isNull);
    expect(find.bySemanticsLabel('Request to speak'), findsOneWidget);
    expect(find.bySemanticsLabel('Mute stage'), findsOneWidget);
    expect(find.bySemanticsLabel('Mute'), findsNothing);
    expect(find.bySemanticsLabel('Video'), findsNothing);
  });
}
