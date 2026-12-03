import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_section.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/audience_cell.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/audience_grid.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/canvas.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/media_slot.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_panel_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../../helpers/stage_widget_test_harness.dart';

void main() {
  const Key mediaKey = Key('stage-test-media');
  final ValueNotifier<({bool media, bool filmstrip})> state =
      ValueNotifier<({bool media, bool filmstrip})>((
        media: false,
        filmstrip: false,
      ));

  Future<void> pumpCanvas(WidgetTester tester) async {
    await pumpStageTestWidget(
      tester,
      role: StageRole.speaker,
      animate: true,
      child: ValueListenableBuilder<({bool media, bool filmstrip})>(
        valueListenable: state,
        builder: (_, ({bool media, bool filmstrip}) value, _) =>
            VoiceStageCanvas(
              guildId: 'g1',
              channel: kStageTestChannel,
              mobile: true,
              media: value.media
                  ? const ColoredBox(key: mediaKey, color: Colors.black)
                  : null,
              mediaFilmstrip: value.filmstrip,
            ),
      ),
    );
  }

  double slotHeight(WidgetTester tester) =>
      tester.getSize(find.byType(VoiceStageMediaSlot)).height;

  testWidgets('the media area grows, resizes and collapses smoothly', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester);
    state.value = (media: false, filmstrip: false);
    await pumpCanvas(tester);
    expect(find.byKey(mediaKey), findsNothing);

    state.value = (media: true, filmstrip: false);
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 40));
    final double growing = slotHeight(tester);
    await tester.pump(const Duration(milliseconds: 300));
    final double single = slotHeight(tester);
    expect(growing, greaterThan(0));
    expect(growing, lessThan(single));

    state.value = (media: true, filmstrip: true);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 40));
    expect(slotHeight(tester), greaterThan(single));
    await tester.pump(const Duration(milliseconds: 300));
    expect(slotHeight(tester), single + 94);

    state.value = (media: false, filmstrip: false);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 40));
    expect(find.byKey(mediaKey), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(mediaKey), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a 10,000 strong audience collapses and expands smoothly', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester);
    const int listeners = 10000;
    await pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      animate: true,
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
      child: const VoiceStageCanvas(
        guildId: 'g1',
        channel: kStageTestChannel,
        mobile: true,
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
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
    await tester.pump(const Duration(milliseconds: 60));
    final double fading = tester
        .widget<Opacity>(
          find.ancestor(of: grid, matching: find.byType(Opacity)).first,
        )
        .opacity;
    expect(fading, greaterThan(0));
    expect(fading, lessThan(1));
    await tester.pump(const Duration(milliseconds: 300));
    expect(grid, findsNothing);

    container
        .read(stagePanelsProvider.notifier)
        .toggleSection('c1', StageSection.audience);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    expect(grid, findsOneWidget);
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.byType(VoiceStageAudienceCell).evaluate().length,
      lessThan(200),
    );
    expect(tester.takeException(), isNull);
  });
}
