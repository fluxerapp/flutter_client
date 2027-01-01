import 'package:flutter/widgets.dart' show AppLifecycleState;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/audio_hold_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/call_audio_holder.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../helpers/fake_native_voice_session.dart';

class _Transport extends Fake implements VoiceTransport {
  final List<bool> held = <bool>[];

  @override
  void setAudioHeld({required bool held}) => this.held.add(held);
}

class _Session extends VoiceSession {
  _Session(this.initial);

  final VoiceSessionState initial;

  @override
  VoiceSessionState build() => initial;

  VoiceSessionState get seeded => state;

  set seeded(VoiceSessionState value) => state = value;
}

class _Voice extends Notifier<VoiceState?> {
  @override
  VoiceState? build() => null;

  VoiceState? get value => state;

  set value(VoiceState? next) => state = next;
}

final NotifierProvider<_Voice, VoiceState?> _voiceProvider =
    NotifierProvider<_Voice, VoiceState?>(_Voice.new);

void main() {
  final TestWidgetsFlutterBinding binding =
      TestWidgetsFlutterBinding.ensureInitialized();

  late FakeNativeVoiceSession native;
  late _Transport transport;
  late _Session session;
  late ProviderContainer container;
  late _Voice voice;

  VoiceSessionState inCall(VoiceTransport transport) => VoiceSessionState(
    isConnected: true,
    channelId: '1',
    transport: transport,
  );

  setUp(() async {
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    native = FakeNativeVoiceSession();
    addTearDown(native.dispose);
    transport = _Transport();
    session = _Session(inCall(transport));
    container = ProviderContainer(
      overrides: [
        voiceSessionProvider.overrideWith(() => session),
        activeSelfVoiceStateProvider.overrideWith(
          (Ref ref) => ref.watch(_voiceProvider),
        ),
      ],
    )..listen<void>(callAudioHolderProvider, (_, _) {});
    addTearDown(container.dispose);
    voice = container.read(_voiceProvider.notifier);
    await pumpEventQueue();
  });

  Future<void> report({required bool externalCall}) async {
    native
      ..externalCall = externalCall
      ..send();
    await container.pump();
  }

  test('a phone call holds the call audio until it ends', () async {
    await report(externalCall: true);
    expect(transport.held, <bool>[true]);
    await report(externalCall: false);
    expect(transport.held, <bool>[true, false]);
  });

  test('a new transport is held during a phone call', () async {
    await report(externalCall: true);
    final _Transport next = _Transport();
    session.seeded = inCall(next);
    await container.pump();
    expect(next.held, <bool>[true]);
    await report(externalCall: false);
    expect(next.held, <bool>[true, false]);
  });

  test('coming back to the app ends a hold nobody released', () async {
    container.read(audioHoldProvider.notifier).hold();
    await container.pump();
    expect(transport.held, <bool>[true]);

    binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await pumpEventQueue();
    expect(transport.held, <bool>[true, false]);
  });

  test('coming back during the phone call keeps the hold', () async {
    await report(externalCall: true);
    binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await pumpEventQueue();
    expect(transport.held, <bool>[true]);
  });

  test('unmuting in the app ends a hold that will not end', () async {
    await report(externalCall: true);
    voice.value = const VoiceState(userId: '1', channelId: '1', selfMute: true);
    await container.pump();
    expect(transport.held, <bool>[true]);
    voice.value = const VoiceState(userId: '1', channelId: '1');
    await container.pump();
    expect(transport.held, <bool>[true, false]);
  });

  test('leaving the call ends the hold', () async {
    container.read(audioHoldProvider.notifier).hold();
    session.seeded = const VoiceSessionState();
    await container.pump();
    expect(container.read(audioHoldProvider), isFalse);
  });
}
