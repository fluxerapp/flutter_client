import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/stage_hud_item.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/canvas.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/waiting.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/surface/surface.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../../helpers/stage_widget_test_harness.dart';

void main() {
  const List<Size> sizes = <Size>[
    Size(375, 812),
    Size(640, 800),
    Size(1280, 800),
  ];
  const StageInstance live = StageInstance(
    id: 's1',
    guildId: 'g1',
    channelId: 'c1',
    topic: kStageTestTopic,
  );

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
            overrides: <Override>[
              stageShownInstanceProvider('c1').overrideWithValue(live),
            ],
            child: VoiceStageSurface(
              guildId: 'g1',
              channel: kStageTestChannel,
              connected: true,
              mobile: size.width < 768,
            ),
          );
          expect(tester.takeException(), isNull);
          expect(find.text('On stage'), findsOneWidget);
          expect(find.text('Listening'), findsOneWidget);
        },
      );
    }
  }

  testWidgets('listeners wait while no stage is shown', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester, const Size(1280, 800));
    await pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      touch: false,
      manageSpeakers: false,
      child: const VoiceStageSurface(
        guildId: 'g1',
        channel: kStageTestChannel,
        connected: true,
        mobile: false,
      ),
    );
    expect(find.byType(VoiceStageWaiting), findsOneWidget);
    expect(find.byType(VoiceStageCanvas), findsNothing);
    expect(find.text('Waiting for the stage to start'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('moderators get the canvas while no stage is shown', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester, const Size(1280, 800));
    await pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      touch: false,
      child: const VoiceStageSurface(
        guildId: 'g1',
        channel: kStageTestChannel,
        connected: true,
        mobile: false,
      ),
    );
    expect(find.byType(VoiceStageCanvas), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final Size size in sizes) {
    for (final bool manageSpeakers in <bool>[false, true]) {
      testWidgets('a live stage offers one join button at ${size.width} '
          '(manager: $manageSpeakers)', (WidgetTester tester) async {
        useStageTestView(tester, size);
        await pumpStageTestWidget(
          tester,
          role: StageRole.audience,
          touch: size.width < 768,
          manageSpeakers: manageSpeakers,
          child: VoiceStageSurface(
            guildId: 'g1',
            channel: kStageTestChannel,
            connected: false,
            mobile: size.width < 768,
          ),
        );
        expect(tester.takeException(), isNull);
        expect(find.text('Join'), findsOneWidget);
        expect(find.bySemanticsLabel('Join town-hall'), findsOneWidget);
      });
    }
  }

  testWidgets('moderators can go live or check their mic before joining', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester, const Size(1280, 800));
    await pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      touch: false,
      overrides: <Override>[
        stageInstanceProvider('c1').overrideWithValue(null),
      ],
      child: const VoiceStageSurface(
        guildId: 'g1',
        channel: kStageTestChannel,
        connected: false,
        mobile: false,
      ),
    );
    expect(find.text('Go live'), findsOneWidget);
    expect(find.text('Mic check first'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final bool touch in <bool>[true, false]) {
    testWidgets('a live stage pins its hud on touch only (touch: $touch)', (
      WidgetTester tester,
    ) async {
      const Size size = Size(1280, 800);
      useStageTestView(tester, size);
      await pumpStageTestWidget(
        tester,
        role: StageRole.speaker,
        touch: touch,
        overrides: <Override>[
          stageShownInstanceProvider('c1').overrideWithValue(live),
        ],
        child: Builder(
          builder: (BuildContext context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(size: size),
            child: const VoiceStageSurface(
              guildId: 'g1',
              channel: kStageTestChannel,
              connected: true,
              mobile: false,
            ),
          ),
        ),
      );
      final Iterable<VoiceDesktopStageHudItem> items = tester
          .widgetList<VoiceDesktopStageHudItem>(
            find.byType(VoiceDesktopStageHudItem),
          );
      expect(items, isNotEmpty);
      expect(
        items.every((VoiceDesktopStageHudItem item) => item.pinned),
        touch,
      );
      expect(tester.takeException(), isNull);
    });
  }
}
