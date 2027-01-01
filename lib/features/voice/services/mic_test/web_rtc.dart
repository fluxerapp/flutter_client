import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/services/mic_test/mic_test.dart';
import 'package:fluxer_app/features/voice/services/settings_applicator.dart';
import 'package:fluxer_app/features/voice/utils/audio/device_selection.dart';
import 'package:fluxer_app/features/voice/utils/audio/route_recovery.dart';
import 'package:fluxer_app/features/voice/utils/audio/visualizer_level.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:livekit_client/livekit_client.dart';

class WebRtcVoiceMicTest implements VoiceMicTest {
  WebRtcVoiceMicTest({required this._applicator});

  final VoiceSettingsApplicator _applicator;
  final ValueNotifier<double> _level = ValueNotifier<double>(0);
  LocalAudioTrack? _track;
  AudioVisualizer? _visualizer;
  EventsListener<AudioVisualizerEvent>? _visualizerListener;
  RTCVideoRenderer? _renderer;
  RTCPeerConnection? _sender;
  RTCPeerConnection? _receiver;

  static const Map<String, dynamic> _kLoopback = <String, dynamic>{
    'iceServers': <Map<String, dynamic>>[],
    'sdpSemantics': 'unified-plan',
  };

  @override
  ValueListenable<double> get level => _level;

  @override
  Future<void> start(VoiceSettingsState settings) async {
    if (!AudioManager.instance.canSwitchSpeakerphone) {
      await voiceDeviceSelection.applyOutput(settings.outputDeviceId);
    }
    final LocalAudioTrack track = await createVoiceMicrophoneTrack(
      _applicator.buildAudioCaptureOptions(settings),
    );
    _track = track;
    await track.start();
    await Helper.setVolume(
      inputVoiceVolumePercentToGain(settings.inputVolume),
      track.mediaStreamTrack,
    );
    final AudioVisualizer visualizer = createVisualizer(
      track,
      options: const AudioVisualizerOptions(barCount: 8),
    );
    _visualizer = visualizer;
    _visualizerListener = visualizer.createListener()
      ..on<AudioVisualizerEvent>(
        (AudioVisualizerEvent event) =>
            _level.value = audioVisualizerPeak(event),
      );
    await visualizer.start();
    await _play(track, settings);
  }

  Future<void> _play(LocalAudioTrack track, VoiceSettingsState settings) async {
    final RTCVideoRenderer renderer = RTCVideoRenderer();
    _renderer = renderer;
    await renderer.initialize();
    final RTCPeerConnection sender = _sender = await createPeerConnection(
      _kLoopback,
    );
    final RTCPeerConnection receiver = (await createPeerConnection(_kLoopback))
      ..onTrack = (RTCTrackEvent event) {
        if (event.track.kind == 'audio' && event.streams.isNotEmpty) {
          renderer.srcObject = event.streams.first;
        }
      };
    _receiver = receiver;
    await sender.addTrack(track.mediaStreamTrack, track.mediaStream);
    final RTCSessionDescription offer = await sender.createOffer();
    await sender.setLocalDescription(offer);
    await receiver.setRemoteDescription(offer);
    final RTCSessionDescription answer = await receiver.createAnswer();
    await receiver.setLocalDescription(answer);
    await sender.setRemoteDescription(answer);
    if (isExplicitVoiceDeviceId(settings.outputDeviceId)) {
      await renderer.audioOutput(settings.outputDeviceId);
    }
    await renderer.setVolume(
      boostedVoiceVolumePercentToTrackVolume(settings.outputVolume),
    );
  }

  @override
  Future<void> update(VoiceSettingsState settings) async {}

  @override
  Future<void> stop() async {
    await _visualizerListener?.dispose();
    _visualizerListener = null;
    await _visualizer?.stop();
    await _visualizer?.dispose();
    _visualizer = null;
    await _sender?.close();
    await _sender?.dispose();
    _sender = null;
    await _receiver?.close();
    await _receiver?.dispose();
    _receiver = null;
    if (_renderer case final RTCVideoRenderer renderer) {
      _renderer = null;
      renderer.srcObject = null;
      await renderer.dispose();
    }
    await _track?.stop();
    _track = null;
    _level.value = 0;
  }
}
