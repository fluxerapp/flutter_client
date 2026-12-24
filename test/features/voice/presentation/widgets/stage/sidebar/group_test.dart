import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/sidebar/group.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_dismissals_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../../helpers/stage_widget_test_harness.dart';

Future<void> _pump(
  WidgetTester tester, {
  required bool touch,
  List<Override> overrides = const <Override>[],
}) async {
  useStageTestView(tester, const Size(300, 400));
  await pumpStageTestWidget(
    tester,
    role: StageRole.audience,
    touch: touch,
    overrides: <Override>[
      stageShownListenerCountProvider('g1', 'c1').overrideWithValue(12),
      stageHidesConnectionProvider('c1').overrideWithValue(false),
      stageStoredVoiceStatesProvider('g1', 'c1').overrideWithValue(<VoiceState>[
        for (final StageSpeaker s in kStageTestSpeakers) s.voiceState,
      ]),
      stageOnLiveCardProvider('c1').overrideWithValue(false),
      activeChannelIdProvider.overrideWithValue(null),
      ...overrides,
    ],
    child: const Align(
      alignment: Alignment.topCenter,
      child: VoiceStageSidebarGroup(guildId: 'g1', channelId: 'c1'),
    ),
  );
}

void main() {
  testWidgets('touch rows meet the touch target', (WidgetTester tester) async {
    await _pump(tester, touch: true);
    expect(tester.takeException(), isNull);
    final double height = tester
        .getSize(find.byType(VoiceStageSidebarGroup))
        .height;
    expect(height, greaterThanOrEqualTo(44));
  });

  testWidgets('label summarises speakers and listeners', (
    WidgetTester tester,
  ) async {
    await _pump(tester, touch: true);
    final String label = tester
        .getSemantics(find.bySemanticsLabel(RegExp('^On stage, ')))
        .getSemanticsData()
        .label;
    expect(
      label,
      startsWith('On stage, ${kStageTestSpeakers.first.displayName}'),
    );
    expect(label, endsWith('12 listening'));
  });

  testWidgets('long press lists the speakers', (WidgetTester tester) async {
    await _pump(tester, touch: true);
    await tester.longPress(find.byType(VoiceStageSidebarGroup));
    await tester.pumpAndSettle();
    for (final StageSpeaker s in kStageTestSpeakers) {
      expect(find.text(s.displayName), findsOneWidget);
    }
  });

  testWidgets('the keyboard lists the speakers', (WidgetTester tester) async {
    await _pump(tester, touch: true);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.contextMenu);
    await tester.pumpAndSettle();
    for (final StageSpeaker s in kStageTestSpeakers) {
      expect(find.text(s.displayName), findsOneWidget);
    }
  });

  testWidgets('an ended stage shows no speaker line', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      touch: false,
      overrides: <Override>[
        stageLiveProvider('c1').overrideWithValue(false),
        stageHasEndedProvider('c1').overrideWithValue(true),
        stageInstanceProvider('c1').overrideWithValue(null),
      ],
    );
    expect(find.text('Nobody is on stage'), findsNothing);
    expect(find.bySemanticsLabel(RegExp('Nobody is on stage')), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
