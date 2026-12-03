import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/canvas.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/media_slot.dart';
import 'package:fluxer_app/material_ui.dart';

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
}
