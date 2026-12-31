import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_voice/fluxer_voice.dart' show FluxerVoiceAudioSession;

final microphoneSessionLinkProvider = Provider<void>((Ref ref) {
  if (defaultTargetPlatform != TargetPlatform.android) {
    return;
  }
  int? sent;
  Future<void> send(int? session) async {
    if (session == sent) {
      return;
    }
    sent = session;
    try {
      await FluxerVoiceAudioSession.instance.setMicrophoneSession(session);
    } on Object catch (error) {
      talker.warning('[Voice] Could not name the microphone: $error');
    }
  }

  EngineTransport? engine;
  void onChanged() => unawaited(send(engine?.call.microphoneSession));

  ref
    ..listen<EngineTransport?>(
      voiceSessionProvider.select((VoiceSessionState s) => s.engine),
      (_, EngineTransport? next) {
        engine?.removeListener(onChanged);
        engine = next?..addListener(onChanged);
        onChanged();
      },
      fireImmediately: true,
    )
    ..onDispose(() => engine?.removeListener(onChanged));
});
