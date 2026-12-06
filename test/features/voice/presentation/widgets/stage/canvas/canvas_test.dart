import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_section.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/audience_cell.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/audience_grid.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/canvas.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/compact_speaker_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/filmstrip.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/media_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/speaker_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/invite_strip.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_button.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_panel_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/features/voice/utils/pip/pip_morph.dart';
import 'package:fluxer_app/features/voice/utils/pip/stage_pip_tile.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../../helpers/stage_widget_test_harness.dart';

void main() {
  final Override shown = stageShownInstanceProvider('c1').overrideWithValue(
    const StageInstance(
      id: 's1',
      guildId: 'g1',
      channelId: 'c1',
      topic: kStageTestTopic,
    ),
  );

  Future<void> pumpCanvas(
    WidgetTester tester, {
    required bool mobile,
    StageRole role = StageRole.speaker,
    List<Override> overrides = const <Override>[],
  }) => pumpStageTestWidget(
    tester,
    role: role,
    touch: mobile,
    overrides: <Override>[shown, ...overrides],
    child: VoiceStageCanvas(
      guildId: 'g1',
      channel: kStageTestChannel,
      mobile: mobile,
    ),
  );

  testWidgets('mobile without media uses compact speaker tiles', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester);
    await pumpCanvas(tester, mobile: true);
    expect(find.byType(VoiceStageCompactSpeakerTile), findsNWidgets(5));
    expect(find.byType(VoiceStageSpeakerTile), findsNothing);
    expect(find.text(kStageTestTopic), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the stage pip lands on the speakers, not the whole canvas', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester);
    await pumpCanvas(
      tester,
      mobile: true,
      overrides: <Override>[
        voicePipOverlayPhaseProvider.overrideWith(_PipShown.new),
        voicePipFeaturedTileIdProvider.overrideWith(_StageFeatured.new),
      ],
    );
    final Rect target = tester.getRect(find.byKey(kVoicePipExpandSlotKey));
    final Rect canvas = tester.getRect(find.byType(VoiceStageCanvas));
    Rect speakers = tester.getRect(
      find.byType(VoiceStageCompactSpeakerTile).first,
    );
    for (final Element tile
        in find.byType(VoiceStageCompactSpeakerTile).evaluate()) {
      speakers = speakers.expandToInclude(
        tester.getRect(find.byWidget(tile.widget)),
      );
    }
    expect(target.height, lessThan(canvas.height));
    expect(target.top, closeTo(speakers.top, 1));
    expect(target.bottom, closeTo(speakers.bottom, 1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('desktop speakers get full tiles and no title row', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester, const Size(1280, 800));
    await pumpCanvas(tester, mobile: false);
    expect(find.byType(VoiceStageSpeakerTile), findsNWidgets(5));
    expect(find.text(kStageTestTopic), findsNothing);
    expect(find.text('On stage'), findsOneWidget);
    expect(find.text('Listening'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an invited listener sees the invite strip', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester, const Size(1280, 800));
    await pumpCanvas(tester, mobile: false, role: StageRole.invited);
    expect(find.byType(VoiceStageInviteStrip), findsOneWidget);
    expect(find.text('Go on stage'), findsOneWidget);
    expect(find.text('Keep listening'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an invited listener on mobile gets touch sized buttons', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester);
    await pumpCanvas(tester, mobile: true, role: StageRole.invited);
    expect(find.byType(VoiceStageInviteStrip), findsOneWidget);
    expect(tester.getSize(find.byType(VoiceStageLiveButton)).height, 44);
    expect(tester.takeException(), isNull);
  });

  testWidgets('touch docks a filmstrip under the auto-focused stream', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester);
    StageSpeaker speaker(int i, {bool video = false, bool stream = false}) =>
        StageSpeaker(
          userId: 'speaker-$i',
          displayName: 'Speaker $i',
          identity: 'conn-$i',
          voiceState: VoiceState(
            userId: 'speaker-$i',
            channelId: 'c1',
            guildId: 'g1',
            connectionId: 'conn-$i',
            selfVideo: video,
            selfStream: stream,
          ),
        );
    await pumpCanvas(
      tester,
      mobile: true,
      overrides: <Override>[
        stageSpeakersProvider('g1', 'c1').overrideWithValue(<StageSpeaker>[
          speaker(0, video: true),
          speaker(1, video: true),
          speaker(2, stream: true),
          speaker(3),
        ]),
      ],
    );
    final Finder strip = find.byType(VoiceStageFilmstrip);
    expect(strip, findsOneWidget);
    expect(
      find.descendant(of: strip, matching: find.byType(VoiceStageMediaTile)),
      findsNWidgets(2),
    );
    final VoiceStageMediaTile main = tester.widget<VoiceStageMediaTile>(
      find.byWidgetPredicate(
        (Widget w) => w is VoiceStageMediaTile && w.focused,
      ),
    );
    expect(main.tile.stream, isTrue);
    expect(main.unfocusable, isFalse);
    expect(find.byType(VoiceStageSpeakerTile), findsNWidgets(2));
    expect(
      tester.getTopLeft(strip).dy,
      greaterThan(tester.getBottomLeft(find.byWidget(main)).dy),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('a 10,000 strong audience stays virtualised and collapses', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester);
    const int listeners = 10000;
    await pumpCanvas(
      tester,
      mobile: true,
      role: StageRole.audience,
      overrides: <Override>[
        stageAudienceListProvider('c1').overrideWithValue(
          StageAudienceList(
            guildId: 'g1',
            channelId: 'c1',
            count: listeners,
            loaded: true,
            fresh: true,
            items: <StageAudienceRow?>[
              for (int i = 0; i < 100; i++)
                StageAudienceRow(
                  userId: 'listener-$i',
                  connectionId: 'listener-conn-$i',
                  role: StageRole.audience,
                  username: 'listener $i',
                ),
            ],
          ),
        ),
        stageLiveCountsProvider(
          'g1',
          'c1',
        ).overrideWithValue((speakers: 3, listeners: listeners)),
      ],
    );
    final Finder grid = find.byType(VoiceStageAudienceGrid);
    expect(grid, findsOneWidget);
    expect(
      find.byType(VoiceStageAudienceCell).evaluate().length,
      lessThan(200),
    );
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(grid),
    );
    container
        .read(stagePanelsProvider.notifier)
        .toggleSection('c1', StageSection.audience);
    await tester.pump();
    expect(grid, findsNothing);
    container
        .read(stagePanelsProvider.notifier)
        .toggleSection('c1', StageSection.audience);
    await tester.pump();
    expect(grid, findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

class _PipShown extends VoicePipOverlayPhaseController {
  @override
  VoicePipOverlayPhase build() => VoicePipOverlayPhase.pip;
}

class _StageFeatured extends VoicePipFeatured {
  @override
  String? build() => voiceStagePipTileId('c1');
}
