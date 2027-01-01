import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/audio_hold_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/blocked_microphone_notice.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../helpers/fake_native_voice_session.dart';
import '../../../helpers/test_l10n.dart';

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() =>
      const VoiceSessionState(isConnected: true, channelId: '2');
}

class _Foreground extends AppUiForeground {
  _Foreground(this.initial);

  final bool initial;

  @override
  bool build() => initial;
}

void main() {
  late FakeNativeVoiceSession native;
  late ProviderContainer container;

  Future<void> start(
    WidgetTester tester, {
    VoiceState voice = const VoiceState(userId: '1', channelId: '2'),
    bool foreground = true,
  }) async {
    native = FakeNativeVoiceSession();
    addTearDown(native.dispose);
    container = ProviderContainer(
      overrides: [
        voiceSessionProvider.overrideWith(_Session.new),
        activeSelfVoiceStateProvider.overrideWithValue(voice),
        appUiForegroundProvider.overrideWith(() => _Foreground(foreground)),
        appLocalizationsProvider.overrideWithValue(testL10n),
      ],
    )..listen<void>(blockedMicrophoneNoticeProvider, (_, _) {});
    await tester.pump();
  }

  Future<void> silence(WidgetTester tester, {required bool silenced}) async {
    native
      ..microphoneSilenced = silenced
      ..send();
    await tester.pump(const Duration(milliseconds: 10));
  }

  Iterable<String> messages() => <String>[
    for (final ToastEntry entry in container.read(toastProvider))
      if (entry.isVisible) entry.toast.message,
  ];

  Future<void> finish(WidgetTester tester) async {
    container.dispose();
    await tester.pump(fluxerToastAnimationDuration);
  }

  testWidgets('a microphone that stays blocked is reported', (
    WidgetTester tester,
  ) async {
    await start(tester);
    await silence(tester, silenced: true);
    await tester.pump(const Duration(seconds: 1));
    expect(messages(), isEmpty);
    await tester.pump(const Duration(seconds: 2));
    expect(messages(), <String>[testL10n.voiceMicrophoneBlocked]);
    await silence(tester, silenced: false);
    expect(messages(), isEmpty);
    await finish(tester);
  });

  testWidgets('one blocked period is reported once', (
    WidgetTester tester,
  ) async {
    await start(tester);
    await silence(tester, silenced: true);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(minutes: 5));
    expect(messages(), isEmpty);
    await finish(tester);
  });

  testWidgets('a short block and one right after a report stay quiet', (
    WidgetTester tester,
  ) async {
    await start(tester);
    await silence(tester, silenced: true);
    await tester.pump(const Duration(seconds: 1));
    await silence(tester, silenced: false);
    await tester.pump(const Duration(seconds: 5));
    expect(messages(), isEmpty);

    await silence(tester, silenced: true);
    await tester.pump(const Duration(seconds: 3));
    await silence(tester, silenced: false);
    await silence(tester, silenced: true);
    await tester.pump(const Duration(seconds: 5));
    expect(messages(), isEmpty);
    await finish(tester);
  });

  testWidgets('stays quiet when a phone call explains the silence', (
    WidgetTester tester,
  ) async {
    await start(tester);
    container.read(audioHoldProvider.notifier).hold();
    await silence(tester, silenced: true);
    await tester.pump(const Duration(seconds: 5));
    expect(messages(), isEmpty);
    await finish(tester);
  });

  for (final VoiceState voice in const <VoiceState>[
    VoiceState(userId: '1', channelId: '2', selfMute: true),
    VoiceState(userId: '1', channelId: '2', suppress: true),
  ]) {
    testWidgets('stays quiet when nobody could hear them '
        '(suppressed: ${voice.suppress})', (WidgetTester tester) async {
      await start(tester, voice: voice);
      await silence(tester, silenced: true);
      await tester.pump(const Duration(seconds: 5));
      expect(messages(), isEmpty);
      await finish(tester);
    });
  }

  testWidgets('waits until the app is open', (WidgetTester tester) async {
    await start(tester, foreground: false);
    await silence(tester, silenced: true);
    await tester.pump(const Duration(seconds: 5));
    expect(messages(), isEmpty);
    container.read(appUiForegroundProvider.notifier).setResumed(true);
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    expect(messages(), <String>[testL10n.voiceMicrophoneBlocked]);
    await silence(tester, silenced: false);
    await finish(tester);
  });
}
