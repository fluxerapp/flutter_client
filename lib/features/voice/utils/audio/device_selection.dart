import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/route_recovery.dart';
import 'package:livekit_client/livekit_client.dart';

final VoiceDeviceSelection voiceDeviceSelection = VoiceDeviceSelection();

Future<LocalAudioTrack> createVoiceMicrophoneTrack(
  AudioCaptureOptions options,
) async {
  await voiceDeviceSelection.applyInput(options.deviceId);
  return await LocalAudioTrack.create(options);
}

class VoiceDeviceSelection {
  VoiceDeviceSelection({
    this._selectInput = Helper.selectAudioInput,
    this._selectOutput = Helper.selectAudioOutput,
    Future<List<String>> Function()? outputDeviceIds,
  }) : _outputDeviceIds = outputDeviceIds ?? _readOutputDeviceIds;

  final Future<void> Function(String deviceId) _selectInput;
  final Future<void> Function(String deviceId) _selectOutput;
  final Future<List<String>> Function() _outputDeviceIds;
  bool _inputSelected = false;
  bool _outputSelected = false;

  Future<void> applyInput(String? deviceId) async {
    if (defaultTargetPlatform != TargetPlatform.macOS) {
      return;
    }
    final String target = deviceId ?? kDefaultVoiceDeviceId;
    final bool explicit = isExplicitVoiceDeviceId(target);
    if (!explicit && !_inputSelected) {
      return;
    }
    try {
      await _selectInput(explicit ? target : kDefaultVoiceDeviceId);
      _inputSelected = explicit;
    } on Object catch (error) {
      talker.warning('[Voice] Failed to select audio input: $error');
    }
  }

  Future<void> applyOutput(String deviceId) async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return;
    }
    final bool explicit = isExplicitVoiceDeviceId(deviceId);
    if (!explicit && (!_outputSelected || !isFluxerDesktopOs)) {
      return;
    }
    try {
      final String? target = explicit ? deviceId : await _defaultOutputId();
      if (target == null) {
        return;
      }
      await _selectOutput(target);
      _outputSelected = explicit;
    } on Object catch (error) {
      talker.warning('[Voice] Failed to select audio output: $error');
    }
  }

  Future<String?> _defaultOutputId() async {
    final List<String> ids = await _outputDeviceIds();
    return ids.contains(kDefaultVoiceDeviceId)
        ? kDefaultVoiceDeviceId
        : ids.firstOrNull;
  }

  static Future<List<String>> _readOutputDeviceIds() async => <String>[
    for (final MediaDevice device in await Hardware.instance.enumerateDevices())
      if (device.kind == 'audiooutput') device.deviceId,
  ];
}
