import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_counts.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_listener_action.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/providers/self_can_stream_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod/src/framework.dart' show Override;

import 'input_modality_override.dart';
import 'open_test_database.dart';
import 'pump_fluxer_app.dart';

const Channel kStageTestChannel = Channel(
  id: 'c1',
  guildId: 'g1',
  name: 'town-hall',
  type: ChannelType.guildStageVoice,
);

final List<StageSpeaker> kStageTestSpeakers = <StageSpeaker>[
  for (int i = 0; i < 5; i++)
    StageSpeaker(
      userId: 'speaker-$i',
      displayName: 'Speaker with a fairly long name $i',
      identity: 'conn-$i',
      voiceState: VoiceState(
        userId: 'speaker-$i',
        channelId: 'c1',
        guildId: 'g1',
        connectionId: 'conn-$i',
        selfMute: i.isEven,
      ),
    ),
];

final StageAudienceList kStageTestAudience = StageAudienceList(
  guildId: 'g1',
  channelId: 'c1',
  count: 40,
  loaded: true,
  fresh: true,
  items: <StageAudienceRow?>[
    for (int i = 0; i < 40; i++)
      if (i.isOdd)
        null
      else
        StageAudienceRow(
          userId: 'listener-$i',
          connectionId: 'listener-conn-$i',
          role: i % 4 == 0 ? StageRole.requesting : StageRole.audience,
          username: 'listener $i',
        ),
  ],
);

const String kStageTestTopic =
    'A very long stage topic that keeps going so it has to truncate';

List<Override> stageTestOverrides({
  required StageRole role,
  bool manageSpeakers = true,
}) {
  return <Override>[
    fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
    stageInstanceProvider('c1').overrideWithValue(
      const StageInstance(
        id: 's1',
        guildId: 'g1',
        channelId: 'c1',
        topic: kStageTestTopic,
      ),
    ),
    stageCountsProvider('c1').overrideWithValue(
      const StageCounts(listenerCount: 1234, speakerCount: 3, requestCount: 4),
    ),
    stageHasEndedProvider('c1').overrideWithValue(false),
    stageLiveProvider('c1').overrideWithValue(true),
    stagePermissionsProvider('c1').overrideWithValue(
      StagePermissions(
        canModerate: manageSpeakers,
        canManageSpeakers: manageSpeakers,
        canRequestToSpeak: true,
        canMoveMembers: manageSpeakers,
        canMentionEveryone: manageSpeakers,
        canConnect: true,
        canStream: true,
      ),
    ),
    stageSelfRoleProvider('g1', 'c1').overrideWithValue(role),
    stageVideoAllowedProvider('g1', 'c1').overrideWithValue(true),
    stageLiveCountsProvider(
      'g1',
      'c1',
    ).overrideWithValue((speakers: 3, listeners: 1234)),
    stageMaxVideoUsersProvider('g1').overrideWithValue(300),
    stageSpeakersProvider('g1', 'c1').overrideWithValue(kStageTestSpeakers),
    stageAudienceListProvider('c1').overrideWithValue(kStageTestAudience),
    stageSessionChannelProvider.overrideWithValue((
      guildId: 'g1',
      channelId: 'c1',
    )),
    stageSessionListenerActionProvider.overrideWithValue(
      role == StageRole.speaker ? null : StageListenerAction.raiseHand,
    ),
    stageSessionCanSpeakOnStageProvider.overrideWithValue(
      role != StageRole.speaker,
    ),
    selfCanStreamProvider.overrideWithValue(role == StageRole.speaker),
  ];
}

void useStageTestView(WidgetTester tester, [Size size = const Size(375, 812)]) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> pumpStageTestWidget(
  WidgetTester tester, {
  required Widget child,
  required StageRole role,
  bool touch = true,
  bool manageSpeakers = true,
  bool animate = false,
  List<Override> overrides = const <Override>[],
}) async {
  await tester.pumpWidget(
    pumpFluxerApp(
      disableAnimations: !animate,
      overrides: <Override>[
        inputModalityOverride(touch: touch),
        ...stageTestOverrides(role: role, manageSpeakers: manageSpeakers),
        ...overrides,
      ],
      child: Scaffold(body: child),
    ),
  );
  await pumpFluxerFramesQuick(tester);
}

Future<void> openStageTestSheet(
  WidgetTester tester,
  Future<void> Function(BuildContext context, WidgetRef ref) open,
) async {
  useStageTestView(tester);
  await pumpStageTestWidget(
    tester,
    role: StageRole.audience,
    child: Consumer(
      builder: (BuildContext context, WidgetRef ref, Widget? _) => TextButton(
        onPressed: () => open(context, ref),
        child: const Text('open'),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}
