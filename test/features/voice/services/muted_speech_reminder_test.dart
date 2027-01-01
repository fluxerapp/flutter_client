import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/microphone_status_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/muted_speech_reminder.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../helpers/test_l10n.dart';

class _Status extends MicrophoneStatusNotifier {
  @override
  MicrophoneStatus build() => (
    isTalkingWhileMuted: false,
    usesSystemProcessing: true,
    systemReducesNoise: false,
  );

  void talk() {
    state = (
      isTalkingWhileMuted: true,
      usesSystemProcessing: true,
      systemReducesNoise: false,
    );
    state = (
      isTalkingWhileMuted: false,
      usesSystemProcessing: true,
      systemReducesNoise: false,
    );
  }
}

class _Local extends LocalVoiceState {
  _Local(this.initial);

  final LocalVoiceStateData initial;

  @override
  LocalVoiceStateData build() => initial;

  void unmute() => state = state.copyWith(selfMute: false);
}

class _Session extends VoiceSession {
  int toggles = 0;

  @override
  VoiceSessionState build() => const VoiceSessionState();

  @override
  Future<void> toggleSelfMute() async => toggles++;
}

class _Settings extends VoiceSettings {
  _Settings({required this.warn});

  final bool warn;

  @override
  VoiceSettingsState build() => VoiceSettingsState(warnWhenTalkingMuted: warn);
}

void main() {
  late _Status status;
  late _Local local;
  late _Session session;

  ProviderContainer start({
    LocalVoiceStateData muted = const LocalVoiceStateData(selfMute: true),
    VoiceState? voice,
    bool warn = true,
  }) {
    status = _Status();
    local = _Local(muted);
    session = _Session();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        microphoneStatusProvider.overrideWith(() => status),
        localVoiceStateProvider.overrideWith(() => local),
        voiceSessionProvider.overrideWith(() => session),
        activeSelfVoiceStateProvider.overrideWithValue(voice),
        voiceSettingsProvider.overrideWith(() => _Settings(warn: warn)),
        appLocalizationsProvider.overrideWithValue(testL10n),
      ],
    )..listen<void>(mutedSpeechReminderProvider, (_, _) {});
    addTearDown(container.dispose);
    return container;
  }

  Iterable<FluxerToast> toasts(ProviderContainer container) => <FluxerToast>[
    for (final ToastEntry entry in container.read(toastProvider))
      if (entry.isVisible) entry.toast,
  ];

  test('talking while muted offers to unmute', () async {
    final ProviderContainer container = start();
    status.talk();
    await container.pump();
    final FluxerToast toast = toasts(container).single;
    expect(toast.message, testL10n.voiceMutedSpeech);
    expect(toast.action?.label, testL10n.voiceControlUnmute);
    toast.action?.onPressed();
    expect(session.toggles, 1);
  });

  test('the reminder goes away with the mute and cannot mute again', () async {
    final ProviderContainer container = start();
    status.talk();
    await container.pump();
    final FluxerToast toast = toasts(container).single;
    local.unmute();
    await container.pump();
    expect(toasts(container), isEmpty);
    toast.action?.onPressed();
    expect(session.toggles, 0);
  });

  test('one reminder is enough for a while', () async {
    final ProviderContainer container = start();
    status.talk();
    await container.pump();
    final int id = container.read(toastProvider).single.id;
    status.talk();
    await container.pump();
    expect(container.read(toastProvider).single.id, id);
  });

  test('stays quiet when unmuting is not the answer', () async {
    for (final ProviderContainer container in <ProviderContainer>[
      start(warn: false),
      start(muted: const LocalVoiceStateData(selfMute: true, selfDeaf: true)),
      start(
        voice: const VoiceState(
          userId: '1',
          channelId: '2',
          selfMute: true,
          mute: true,
        ),
      ),
    ]) {
      status.talk();
      await container.pump();
      expect(toasts(container), isEmpty);
    }
  });
}
