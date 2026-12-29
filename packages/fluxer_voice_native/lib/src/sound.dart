import 'dart:async';
import 'dart:ffi';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_voice_native/src/native/bindings.dart';

const int _kSampleRate = 48000;
const int _kSampleBytes = 2;
const int _kSampleLimit = 32768;
const int _kWavHeaderBytes = 44;

@immutable
class SoundWaveform {
  const SoundWaveform({required this.lows, required this.highs});

  final Float32List lows;
  final Float32List highs;
}

@immutable
class SoundClip {
  const SoundClip({required this.samples, required this.channels});

  static const Duration kMaxSourceDuration = Duration(minutes: 10);

  static Future<SoundClip?> decode(Uint8List bytes) =>
      Isolate.run(() => _decode(bytes, maxChannels: 2));

  final Int16List samples;
  final int channels;

  int get frames => samples.length ~/ channels;

  Duration get duration => Duration(
    microseconds: frames * Duration.microsecondsPerSecond ~/ _kSampleRate,
  );

  SoundClip range(Duration start, Duration end) => SoundClip(
    samples: Int16List.sublistView(
      samples,
      _frameAt(start) * channels,
      _frameAt(end) * channels,
    ),
    channels: channels,
  );

  int _frameAt(Duration time) => math.min(
    frames,
    (time.inMicroseconds * _kSampleRate / Duration.microsecondsPerSecond)
        .round(),
  );

  Future<Uint8List?> encode() {
    final Int16List samples = Int16List.fromList(this.samples);
    final int channels = this.channels;
    return Isolate.run(() => _encode(samples, channels));
  }

  SoundWaveform waveform(int bins) {
    final Float32List lows = Float32List(bins);
    final Float32List highs = Float32List(bins);
    for (int bin = 0; bin < bins; bin++) {
      final int end = (bin + 1) * frames ~/ bins;
      int low = _kSampleLimit * channels;
      int high = -low;
      for (int frame = bin * frames ~/ bins; frame < end; frame++) {
        int sum = 0;
        for (int channel = 0; channel < channels; channel++) {
          sum += samples[frame * channels + channel];
        }
        low = math.min(low, sum);
        high = math.max(high, sum);
      }
      if (low <= high) {
        lows[bin] = low / channels / _kSampleLimit;
        highs[bin] = high / channels / _kSampleLimit;
      }
    }
    return SoundWaveform(lows: lows, highs: highs);
  }

  Uint8List toWav() {
    final int size = samples.length * _kSampleBytes;
    final Uint8List wav = Uint8List(_kWavHeaderBytes + size);
    ByteData.sublistView(wav)
      ..setUint32(0, 0x52494646)
      ..setUint32(4, _kWavHeaderBytes - 8 + size, Endian.little)
      ..setUint32(8, 0x57415645)
      ..setUint32(12, 0x666d7420)
      ..setUint32(16, 16, Endian.little)
      ..setUint16(20, 1, Endian.little)
      ..setUint16(22, channels, Endian.little)
      ..setUint32(24, _kSampleRate, Endian.little)
      ..setUint32(28, _kSampleRate * channels * _kSampleBytes, Endian.little)
      ..setUint16(32, channels * _kSampleBytes, Endian.little)
      ..setUint16(34, _kSampleBytes * 8, Endian.little)
      ..setUint32(36, 0x64617461)
      ..setUint32(40, size, Endian.little);
    Int16List.sublistView(wav, _kWavHeaderBytes).setAll(0, samples);
    return wav;
  }
}

@immutable
class SoundSource {
  const SoundSource({required this.clip, required this.waveform});

  static Future<SoundSource?> load(Uint8List bytes, {required int bins}) =>
      Isolate.run(() {
        final SoundClip? clip = _decode(bytes, maxChannels: 1);
        return clip == null
            ? null
            : SoundSource(clip: clip, waveform: clip.waveform(bins));
      });

  final SoundClip clip;
  final SoundWaveform waveform;
}

SoundClip? _decode(Uint8List bytes, {required int maxChannels}) {
  final VoiceBindings bindings = VoiceBindings.load();
  final Pointer<Uint8> data = malloc<Uint8>(bytes.length);
  final VoiceSoundBuffer buffer;
  try {
    data.asTypedList(bytes.length).setAll(0, bytes);
    buffer = bindings.decodeSound(
      data,
      bytes.length,
      SoundClip.kMaxSourceDuration.inSeconds,
      maxChannels,
    );
  } finally {
    malloc.free(data);
  }
  if (buffer.data == nullptr) {
    return null;
  }
  try {
    return SoundClip(
      samples: Int16List.fromList(buffer.data.asTypedList(buffer.len)),
      channels: buffer.channels,
    );
  } finally {
    bindings.freeSound(buffer);
  }
}

Uint8List? _encode(Int16List samples, int channels) {
  final VoiceBindings bindings = VoiceBindings.load();
  final VoiceBuffer buffer = withNativeSamples(
    samples,
    (Pointer<Int16> data) =>
        bindings.encodeSound(data, samples.length, channels),
  );
  if (buffer.data == nullptr) {
    return null;
  }
  try {
    return Uint8List.fromList(buffer.data.asTypedList(buffer.len));
  } finally {
    bindings.free(buffer);
  }
}

T withNativeSamples<T>(Int16List samples, T Function(Pointer<Int16>) use) {
  final Pointer<Int16> data = malloc<Int16>(samples.length);
  try {
    data.asTypedList(samples.length).setAll(0, samples);
    return use(data);
  } finally {
    malloc.free(data);
  }
}
