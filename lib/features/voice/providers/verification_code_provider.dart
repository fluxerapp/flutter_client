import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'verification_code_provider.g.dart';

@riverpod
Future<String?> verificationCode(
  Ref ref, {
  required String userId,
  required String connectionId,
}) async {
  final EngineCall? call = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState state) => state.engine?.call,
    ),
  );
  final String? publicKey = ref.watch(
    callPrivacyProvider.select(
      (CallPrivacy? privacy) =>
          privacy?.person(userId, connectionId: connectionId)?.publicKey,
    ),
  );
  final EngineParticipant? person = call?.remote[connectionId];
  if (call == null || person == null || publicKey == null) {
    return null;
  }
  return await call.verificationCode(person);
}
