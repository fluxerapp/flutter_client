import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

final directConnectionProvider =
    NotifierProvider<DirectConnection, EngineDirect?>(DirectConnection.new);

class DirectConnection extends Notifier<EngineDirect?> {
  @override
  EngineDirect? build() {
    final EngineTransport? engine = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.engine),
    );
    if (engine == null) {
      return null;
    }
    void onChanged() => state = engine.call.direct;
    engine.addListener(onChanged);
    ref.onDispose(() => engine.removeListener(onChanged));
    return engine.call.direct;
  }
}
