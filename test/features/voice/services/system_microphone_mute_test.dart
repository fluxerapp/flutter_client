import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/audio_hold_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/system_microphone_mute.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../helpers/fake_native_voice_session.dart';

const VoiceState _open = VoiceState(userId: '1', channelId: '2');

class _Voice extends Notifier<VoiceState> {
  @override
  VoiceState build() => _open;

  VoiceState get value => state;

  set value(VoiceState next) => state = next;
}

final NotifierProvider<_Voice, VoiceState> _voiceProvider =
    NotifierProvider<_Voice, VoiceState>(_Voice.new);

class _Local extends LocalVoiceState {
  @override
  LocalVoiceStateData build() => const LocalVoiceStateData();
}

class _Session extends VoiceSession {
  final List<bool> mutes = <bool>[];

  @override
  VoiceSessionState build() =>
      const VoiceSessionState(isConnected: true, channelId: '2');

  @override
  Future<void> setSelfMute({
    required bool isMuted,
    bool playSound = false,
  }) async {
    mutes.add(isMuted);
    ref.read(_voiceProvider.notifier).value = VoiceState(
      userId: '1',
      channelId: '2',
      selfMute: isMuted,
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeNativeVoiceSession native;
  late _Session session;
  late ProviderContainer container;

  setUp(() async {
    native = FakeNativeVoiceSession();
    addTearDown(native.dispose);
    session = _Session();
    container = ProviderContainer(
      overrides: [
        voiceSessionProvider.overrideWith(() => session),
        localVoiceStateProvider.overrideWith(_Local.new),
        activeSelfVoiceStateProvider.overrideWith(
          (Ref ref) => ref.watch(_voiceProvider),
        ),
      ],
    )..listen<void>(systemMicrophoneMuteProvider, (_, _) {});
    addTearDown(container.dispose);
    await pumpEventQueue();
  });

  void voiceIs(VoiceState next) =>
      container.read(_voiceProvider.notifier).value = next;

  Future<void> systemMute({required bool muted}) async {
    native
      ..microphoneMuted = muted
      ..send();
    await pumpEventQueue();
  }

  test('follows a system mute and undoes it with the system', () async {
    await systemMute(muted: true);
    await systemMute(muted: false);
    expect(session.mutes, <bool>[true, false]);
    expect(native.clearedMutes, 0);
    await systemMute(muted: true);
    await session.setSelfMute(isMuted: false);
    await pumpEventQueue();
    expect(native.clearedMutes, 1);
  });

  test('a system unmute leaves someone who was muted alone', () async {
    voiceIs(const VoiceState(userId: '1', channelId: '2', selfMute: true));
    await pumpEventQueue();
    await systemMute(muted: true);
    await systemMute(muted: false);
    expect(session.mutes, isNot(contains(false)));
  });

  test('unmuting in the app lifts the system mute once', () async {
    await systemMute(muted: true);
    await session.setSelfMute(isMuted: false);
    await pumpEventQueue();
    expect(native.clearedMutes, 1);
    expect(session.mutes, <bool>[true, false]);
  });

  test('a stage listener stays muted after a system unmute', () async {
    await systemMute(muted: true);
    voiceIs(
      const VoiceState(
        userId: '1',
        channelId: '2',
        selfMute: true,
        suppress: true,
      ),
    );
    await systemMute(muted: false);
    expect(session.mutes, <bool>[true]);
  });

  test('muting a phone call does not touch the held call', () async {
    final AudioHold hold = container.read(audioHoldProvider.notifier)..hold();
    await systemMute(muted: true);
    await systemMute(muted: false);
    hold.release();
    await pumpEventQueue();
    expect(session.mutes, isEmpty);
  });

  test('a phone call that lifts the system mute does not unmute', () async {
    await systemMute(muted: true);
    native
      ..externalCall = true
      ..send();
    await pumpEventQueue();
    await systemMute(muted: false);
    native.externalCall = false;
    await systemMute(muted: false);
    expect(session.mutes, <bool>[true]);
  });

  test('releasing the microphone does not unmute anyone', () async {
    await systemMute(muted: true);
    native.active = false;
    await systemMute(muted: false);
    native.active = true;
    await systemMute(muted: false);
    expect(session.mutes, <bool>[true]);
  });
}
