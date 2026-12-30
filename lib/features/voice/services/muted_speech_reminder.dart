import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/microphone_status_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/gateway.dart';

final mutedSpeechReminderProvider = Provider<void>((Ref ref) {
  final _Reminder reminder = _Reminder(ref);
  ref
    ..listen<bool>(
      microphoneStatusProvider.select(
        (MicrophoneStatus status) => status.isTalkingWhileMuted,
      ),
      (_, bool talking) {
        if (talking) {
          reminder.show();
        }
      },
    )
    ..listen<LocalVoiceStateData>(localVoiceStateProvider, (
      _,
      LocalVoiceStateData local,
    ) {
      if (!local.selfMute) {
        reminder.hide();
      }
    });
});

class _Reminder {
  _Reminder(this._ref);

  static const Duration _kPause = Duration(seconds: 30);
  static const Duration _kShown = Duration(seconds: 10);

  final Ref _ref;
  final Stopwatch _sinceShown = Stopwatch();
  FluxerToast? _toast;

  bool get _isMutedByChoice {
    final LocalVoiceStateData local = _ref.read(localVoiceStateProvider);
    final VoiceState? voice = _ref.read(activeSelfVoiceStateProvider);
    final bool locked =
        voice != null && (voice.mute || voice.deaf || voice.suppress);
    return local.selfMute && !local.selfDeaf && !locked;
  }

  void show() {
    final bool paused = _sinceShown.isRunning && _sinceShown.elapsed < _kPause;
    if (paused ||
        !_isMutedByChoice ||
        !_ref.read(voiceSettingsProvider).warnWhenTalkingMuted) {
      return;
    }
    _sinceShown
      ..reset()
      ..start();
    final FluxerLocalizations l10n = _ref.read(appLocalizationsProvider);
    final FluxerToast toast = _toast = FluxerToast(
      message: l10n.voiceMutedSpeech,
      variant: FluxerToastVariant.warning,
      duration: _kShown,
      action: FluxerToastAction(
        label: l10n.voiceControlUnmute,
        onPressed: _unmute,
      ),
    );
    _ref.read(toastProvider.notifier).show(toast);
  }

  void hide() {
    _sinceShown.stop();
    if (_toast case final FluxerToast toast) {
      _toast = null;
      _ref.read(toastProvider.notifier).hide(toast);
    }
  }

  void _unmute() {
    if (_isMutedByChoice) {
      unawaited(_ref.read(voiceSessionProvider.notifier).toggleSelfMute());
    }
  }
}
