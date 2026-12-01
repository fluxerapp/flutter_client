import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/domain/stage_counts.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/material_ui.dart';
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

const String kStageTestTopic =
    'A very long stage topic that keeps going so it has to truncate';

List<Override> stageTestOverrides({required StageRole role}) {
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
      const StagePermissions(
        canModerate: true,
        canManageSpeakers: true,
        canRequestToSpeak: true,
        canMoveMembers: true,
        canMentionEveryone: true,
        canConnect: true,
        canStream: true,
      ),
    ),
    stageSelfRoleProvider('g1', 'c1').overrideWithValue(role),
    stageVideoAllowedProvider('g1', 'c1').overrideWithValue(true),
    stageMaxVideoUsersProvider('g1').overrideWithValue(300),
  ];
}

void useStageTestPhoneView(WidgetTester tester) {
  tester.view.physicalSize = const Size(375, 812);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> pumpStageTestWidget(
  WidgetTester tester, {
  required Widget child,
  required StageRole role,
  bool touch = true,
}) async {
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        inputModalityOverride(touch: touch),
        ...stageTestOverrides(role: role),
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
  useStageTestPhoneView(tester);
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
