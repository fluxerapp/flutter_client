import 'dart:ffi';
import 'dart:io';

const int voiceAbiVersion = 1;

final class NativeEngine extends Opaque {}

final class VoiceBuffer extends Struct {
  external Pointer<Uint8> data;

  @Size()
  external int len;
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
          >('fluxer_voice_buffer_free');

  final int Function() _abiVersion;
  final Pointer<NativeEngine> Function(int, Pointer<Void>) _create;
  final void Function(Pointer<NativeEngine>) _destroy;
  final bool Function(Pointer<NativeEngine>, Pointer<Uint8>, int) _command;
  final VoiceBuffer Function(Pointer<NativeEngine>) _takeEvents;
  final void Function(VoiceBuffer) _free;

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

@Native<Void Function(VoiceBuffer)>(symbol: 'fluxer_voice_buffer_free')
external void _bufferFree(VoiceBuffer buffer);
