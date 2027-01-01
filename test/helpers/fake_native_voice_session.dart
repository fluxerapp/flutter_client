import 'dart:async';

import 'package:fluxer_voice/fluxer_voice.dart';

class FakeNativeVoiceSession extends VoiceAudioSessionHostApi {
  FakeNativeVoiceSession() {
    FluxerVoiceAudioSession.instance.debugOverridePlatform(
      api: this,
      sessionStates: _states.stream,
    );
  }

  final StreamController<NativeVoiceSessionState> _states =
      StreamController<NativeVoiceSessionState>.broadcast(sync: true);
  final List<int?> microphoneSessions = <int?>[];
  int clearedMutes = 0;
  bool active = true;
  bool microphoneMuted = false;
  bool microphoneSilenced = false;
  bool externalCall = false;

  NativeVoiceSessionState get _current => NativeVoiceSessionState(
    type: 'state',
    active: active,
    route: NativeVoiceRoute.speaker,
    routes: <NativeVoiceRoute>[NativeVoiceRoute.speaker],
    devices: <NativeVoiceDevice>[],
    telecom: false,
    micSilenced: microphoneSilenced,
    microphoneMuted: microphoneMuted,
    externalCall: externalCall,
  );

  void send() => _states.add(_current);

  @override
  Future<NativeVoiceSessionState> state() async => _current;

  @override
  Future<void> clearMicrophoneMute() async {
    clearedMutes++;
    microphoneMuted = false;
    send();
  }

  @override
  Future<void> setMicrophoneSession(int? session) async =>
      microphoneSessions.add(session);

  void dispose() {
    FluxerVoiceAudioSession.instance.debugReset();
    unawaited(_states.close());
  }
}
