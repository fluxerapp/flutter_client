import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fluxer_voice_native/src/client.dart';
import 'package:fluxer_voice_native/src/event.dart';
import 'package:fluxer_voice_native/src/input_level.dart';
import 'package:fluxer_voice_native/src/microphone.dart';

class EngineMicTest {
  EngineMicTest(this._client, {required this._onFault});

  final EngineClient _client;
  final ValueChanged<EngineAudioFault> _onFault;
  late final EngineInputLevel _level = EngineInputLevel(_client.setInputMeter);
  StreamSubscription<EngineEvent>? _subscription;
  int? _audioUse;

  ValueListenable<double> get level => _level;

  void start({required bool speaker}) {
    _audioUse = _client.startAudio(speaker: speaker);
    _subscription = _client.events.listen(_onEvent);
    _client.setDeafened(deafened: false);
  }

  void apply({
    required MicrophoneState microphone,
    required double monitorGain,
    String? inputDevice,
    EngineInputChannels inputChannels = EngineInputChannels.firstTwo,
    String? outputDevice,
  }) {
    if (_audioUse == null) {
      return;
    }
    _client
      ..setInputDevice(inputDevice, channels: inputChannels)
      ..setOutputDevice(outputDevice)
      ..setMicTest(microphone, monitorGain: monitorGain);
  }

  void _onEvent(EngineEvent event) {
    switch (event) {
      case EngineInputLevelEvent(:final double level):
        _level.report(level);
      case EngineAudioFaultEvent(:final EngineAudioFault fault):
        _onFault(fault);
      default:
        break;
    }
  }

  Future<void> stop() async {
    final int? use = _audioUse;
    if (use == null) {
      return;
    }
    _audioUse = null;
    _client.stopMicTest();
    await _subscription?.cancel();
    await _client.stopAudio(use);
  }
}
