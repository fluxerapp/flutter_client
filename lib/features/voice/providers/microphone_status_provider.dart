import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';

typedef MicrophoneStatus = ({
  bool isTalkingWhileMuted,
  bool usesSystemProcessing,
  bool systemReducesNoise,
});

final microphoneStatusProvider =
    NotifierProvider<MicrophoneStatusNotifier, MicrophoneStatus>(
      MicrophoneStatusNotifier.new,
    );

class MicrophoneStatusNotifier extends Notifier<MicrophoneStatus> {
  @override
  MicrophoneStatus build() {
    final EngineTransport? engine = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.engine),
    );
    if (engine == null) {
      return (
        isTalkingWhileMuted: false,
        usesSystemProcessing: false,
        systemReducesNoise: false,
      );
    }
    MicrophoneStatus read() => (
      isTalkingWhileMuted: engine.call.isTalkingWhileMuted,
      usesSystemProcessing: engine.call.usesSystemProcessing,
      systemReducesNoise: engine.call.systemReducesNoise,
    );
    void onChanged() => state = read();
    engine.addListener(onChanged);
    ref.onDispose(() => engine.removeListener(onChanged));
    return read();
  }
}
