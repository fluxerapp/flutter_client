import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/src/native/engine.dart';
import 'package:fluxer_voice_native/testing.dart';

const Duration _kLength = Duration(milliseconds: 1500);

SoundClip _tone({int channels = 1}) => SoundClip(
  channels: channels,
  samples: Int16List.fromList(<int>[
    for (int frame = 0; frame < 72000; frame++)
      for (int channel = 0; channel < channels; channel++)
        (math.sin(frame / 48000 * 440 * 2 * math.pi) * 12000).round(),
  ]),
);

void main() {
  test('reads back a sound it encoded for upload', () async {
    final Uint8List? encoded = await _tone(channels: 2).encode();
    expect(String.fromCharCodes(encoded!.take(4)), 'OggS');
    final SoundClip? decoded = await SoundClip.decode(encoded);
    expect(decoded!.duration, _kLength);
  });

  test('writes a WAV file any player understands', () async {
    final SoundClip tone = _tone();
    final SoundClip? decoded = await SoundClip.decode(tone.toWav());
    expect(decoded!.channels, 1);
    expect(decoded.samples, tone.samples);
  });

  test('prepares a recording for trimming', () async {
    final SoundSource? source = await SoundSource.load(
      _tone(channels: 2).toWav(),
      bins: 10,
    );
    expect(source!.clip.channels, 1);
    expect(source.clip.duration, _kLength);
    expect(source.waveform.highs, everyElement(closeTo(12000 / 32768, 0.01)));
    expect(source.waveform.lows, everyElement(closeTo(-12000 / 32768, 0.01)));
    expect(await SoundSource.load(Uint8List(3), bins: 10), isNull);
  });

  test('returns nothing for a file that is not audio', () async {
    expect(await SoundClip.decode(Uint8List.fromList(<int>[1, 2, 3])), isNull);
    expect(await SoundClip.decode(Uint8List(0)), isNull);
  });

  test('cuts out a range', () {
    final SoundClip part = _tone(
      channels: 2,
    ).range(const Duration(milliseconds: 250), const Duration(seconds: 9));
    expect(part.duration, const Duration(milliseconds: 1250));
    expect(part.samples.length, 60000 * 2);
  });

  test('measures how loud each part is', () {
    final SoundClip clip = SoundClip(
      channels: 1,
      samples: Int16List.fromList(<int>[0, 100, -16384, 5, 32767, 0]),
    );
    final SoundWaveform waveform = clip.waveform(3);
    expect(waveform.lows, <Matcher>[
      closeTo(0, 0.0001),
      closeTo(-0.5, 0.0001),
      closeTo(0, 0.0001),
    ]);
    expect(waveform.highs, <Matcher>[
      closeTo(100 / 32768, 0.0001),
      closeTo(5 / 32768, 0.0001),
      closeTo(1, 0.0001),
    ]);
  });

  test('an engine without a call plays nothing', () {
    final NativeVoiceEngine engine = NativeVoiceEngine.open()!;
    addTearDown(engine.dispose);
    expect(engine.playSound(1, _tone(), 1), isFalse);
  });

  group('playing', () {
    late FakeBackend backend;
    late EngineClient client;

    setUp(() {
      backend = FakeBackend();
      client = EngineClient(backend, FakeHost());
    });

    test('ends when the engine says so', () async {
      final EngineSound first = client.playSound(_tone(), gain: 0.5)!;
      final EngineSound second = client.playSound(_tone(), gain: 2)!;
      expect(backend.sounds.map((sound) => (sound.$1, sound.$3)), <Object>[
        (1, 0.5),
        (2, 2),
      ]);
      second
        ..setGain(1)
        ..stop();
      expect(backend.sent('set_sound_gain').single, <String, Object?>{
        'type': 'set_sound_gain',
        'sound': 2,
        'gain': 1.0,
      });
      expect(backend.sent('stop_sound').single['sound'], 2);

      bool firstEnded = false;
      first.ended.then((_) => firstEnded = true).ignore();
      backend.emit('sound_ended', <String, Object?>{'sound': 2});
      await second.ended;
      expect(firstEnded, isFalse);
      await client.dispose();
      await first.ended;
    });

    test('tells when the engine could not play it', () {
      backend.playsSounds = false;
      expect(client.playSound(_tone(), gain: 1), isNull);
    });
  });
}
