import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/audio_hold_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/system_audio_status_provider.dart';
import 'package:fluxer_dart/gateway.dart';

final callAudioHolderProvider = Provider<void>((Ref ref) {
  if (defaultTargetPlatform != TargetPlatform.android) {
    return;
  }
  void release() => ref.read(audioHoldProvider.notifier).release();
  Future<void> recheck() async {
    if (!ref.read(audioHoldProvider)) {
      return;
    }
    await ref.read(systemAudioStatusProvider.notifier).refresh();
    if (ref.mounted && !ref.read(systemAudioStatusProvider).externalCall) {
      release();
    }
  }

  final AppLifecycleListener lifecycle = AppLifecycleListener(
    onResume: () => unawaited(recheck()),
  );
  ref
    ..onDispose(lifecycle.dispose)
    ..listen<bool>(
      systemAudioStatusProvider.select((SystemAudioStatus s) => s.externalCall),
      (_, bool active) =>
          active ? ref.read(audioHoldProvider.notifier).hold() : release(),
    )
    ..listen<bool>(
      voiceSessionProvider.select((VoiceSessionState s) => s.isInVoice),
      (_, bool inVoice) {
        if (!inVoice) {
          release();
        }
      },
    )
    ..listen<bool?>(
      activeSelfVoiceStateProvider.select((VoiceState? s) => s?.selfMute),
      (bool? previous, bool? next) {
        if ((previous ?? false) && next == false) {
          release();
        }
      },
    )
    ..listen<VoiceTransport?>(
      voiceSessionProvider.select((VoiceSessionState s) => s.transport),
      (_, VoiceTransport? transport) {
        if (ref.read(audioHoldProvider)) {
          transport?.setAudioHeld(held: true);
        }
      },
    )
    ..listen<bool>(
      audioHoldProvider,
      (_, bool held) =>
          ref.read(voiceSessionProvider).transport?.setAudioHeld(held: held),
    );
});
