import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_app/features/voice/services/microphone_session_link.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

import '../../../helpers/fake_native_voice_session.dart';

class _Call extends Fake implements EngineCall {
  @override
  int? microphoneSession;
}

class _Engine extends Fake with ChangeNotifier implements EngineTransport {
  final _Call _call = _Call();

  @override
  EngineCall get call => _call;

  void use(int? session) {
    _call.microphoneSession = session;
    notifyListeners();
  }
}

class _Session extends VoiceSession {
  _Session(this.engine);

  final EngineTransport engine;

  @override
  VoiceSessionState build() =>
      VoiceSessionState(isConnected: true, channelId: '1', transport: engine);

  void leave() => state = const VoiceSessionState();
}

void main() {
  test('the system learns which recording is ours', () async {
    final FakeNativeVoiceSession native = FakeNativeVoiceSession();
    addTearDown(native.dispose);
    final _Engine engine = _Engine();
    final _Session session = _Session(engine);
    final ProviderContainer container = ProviderContainer(
      overrides: [voiceSessionProvider.overrideWith(() => session)],
    )..listen<void>(microphoneSessionLinkProvider, (_, _) {});
    addTearDown(container.dispose);

    engine
      ..use(7)
      ..use(7)
      ..use(9);
    session.leave();
    await container.pump();
    engine.use(11);

    expect(native.microphoneSessions, <int?>[7, 9, null]);
  });
}
