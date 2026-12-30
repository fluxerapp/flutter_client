import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';

final Provider<int?> loweredFramerateProvider = Provider.autoDispose<int?>((
  Ref ref,
) {
  final EngineTransport? engine = ref.watch(
    voiceSessionProvider.select((VoiceSessionState s) => s.engine),
  );
  if (engine == null) {
    return null;
  }
  engine.streams.addListener(ref.invalidateSelf);
  ref.onDispose(() => engine.streams.removeListener(ref.invalidateSelf));
  return engine.streams.loweredFramerate;
});
