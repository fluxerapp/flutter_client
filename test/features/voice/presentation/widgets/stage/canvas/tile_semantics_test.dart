import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/audience_cell.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/compact_speaker_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/speaker_tile.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../../helpers/stage_widget_test_harness.dart';
import '../../../../../../helpers/test_l10n.dart';

SemanticsData _data(WidgetTester tester, Finder finder) =>
    tester.getSemantics(finder).getSemanticsData();

List<String> _actionLabels(SemanticsData data) => <String>[
  for (final int id in data.customSemanticsActionIds ?? const <int>[])
    CustomSemanticsAction.getAction(id)!.label!,
];

void main() {
  final StageSpeaker speaker = kStageTestSpeakers[1];
  const StageAudienceRow listener = StageAudienceRow(
    userId: 'listener-2',
    connectionId: 'listener-conn-2',
    role: StageRole.audience,
    username: 'listener 2',
  );

  testWidgets('a wide speaker tile offers moderator actions without a mouse', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester, const Size(800, 600));
    final SemanticsHandle handle = tester.ensureSemantics();
    await pumpStageTestWidget(
      tester,
      role: StageRole.speaker,
      touch: false,
      child: Center(
        child: SizedBox(
          width: 300,
          height: 170,
          child: VoiceStageSpeakerTile(
            guildId: 'g1',
            channelId: 'c1',
            speaker: speaker,
            height: 170,
            moderator: true,
            isSelf: false,
          ),
        ),
      ),
    );
    final SemanticsData data = _data(
      tester,
      find.byType(VoiceStageSpeakerTile),
    );
    expect(data.label, contains(speaker.displayName));
    expect(data.label, contains(testL10n.stageModerator));
    expect(data.hasAction(SemanticsAction.tap), isTrue);
    expect(_actionLabels(data), <String>[
      testL10n.stageA11yMoveToAudience(speaker.displayName),
      testL10n.a11yMoreOptionsFor(speaker.displayName),
    ]);
    expect(find.bySemanticsLabel(speaker.displayName), findsNothing);
    handle.dispose();
  });

  testWidgets('long press opens the menu of a wide speaker tile', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester);
    await pumpStageTestWidget(
      tester,
      role: StageRole.speaker,
      child: Center(
        child: SizedBox(
          width: 300,
          height: 170,
          child: VoiceStageSpeakerTile(
            guildId: 'g1',
            channelId: 'c1',
            speaker: speaker,
            height: 170,
            moderator: true,
            isSelf: false,
          ),
        ),
      ),
    );
    expect(find.text(testL10n.userMenuViewProfile), findsNothing);
    await tester.longPress(find.byType(VoiceStageSpeakerTile));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.userMenuViewProfile), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a compact speaker tile offers the same actions', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester);
    final SemanticsHandle handle = tester.ensureSemantics();
    await pumpStageTestWidget(
      tester,
      role: StageRole.speaker,
      child: Center(
        child: SizedBox(
          width: 110,
          height: 130,
          child: VoiceStageCompactSpeakerTile(
            guildId: 'g1',
            channelId: 'c1',
            speaker: speaker,
            moderator: false,
            isSelf: false,
          ),
        ),
      ),
    );
    final SemanticsData data = _data(
      tester,
      find.byType(VoiceStageCompactSpeakerTile),
    );
    expect(data.hasAction(SemanticsAction.longPress), isFalse);
    expect(_actionLabels(data), <String>[
      testL10n.stageA11yMoveToAudience(speaker.displayName),
      testL10n.a11yMoreOptionsFor(speaker.displayName),
    ]);
    handle.dispose();
  });

  testWidgets('an audience cell offers a direct invite to speak', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester);
    final SemanticsHandle handle = tester.ensureSemantics();
    await pumpStageTestWidget(
      tester,
      role: StageRole.speaker,
      child: const Center(
        child: SizedBox(
          width: 100,
          height: 100,
          child: VoiceStageAudienceCell(
            guildId: 'g1',
            channelId: 'c1',
            row: listener,
            isSelf: false,
          ),
        ),
      ),
    );
    final SemanticsData data = _data(
      tester,
      find.byType(VoiceStageAudienceCell),
    );
    expect(data.label, listener.displayName);
    expect(data.hasAction(SemanticsAction.longPress), isFalse);
    expect(_actionLabels(data), <String>[
      testL10n.stageA11yInviteToSpeak(listener.displayName),
      testL10n.a11yMoreOptionsFor(listener.displayName),
    ]);
    handle.dispose();
  });

  testWidgets('listeners without moderation rights only get the menu', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester);
    final SemanticsHandle handle = tester.ensureSemantics();
    await pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      manageSpeakers: false,
      child: const Center(
        child: SizedBox(
          width: 100,
          height: 100,
          child: VoiceStageAudienceCell(
            guildId: 'g1',
            channelId: 'c1',
            row: listener,
            isSelf: true,
          ),
        ),
      ),
    );
    final SemanticsData data = _data(
      tester,
      find.byType(VoiceStageAudienceCell),
    );
    expect(data.label, '${listener.displayName}, ${testL10n.stageA11yYou}');
    expect(_actionLabels(data), <String>[
      testL10n.a11yMoreOptionsFor(listener.displayName),
    ]);
    handle.dispose();
  });
}
