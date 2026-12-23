import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const MethodChannel channel = MethodChannel('FlutterWebRTC.Method');

  for (final bool shareAudio in <bool>[false, true]) {
    test('P2P passes audio=$shareAudio to the native screen capturer', () async {
      final VoiceMeshTransport mesh = VoiceMeshTransport(
        connectionId: 'local',
        userId: 'user',
        guildId: null,
        channelId: 'call',
        iceServers: const <VoiceIceServer>[],
        sendSignal:
            ({
              required String? guildId,
              required String channelId,
              required String to,
              required Map<String, Object?> data,
            }) => false,
        onRemoteAudioTrack: (_) {},
      );
      addTearDown(mesh.close);
      final TestDefaultBinaryMessenger messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      final List<Object?> requestedAudio = <Object?>[];
      messenger.setMockMethodCallHandler(channel, (MethodCall call) async {
        if (call.method == 'getDisplayMedia') {
          final arguments = call.arguments as Map<Object?, Object?>;
          final constraints = arguments['constraints'] as Map<Object?, Object?>;
          requestedAudio.add(constraints['audio']);
          // Stop at the platform boundary. No device or active call is needed.
          throw PlatformException(code: 'cancelled', message: 'Test cancelled');
        }
        return null;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

      await expectLater(
        mesh.setScreenShare(
          ScreenShareCaptureOptions(captureScreenAudio: shareAudio),
        ),
        throwsA(
          predicate<Object>(
            (Object e) => e.toString().contains('Test cancelled'),
          ),
        ),
      );
      expect(requestedAudio, <bool>[shareAudio]);
      expect(mesh.hasScreenShare, isFalse);
      expect(mesh.local.hasScreenShareAudio, isFalse);
    });
  }
}
