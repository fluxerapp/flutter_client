import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/audio_hold_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/system_audio_status_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/effective_audio_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_dart/gateway.dart';

final _isBlockedProvider = Provider<bool>((Ref ref) {
  final bool silenced = ref.watch(
    systemAudioStatusProvider.select(
      (SystemAudioStatus s) => s.microphoneSilenced && !s.externalCall,
    ),
  );
  if (!silenced ||
      ref.watch(audioHoldProvider) ||
      !ref.watch(
        voiceSessionProvider.select((VoiceSessionState s) => s.isConnected),
      )) {
    return false;
  }
  final VoiceState? voice = ref.watch(activeSelfVoiceStateProvider);
  return voice != null &&
      effectiveAudioStateFromVoiceState(
        voiceState: voice,
        fallbackSelfMute: true,
        fallbackSelfDeaf: false,
      ).micShouldPublish;
});

final blockedMicrophoneNoticeProvider = Provider<void>((Ref ref) {
  final _Notice notice = _Notice(ref);
  ref
    ..onDispose(notice.dispose)
    ..listen<bool>(
      _isBlockedProvider,
      (_, bool blocked) => notice.onBlocked(blocked: blocked),
    )
    ..listen<bool>(appUiForegroundProvider, (_, _) => notice.schedule());
});

class _Notice {
  _Notice(this._ref);

  static const Duration _kDelay = Duration(seconds: 2);
  static const Duration _kPause = Duration(minutes: 1);
  static const Duration _kShown = Duration(seconds: 10);

  final Ref _ref;
  bool _isBlocked = false;
  bool _wasShown = false;
  DateTime? _shownAt;
  Timer? _timer;
  FluxerToast? _toast;

  void onBlocked({required bool blocked}) {
    _isBlocked = blocked;
    _wasShown = false;
    if (!blocked) {
      _hide();
    }
    schedule();
  }

  void schedule() {
    _timer?.cancel();
    _timer = null;
    if (!_isBlocked || _wasShown || !_ref.read(appUiForegroundProvider)) {
      return;
    }
    final DateTime? shownAt = _shownAt;
    final Duration pause = shownAt == null
        ? Duration.zero
        : _kPause - clock.now().difference(shownAt);
    _timer = Timer(pause > _kDelay ? pause : _kDelay, _show);
  }

  void _show() {
    _timer = null;
    _wasShown = true;
    _shownAt = clock.now();
    final FluxerToast toast = _toast = FluxerToast(
      message: _ref.read(appLocalizationsProvider).voiceMicrophoneBlocked,
      variant: FluxerToastVariant.warning,
      duration: _kShown,
    );
    _ref.read(toastProvider.notifier).show(toast);
  }

  void _hide() {
    if (_toast case final FluxerToast toast) {
      _toast = null;
      _ref.read(toastProvider.notifier).hide(toast);
    }
  }

  void dispose() => _timer?.cancel();
}
