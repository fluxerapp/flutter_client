import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/src/backend.dart';
import 'package:fluxer_voice_native/src/native/engine.dart';
import 'package:fluxer_voice_native/testing.dart';

class _StrictBackend implements EngineBackend {
  _StrictBackend(this._engine);

  final NativeVoiceEngine _engine;
  final Set<Object?> accepted = <Object?>{};

  @override
  int get address => _engine.address;

  @override
  Stream<Map<String, Object?>> get events => _engine.events;

  @override
  bool send(Map<String, Object?> command) {
    expect(_engine.send(command), isTrue, reason: '$command');
    accepted.add(command['type']);
    return true;
  }

  @override
  void dispose() {}
}

void main() {
  late NativeVoiceEngine engine;

  setUp(() {
    engine = NativeVoiceEngine.open()!;
  });

  tearDown(() {
    engine.dispose();
  });

  test('gives the plugin an address to attach to', () {
    expect(engine.address, isNot(0));
  });

  test('refuses a command it does not know', () {
    expect(engine.send(<String, Object?>{'type': 'unknown'}), isFalse);
  });

  test('closes a connection with a bad endpoint', () async {
    final Future<Map<String, Object?>> closed = engine.events.firstWhere(
      (Map<String, Object?> event) =>
          event['type'] == 'state' && event['state'] == 'closed',
    );
    engine.send(<String, Object?>{
      'type': 'connect',
      'connection': 1,
      'kind': 'voice',
      'endpoint': 'https://voice.example.com',
      'token': 'a.b.c',
      'server_id': '1',
      'channel_id': '2',
      'user_id': '3',
      'session_id': 'abc',
    });
    final Map<String, Object?> event = await closed.timeout(
      const Duration(seconds: 10),
    );
    expect(event['reason'], 'rejected');
  });

  test('ignores commands after dispose', () {
    const Map<String, Object?> command = <String, Object?>{
      'type': 'set_deafened',
      'deafened': true,
    };
    expect(engine.send(command), isTrue);
    engine.dispose();
    expect(engine.send(command), isFalse);
    engine = NativeVoiceEngine.open()!;
  });

  test('understands every command the client sends', () async {
    final _StrictBackend backend = _StrictBackend(engine);
    final EngineClient client = EngineClient(
      backend,
      FakeHost()..hasAudioSession = true,
    )..startAudio(speaker: true);
    final int connection = client.connect(testGrant());
    client
      ..setMicrophone(const MicrophoneState(open: true, bitrate: 96000))
      ..setDeafened(deafened: true)
      ..setInputDevice('Mic')
      ..setOutputDevice(null)
      ..setVolume(
        userId: '10',
        source: EngineAudioSource.screenAudio,
        volume: 1.5,
      )
      ..setReceiveOnly(connection, receiveOnly: true)
      ..setVideoWants(connection, const <EngineVideoWant>[
        EngineVideoWant(userId: '10', sessionId: 'a', quality: 50),
      ])
      ..setVideoPublished(connection, published: true)
      ..disconnect(connection);
    await pumpEventQueue();
    expect(backend.accepted, <String>{
      'set_audio_active',
      'connect',
      'set_microphone',
      'set_deafened',
      'set_input_device',
      'set_output_device',
      'set_volume',
      'set_receive_only',
      'set_video_wants',
      'set_video_published',
      'disconnect',
    });
    await client.dispose();
  });
}
