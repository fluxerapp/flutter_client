import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_bar.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/providers/self_can_stream_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/input_modality_override.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/pump_fluxer_app.dart';

void main() {
  test('stage controls follow the role', () {
    int count(
      StageRole role, {
      bool canScreenShare = true,
      bool canManageSpeakers = false,
    }) => voiceChannelControlButtonCount(
      canScreenShare: canScreenShare,
      stageRole: role,
      canManageSpeakers: canManageSpeakers,
    );
    expect(count(StageRole.audience), 4);
    expect(count(StageRole.requesting), 4);
    expect(count(StageRole.invited), 4);
    expect(count(StageRole.speaker), 6);
    expect(count(StageRole.speaker, canScreenShare: false), 5);
    expect(count(StageRole.audience, canManageSpeakers: true), 5);
    expect(count(StageRole.requesting, canManageSpeakers: true), 5);
    expect(count(StageRole.invited, canManageSpeakers: true), 4);
    expect(count(StageRole.speaker, canManageSpeakers: true), 6);
    expect(voiceChannelControlButtonCount(canScreenShare: true), 5);
    expect(voiceChannelControlButtonCount(canScreenShare: false), 4);
    expect(
      voiceChannelControlButtonCount(canScreenShare: true, hasSoundboard: true),
      6,
    );
  });

  test('more than five buttons use the compact circle', () {
    expect(
      voiceChannelControlCircleSize(buttonCount: 5),
      kVoiceControlCircleSize,
    );
    expect(
      voiceChannelControlCircleSize(buttonCount: 6),
      kVoiceControlCompactCircleSize,
    );
    expect(
      voiceChannelControlCircleSize(buttonCount: 4, narrow: true),
      kVoiceControlCompactCircleSize,
    );
  });

  test('six compact buttons fit a 375 wide phone', () {
    final double width = voiceChannelControlMorphingCollapsedWidth(
      buttonCount: 6,
      buttonSize: voiceChannelControlCircleSize(buttonCount: 6),
    );
    expect(width, lessThanOrEqualTo(375 - 16));
  });

  test('expanded gap never goes negative', () {
    final ({double sideInset, double spacing}) layout =
        voiceChannelControlMorphingRowLayout(
          rowWidth: 200,
          buttonCount: 7,
          expansion: 1,
        );
    expect(layout.spacing, greaterThanOrEqualTo(0));
    expect(layout.sideInset, greaterThanOrEqualTo(0));
  });

  testWidgets('touch controls show the hand and deafen for listeners', (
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
          stageSelfRoleProvider(
            'g1',
            'c1',
          ).overrideWithValue(StageRole.audience),
          stageShownInstanceProvider('c1').overrideWithValue(
            const StageInstance(
              id: 's1',
              guildId: 'g1',
              channelId: 'c1',
              topic: 'Topic',
            ),
          ),
          stageLiveProvider('c1').overrideWithValue(true),
          stagePermissionsProvider('c1').overrideWithValue(
            const StagePermissions(
              canModerate: false,
              canManageSpeakers: false,
              canRequestToSpeak: true,
              canMentionEveryone: false,
              canConnect: true,
              canStream: true,
            ),
          ),
          selfCanStreamProvider.overrideWithValue(false),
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
    expect(find.bySemanticsLabel('Raise hand'), findsOneWidget);
    expect(find.bySemanticsLabel('Deafen'), findsOneWidget);
    expect(find.bySemanticsLabel('Mute'), findsNothing);
    expect(find.bySemanticsLabel('Video'), findsNothing);
  });
  testWidgets('touch raise hand reports disabled when the stage is not live', (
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
          stageSelfRoleProvider(
            'g1',
            'c1',
          ).overrideWithValue(StageRole.audience),
          stageShownInstanceProvider('c1').overrideWithValue(null),
          stageLiveProvider('c1').overrideWithValue(false),
          stagePermissionsProvider('c1').overrideWithValue(
            const StagePermissions(
              canModerate: false,
              canManageSpeakers: false,
              canRequestToSpeak: true,
              canMentionEveryone: false,
              canConnect: true,
              canStream: true,
            ),
          ),
          selfCanStreamProvider.overrideWithValue(false),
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
    expect(
      tester.getSemantics(find.bySemanticsLabel('Raise hand')),
      isSemantics(
        isButton: true,
        hasEnabledState: true,
        isEnabled: false,
        hint: 'Not available on this stage right now',
      ),
    );
  });

  testWidgets('voice channel media buttons are disabled without stream', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          inputModalityOverride(touch: true),
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          stageSessionChannelProvider.overrideWithValue(null),
          selfCanStreamProvider.overrideWithValue(false),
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
    expect(
      tester.getSemantics(find.bySemanticsLabel('Video')),
      isSemantics(
        isButton: true,
        hasEnabledState: true,
        isEnabled: false,
        hint: "You can't turn on your camera in this channel",
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Screen share')),
      isSemantics(
        isButton: true,
        hasEnabledState: true,
        isEnabled: false,
        hint: "You can't share your screen in this channel",
      ),
    );
  });

  testWidgets('voice channel media buttons are enabled with stream', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          inputModalityOverride(touch: true),
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          stageSessionChannelProvider.overrideWithValue(null),
          selfCanStreamProvider.overrideWithValue(true),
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
    expect(
      tester.getSemantics(find.bySemanticsLabel('Screen share')),
      isSemantics(isButton: true, hasEnabledState: true, isEnabled: true),
    );
  });
}
