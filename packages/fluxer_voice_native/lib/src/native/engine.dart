import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:fluxer_voice_native/src/backend.dart';
import 'package:fluxer_voice_native/src/native/bindings.dart';
import 'package:fluxer_voice_native/src/sound.dart';

final class NativeVoiceEngine implements EngineBackend {
  NativeVoiceEngine._(this._bindings) {
    _wake = RawReceivePort((Object? _) => _drain());
    _engine = _bindings.create(
      _wake.sendPort.nativePort,
      NativeApi.postCObject.cast(),
    );
  }

  static final VoiceBindings? _loaded = _load();

  static bool get isSupported => _loaded != null;

  static VoiceBindings? _load() {
    try {
      final VoiceBindings bindings = VoiceBindings.load();
      return bindings.abiVersion() == voiceAbiVersion ? bindings : null;
    } on ArgumentError {
      return null;
    }
  }

  static NativeVoiceEngine? open() {
    final VoiceBindings? bindings = _loaded;
    if (bindings == null) {
      return null;
    }
    final NativeVoiceEngine engine = NativeVoiceEngine._(bindings);
    if (engine._engine == nullptr) {
      engine.dispose();
      return null;
    }
    return engine;
  }

  final VoiceBindings _bindings;
  final StreamController<Map<String, Object?>> _events =
      StreamController<Map<String, Object?>>.broadcast(sync: true);
  late final RawReceivePort _wake;
  late Pointer<NativeEngine> _engine;

  @override
  Stream<Map<String, Object?>> get events => _events.stream;

  @override
  int get address => _bindings.videoAddress(_engine);

  @override
  bool send(Map<String, Object?> command) {
    if (_engine == nullptr) {
      return false;
    }
    final Uint8List bytes = utf8.encode(jsonEncode(command));
    final Pointer<Uint8> data = malloc<Uint8>(bytes.length);
    try {
      data.asTypedList(bytes.length).setAll(0, bytes);
      return _bindings.command(_engine, data, bytes.length);
    } finally {
      malloc.free(data);
    }
  }

  @override
  bool playSound(int sound, SoundClip clip, double gain) =>
      _engine != nullptr &&
      withNativeSamples(
        clip.samples,
        (Pointer<Int16> samples) => _bindings.playSound(
          _engine,
          sound,
          samples,
          clip.samples.length,
          clip.channels,
          gain,
        ),
      );

  void _drain() {
    if (_engine == nullptr) {
      return;
    }
    final VoiceBuffer buffer = _bindings.takeEvents(_engine);
    if (buffer.data == nullptr) {
      return;
    }
    final Object? decoded;
    try {
      decoded = jsonDecode(utf8.decode(buffer.data.asTypedList(buffer.len)));
    } finally {
      _bindings.free(buffer);
    }
    for (final Object? event in decoded! as List<Object?>) {
      if (_events.isClosed) {
        return;
      }
      _events.add(event! as Map<String, Object?>);
    }
  }

  @override
  void dispose() {
    final Pointer<NativeEngine> engine = _engine;
    _engine = nullptr;
    if (engine != nullptr) {
      _bindings.destroy(engine);
    }
    _wake.close();
    unawaited(_events.close());
  }
}
