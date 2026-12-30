import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

const int voiceAbiVersion = 2;

final class NativeEngine extends Opaque {}

final class VoiceBuffer extends Struct {
  external Pointer<Uint8> data;

  @Size()
  external int len;
}

final class VoiceSoundBuffer extends Struct {
  external Pointer<Int16> data;

  @Size()
  external int len;

  @Uint32()
  external int channels;
}

abstract interface class VoiceBindings {
  factory VoiceBindings.load() {
    if (Platform.isMacOS &&
        Platform.resolvedExecutable.contains('.app/Contents/MacOS/')) {
      return _BundledBindings(DynamicLibrary.open(_frameworkPath()));
    }
    return const _AssetBindings();
  }

  int abiVersion();

  Pointer<NativeEngine> create(int port, Pointer<Void> post);

  void destroy(Pointer<NativeEngine> engine);

  bool command(Pointer<NativeEngine> engine, Pointer<Uint8> data, int len);

  VoiceBuffer takeEvents(Pointer<NativeEngine> engine);

  int videoAddress(Pointer<NativeEngine> engine);

  void free(VoiceBuffer buffer);

  VoiceSoundBuffer decodeSound(
    Pointer<Uint8> data,
    int len,
    int maxSeconds,
    int maxChannels,
  );

  void freeSound(VoiceSoundBuffer buffer);

  VoiceBuffer encodeSound(Pointer<Int16> samples, int len, int channels);

  bool playSound(
    Pointer<NativeEngine> engine,
    int sound,
    Pointer<Int16> samples,
    int len,
    int channels,
    double gain,
  );
}

final class _AssetBindings implements VoiceBindings {
  const _AssetBindings();

  @override
  int abiVersion() => _abiVersion();

  @override
  Pointer<NativeEngine> create(int port, Pointer<Void> post) =>
      _create(port, post);

  @override
  void destroy(Pointer<NativeEngine> engine) => _destroy(engine);

  @override
  bool command(Pointer<NativeEngine> engine, Pointer<Uint8> data, int len) =>
      _command(engine, data, len);

  @override
  VoiceBuffer takeEvents(Pointer<NativeEngine> engine) => _takeEvents(engine);

  @override
  int videoAddress(Pointer<NativeEngine> engine) =>
      Platform.isWindows || Platform.isLinux
      ? _videoApi(engine).address
      : engine.address;

  @override
  void free(VoiceBuffer buffer) => _bufferFree(buffer);

  @override
  VoiceSoundBuffer decodeSound(
    Pointer<Uint8> data,
    int len,
    int maxSeconds,
    int maxChannels,
  ) => _decodeSound(data, len, maxSeconds, maxChannels);

  @override
  void freeSound(VoiceSoundBuffer buffer) => _soundFree(buffer);

  @override
  VoiceBuffer encodeSound(Pointer<Int16> samples, int len, int channels) =>
      _encodeSound(samples, len, channels);

  @override
  bool playSound(
    Pointer<NativeEngine> engine,
    int sound,
    Pointer<Int16> samples,
    int len,
    int channels,
    double gain,
  ) => _playSound(engine, sound, samples, len, channels, gain);
}

final class _BundledBindings implements VoiceBindings {
  _BundledBindings(DynamicLibrary library)
    : _abiVersion = library.lookupFunction<Uint32 Function(), int Function()>(
        'fluxer_voice_abi_version',
      ),
      _create = library
          .lookupFunction<
            Pointer<NativeEngine> Function(Int64, Pointer<Void>),
            Pointer<NativeEngine> Function(int, Pointer<Void>)
          >('fluxer_voice_create'),
      _destroy = library
          .lookupFunction<
            Void Function(Pointer<NativeEngine>),
            void Function(Pointer<NativeEngine>)
          >('fluxer_voice_destroy'),
      _command = library
          .lookupFunction<
            Bool Function(Pointer<NativeEngine>, Pointer<Uint8>, Size),
            bool Function(Pointer<NativeEngine>, Pointer<Uint8>, int)
          >('fluxer_voice_command'),
      _takeEvents = library
          .lookupFunction<
            VoiceBuffer Function(Pointer<NativeEngine>),
            VoiceBuffer Function(Pointer<NativeEngine>)
          >('fluxer_voice_take_events'),
      _free = library
          .lookupFunction<
            Void Function(VoiceBuffer),
            void Function(VoiceBuffer)
          >('fluxer_voice_buffer_free'),
      _decodeSound = library
          .lookupFunction<
            VoiceSoundBuffer Function(Pointer<Uint8>, Size, Uint32, Uint32),
            VoiceSoundBuffer Function(Pointer<Uint8>, int, int, int)
          >('fluxer_voice_decode_sound'),
      _freeSound = library
          .lookupFunction<
            Void Function(VoiceSoundBuffer),
            void Function(VoiceSoundBuffer)
          >('fluxer_voice_sound_free'),
      _encodeSound = library
          .lookupFunction<
            VoiceBuffer Function(Pointer<Int16>, Size, Uint32),
            VoiceBuffer Function(Pointer<Int16>, int, int)
          >('fluxer_voice_encode_sound'),
      _playSound = library
          .lookupFunction<
            Bool Function(
              Pointer<NativeEngine>,
              Uint32,
              Pointer<Int16>,
              Size,
              Uint32,
              Float,
            ),
            bool Function(
              Pointer<NativeEngine>,
              int,
              Pointer<Int16>,
              int,
              int,
              double,
            )
          >('fluxer_voice_play_sound');

