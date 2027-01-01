import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/video_status_overlay.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/testing.dart';

import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

class _Participant extends ChangeNotifier implements VoiceMediaParticipant {
  _Participant(this.video);

  final EngineVideo video;

  @override
  VoiceVideo get screenShareTrack => EngineVoiceVideo(video);

  @override
  VoiceVideo get cameraTrack => EngineVoiceVideo(video);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late EngineVideo video;

  Future<void> pump(
    WidgetTester tester, {
    required bool isScreenShare,
    bool centersProgress = false,
  }) async {
    final EngineClient client = EngineClient(FakeBackend(), FakeHost());
    addTearDown(client.dispose);
    video = client.openVideo(1, 'a');
    await tester.pumpWidget(
      pumpFluxerApp(
        child: Scaffold(
          body: SizedBox(
            width: 320,
            height: 180,
            child: VoiceVideoStatusOverlay(
              participant: _Participant(video),
              isScreenShare: isScreenShare,
              centersProgress: centersProgress,
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('explains a picture that stands still', (
    WidgetTester tester,
  ) async {
    await pump(tester, isScreenShare: false);
    expect(find.byType(FluxerLoadingSpinner), findsNothing);
    video.status = EngineVideoStatus.paused;
    await tester.pump();
    expect(find.text(testL10n.voiceVideoPaused), findsOneWidget);
    video.status = EngineVideoStatus.undecodable;
    await tester.pump();
    expect(find.text(testL10n.voiceVideoUndecodable), findsOneWidget);
    video.status = EngineVideoStatus.frozen;
    await tester.pump();
    expect(find.bySemanticsLabel(testL10n.voiceVideoFrozen), findsOneWidget);
    video.status = EngineVideoStatus.playing;
    await tester.pump(const Duration(seconds: 1));
    expect(find.bySemanticsLabel(testL10n.voiceVideoFrozen), findsNothing);
    expect(find.bySemanticsLabel(testL10n.voiceVideoOpening), findsNothing);
  });

  testWidgets('touch tiles keep the corners free for their badges', (
    WidgetTester tester,
  ) async {
    await pump(tester, isScreenShare: true, centersProgress: true);
    final Offset center = tester.getCenter(
      find.byType(VoiceVideoStatusOverlay),
    );
    await tester.pump(const Duration(milliseconds: 400));
    expect(
      tester.getCenter(find.bySemanticsLabel(testL10n.voiceVideoOpening)),
      center,
    );
    video.status = EngineVideoStatus.frozen;
    await tester.pump();
    expect(tester.getCenter(find.byType(FluxerLoadingSpinner)), center);
  });

  testWidgets('a screen share that takes long to open says so', (
    WidgetTester tester,
  ) async {
    await pump(tester, isScreenShare: true);
    expect(find.bySemanticsLabel(testL10n.voiceVideoOpening), findsNothing);
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.bySemanticsLabel(testL10n.voiceVideoOpening), findsOneWidget);
    video
      ..retain()
      ..setSize(1280, 720);
    await tester.pump();
    await tester.pump();
    expect(find.bySemanticsLabel(testL10n.voiceVideoOpening), findsNothing);
    video.release();
    await tester.pumpWidget(const SizedBox());
  });
}
