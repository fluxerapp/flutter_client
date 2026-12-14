import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_music_block.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_waiting_music.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/music/toggle.dart';
import 'package:fluxer_app/features/voice/providers/stage_waiting_music_provider.dart';

import '../../../../../../helpers/stage_widget_test_harness.dart';

class _Music extends StageWaitingMusicState {
  _Music(this.initial);

  final StageWaitingMusic initial;

  @override
  StageWaitingMusic build() => initial;
}

Future<void> _pump(WidgetTester tester, StageWaitingMusic music) =>
    pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      touch: false,
      overrides: [
        stageWaitingMusicStateProvider.overrideWith(() => _Music(music)),
      ],
      child: const VoiceStageMusicToggle(),
    );

void main() {
  testWidgets('labels the toggle by the music state', (
    WidgetTester tester,
  ) async {
    await _pump(tester, const StageWaitingMusic());
    expect(find.bySemanticsLabel('Turn off music'), findsOneWidget);

    await tester.tap(find.byType(VoiceStageMusicToggle));
    await tester.pump();
    expect(find.bySemanticsLabel('Turn on music'), findsOneWidget);
  });

  testWidgets('a blocked toggle names the reason and does not toggle', (
    WidgetTester tester,
  ) async {
    await _pump(tester, const StageWaitingMusic(blocked: StageMusicBlock.mic));
    expect(
      find.bySemanticsLabel('Music is off while your mic is on'),
      findsOneWidget,
    );

    await tester.tap(find.byType(VoiceStageMusicToggle));
    await tester.pump();
    expect(
      find.bySemanticsLabel('Music is off while your mic is on'),
      findsOneWidget,
    );
  });

  testWidgets('a live stage turns the music off', (WidgetTester tester) async {
    await _pump(tester, const StageWaitingMusic(blocked: StageMusicBlock.live));
    expect(
      find.bySemanticsLabel('Music is off while the stage is live'),
      findsOneWidget,
    );
  });
}
