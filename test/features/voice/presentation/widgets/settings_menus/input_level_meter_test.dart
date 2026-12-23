import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' show MediaStreamTrack;
import 'package:fluxer_app/features/settings/presentation/widgets/audio_level_meter.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/input_level_meter.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_signal.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:livekit_client/livekit_client.dart';

import '../../../../../helpers/pump_fluxer_app.dart';

class _MediaTrack extends Fake implements MediaStreamTrack {
  _MediaTrack(this.id);

  @override
  final String id;
}

class _Microphone extends Fake implements LocalAudioTrack {
  _Microphone(String id) : mediaStreamTrack = _MediaTrack(id);

  @override
  final MediaStreamTrack mediaStreamTrack;
}

class _LocalParticipant extends Fake
    with ChangeNotifier
    implements VoiceMeshLocalParticipant {
  void changed() => notifyListeners();

  bool get listening => hasListeners;
}

class _Mesh extends Fake implements VoiceMeshTransport {
  @override
  final _LocalParticipant local = _LocalParticipant();

  LocalAudioTrack? microphone;

  @override
  LocalTrack? localTrack(VoiceMeshSource source) =>
      source == VoiceMeshSource.microphone ? microphone : null;
}

class _Session extends VoiceSession {
  _Session(this.mesh);

  final _Mesh mesh;

  @override
  VoiceSessionState build() => VoiceSessionState(mesh: mesh);

  void disconnect() => state = const VoiceSessionState();
}

void main() {
  testWidgets('follows the P2P microphone until the call ends', (
    WidgetTester tester,
  ) async {
    final _Mesh mesh = _Mesh();
    final _Session session = _Session(mesh);
    final List<String> starts = <String>[];
    final List<String> stops = <String>[];
    int listens = 0;
    late MockStreamHandlerEventSink levels;
    final TestDefaultBinaryMessenger messenger =
        tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(const MethodChannel('livekit_client'), (
      MethodCall call,
    ) async {
      final Map<Object?, Object?> args =
          call.arguments as Map<Object?, Object?>;
      final String trackId = args['trackId'] as String;
      if (call.method == 'startVisualizer') {
        starts.add(trackId);
        messenger.setMockStreamHandler(
          EventChannel(
            'io.livekit.audio.visualizer/eventChannel-$trackId-${args['visualizerId']}',
          ),
          MockStreamHandler.inline(
            onListen: (_, events) {
              levels = events;
              listens++;
            },
          ),
        );
      } else if (call.method == 'stopVisualizer') {
        stops.add(trackId);
      }
      return true;
    });
    Future<void> pumpUntil(bool Function() condition) async {
      for (int i = 0; i < 50 && !condition(); i++) {
        await tester.runAsync(() => Future<void>.delayed(Duration.zero));
        await tester.pump();
      }
      await tester.pumpAndSettle();
    }

    double level() =>
        tester.widget<AudioLevelMeter>(find.byType(AudioLevelMeter)).level;

    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [voiceSessionProvider.overrideWith(() => session)],
        child: const VoiceInputLevelMeter(),
      ),
    );
    expect(level(), 0);
    expect(starts, isEmpty);

    mesh.microphone = _Microphone('headset');
    mesh.local.changed();
    await pumpUntil(() => listens == 1);
    expect(starts, <String>['headset']);
    levels.success(<double>[0.1, 0.8, 0.5]);
    await tester.pumpAndSettle();
    expect(level(), 0.8);

    mesh.local.changed();
    mesh.microphone = _Microphone('usb');
    mesh.local.changed();
    await pumpUntil(() => stops.length == 1 && listens == 2);
    expect(stops, <String>['headset']);
    expect(starts, <String>['headset', 'usb']);
    expect(level(), 0);
    levels.success(<double>[0.3]);
    await tester.pumpAndSettle();
    expect(level(), 0.3);

    session.disconnect();
    await pumpUntil(() => stops.length == 2);
    expect(stops, <String>['headset', 'usb']);
    expect(mesh.local.listening, isFalse);
    expect(level(), 0);
  });
}