  final int Function() _abiVersion;
  final Pointer<NativeEngine> Function(int, Pointer<Void>) _create;
  final void Function(Pointer<NativeEngine>) _destroy;
  final bool Function(Pointer<NativeEngine>, Pointer<Uint8>, int) _command;
  final VoiceBuffer Function(Pointer<NativeEngine>) _takeEvents;
  final void Function(VoiceBuffer) _free;
  final VoiceSoundBuffer Function(Pointer<Uint8>, int, int, int) _decodeSound;
  final void Function(VoiceSoundBuffer) _freeSound;
  final VoiceBuffer Function(Pointer<Int16>, int, int) _encodeSound;
  final bool Function(
    Pointer<NativeEngine>,
    int,
    Pointer<Int16>,
    int,
    int,
    double,
  )
  _playSound;

  @override
  int abiVersion() => _abiVersion();

  @override
  Pointer<NativeEngine> create(int port, Pointer<Void> post) =>
      _create(port, post);

  @override
  void destroy(Pointer<NativeEngine> engine) => _destroy(engine);

  @override
  bool command(Pointer<NativeEngine> engine, Pointer<Uint8> data, int len) =>
      _command(engine, data, len);

  @override
  VoiceBuffer takeEvents(Pointer<NativeEngine> engine) => _takeEvents(engine);

  @override
  int videoAddress(Pointer<NativeEngine> engine) => engine.address;

  @override
  void free(VoiceBuffer buffer) => _free(buffer);

  @override
  VoiceSoundBuffer decodeSound(
    Pointer<Uint8> data,
    int len,
    int maxSeconds,
    int maxChannels,
  ) => _decodeSound(data, len, maxSeconds, maxChannels);

  @override
  void freeSound(VoiceSoundBuffer buffer) => _freeSound(buffer);

  @override
  VoiceBuffer encodeSound(Pointer<Int16> samples, int len, int channels) =>
      _encodeSound(samples, len, channels);

  @override
  bool playSound(
    Pointer<NativeEngine> engine,
    int sound,
    Pointer<Int16> samples,
    int len,
    int channels,
    double gain,
  ) => _playSound(engine, sound, samples, len, channels, gain);
}

String _frameworkPath() {
  final Directory contents = File(Platform.resolvedExecutable).parent.parent;
  return '${contents.path}/Frameworks/'
      'fluxer_voice_native.framework/fluxer_voice_native';
}

@Native<Uint32 Function()>(symbol: 'fluxer_voice_abi_version')
external int _abiVersion();

@Native<Pointer<NativeEngine> Function(Int64, Pointer<Void>)>(
  symbol: 'fluxer_voice_create',
)
external Pointer<NativeEngine> _create(int port, Pointer<Void> post);

@Native<Void Function(Pointer<NativeEngine>)>(symbol: 'fluxer_voice_destroy')
external void _destroy(Pointer<NativeEngine> engine);

@Native<Bool Function(Pointer<NativeEngine>, Pointer<Uint8>, Size)>(
  symbol: 'fluxer_voice_command',
)
external bool _command(
  Pointer<NativeEngine> engine,
  Pointer<Uint8> data,
  int len,
);

@Native<VoiceBuffer Function(Pointer<NativeEngine>)>(
  symbol: 'fluxer_voice_take_events',
)
external VoiceBuffer _takeEvents(Pointer<NativeEngine> engine);

@Native<Pointer<Void> Function(Pointer<NativeEngine>)>(
  symbol: 'fluxer_voice_video_api',
)
external Pointer<Void> _videoApi(Pointer<NativeEngine> engine);

@Native<VoiceBuffer Function()>(symbol: 'fluxer_voice_video_codecs')
external VoiceBuffer _videoCodecs();

String readVideoCodecs() {
  final VoiceBuffer buffer = _videoCodecs();
  try {
    return utf8.decode(buffer.data.asTypedList(buffer.len));
  } finally {
    _bufferFree(buffer);
  }
}

@Native<Void Function(VoiceBuffer)>(symbol: 'fluxer_voice_buffer_free')
external void _bufferFree(VoiceBuffer buffer);

@Native<VoiceSoundBuffer Function(Pointer<Uint8>, Size, Uint32, Uint32)>(
  symbol: 'fluxer_voice_decode_sound',
)
external VoiceSoundBuffer _decodeSound(
  Pointer<Uint8> data,
  int len,
  int maxSeconds,
  int maxChannels,
);

@Native<Void Function(VoiceSoundBuffer)>(symbol: 'fluxer_voice_sound_free')
external void _soundFree(VoiceSoundBuffer buffer);

@Native<VoiceBuffer Function(Pointer<Int16>, Size, Uint32)>(
  symbol: 'fluxer_voice_encode_sound',
)
external VoiceBuffer _encodeSound(
  Pointer<Int16> samples,
  int len,
  int channels,
);

@Native<
  Bool Function(
    Pointer<NativeEngine>,
    Uint32,
    Pointer<Int16>,
    Size,
    Uint32,
    Float,
  )
>(symbol: 'fluxer_voice_play_sound')
external bool _playSound(
  Pointer<NativeEngine> engine,
  int sound,
  Pointer<Int16> samples,
  int len,
  int channels,
  double gain,
);
