import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/testing.dart';

void main() {
  late FakeBackend backend;
  late FakeHost host;
  late EngineClient client;
  late List<EngineAudioFault> faults;
  late EngineMicTest micTest;

  setUp(() {
    backend = FakeBackend();
    host = FakeHost()..hasAudioSession = true;
    client = EngineClient(backend, host);
    faults = <EngineAudioFault>[];
    micTest = EngineMicTest(client, onFault: faults.add);
  });

  tearDown(() => client.dispose());

  void apply() => micTest.apply(
    microphone: const MicrophoneState(open: true, muted: false, gain: 2),
    monitorGain: 0.5,
    inputDevice: 'Mic',
    inputChannels: EngineInputChannels.first,
    outputDevice: 'Speaker',
  );

  test('opens the chosen devices without a call', () async {
    micTest.start(speaker: true);
    apply();
    await pumpEventQueue();
    expect(host.log, contains('startAudio:true'));
    expect(backend.sent('set_deafened').single['deafened'], isFalse);
    expect(backend.sent('set_input_device').single['device'], 'Mic');
    expect(backend.sent('set_input_device').single['channels'], 'first');
    expect(backend.sent('set_output_device').single['device'], 'Speaker');
    final Map<String, Object?> sent = backend.sent('set_mic_test').single;
    expect(sent['monitor_gain'], 0.5);
    expect((sent['microphone']! as Map<String, Object?>)['gain'], 2);
    expect(backend.sent('connect'), isEmpty);
    await micTest.stop();
  });

  test('shows the level and passes faults on', () async {
    micTest.start(speaker: false);
    void listener() {}
    micTest.level.addListener(listener);
    backend
      ..emit('input_level', <String, Object?>{'level': 0.4})
      ..emit('audio_fault', <String, Object?>{'fault': 'microphone'});
    expect(micTest.level.value, 0.4);
    expect(faults, <EngineAudioFault>[EngineAudioFault.microphone]);
    micTest.level.removeListener(listener);
    await micTest.stop();
  });

  test('stops once and ignores later changes', () async {
    micTest.start(speaker: true);
    apply();
    await micTest.stop();
    await micTest.stop();
    apply();
    expect(backend.sent('stop_mic_test'), hasLength(1));
    expect(backend.sent('set_mic_test'), hasLength(1));
    expect(
      host.log.where((String entry) => entry == 'stopAudio'),
      hasLength(1),
    );
  });

  test('leaves the audio session to a call that started meanwhile', () async {
    micTest.start(speaker: true);
    client.startAudio(speaker: true);
    await micTest.stop();
    expect(host.log, isNot(contains('stopAudio')));
  });
}
