import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/voice/participant_tracks_builder.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/video.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:livekit_client/livekit_client.dart';

class _FakeVideoTrack extends Fake implements VideoTrack {}

class _FakeParticipant extends ChangeNotifier implements VoiceMediaParticipant {
  VideoTrack? camera;

  @override
  bool hasScreenShare = false;

  void emit() => notifyListeners();

  @override
  VoiceVideo? get cameraTrack => WebRtcVoiceVideo.of(camera);

  @override
  VoiceVideo? get screenShareTrack => null;

  @override
  AudioTrack? get screenShareAudioTrack => null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('rebuilds only when track identity changes', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final List<VoiceVideo?> builds = <VoiceVideo?>[];

    await tester.pumpWidget(
      VoiceParticipantTracksBuilder(
        participant: participant,
        isScreenShare: false,
        builder: (BuildContext _, VoiceVideo? track, AudioTrack? _) {
          builds.add(track);
          return const SizedBox.shrink();
        },
      ),
    );
    expect(builds, hasLength(1));

    participant.emit();
    await tester.pump();
    expect(builds, hasLength(1));

    final VideoTrack track = _FakeVideoTrack();
    participant
      ..camera = track
      ..emit();
    await tester.pump();
    expect(builds, hasLength(2));
    expect(builds.last?.webRtcTrack, same(track));
  });

  testWidgets('rebuilds when a share without a local track goes live', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    int builds = 0;
    await tester.pumpWidget(
      VoiceParticipantTracksBuilder(
        participant: participant,
        isScreenShare: true,
        builder: (BuildContext _, VoiceVideo? _, AudioTrack? _) {
          builds++;
          return const SizedBox.shrink();
        },
      ),
    );
    participant
      ..hasScreenShare = true
      ..emit();
    await tester.pump();
    expect(builds, 2);
    participant.emit();
    await tester.pump();
    expect(builds, 2);
  });
}
