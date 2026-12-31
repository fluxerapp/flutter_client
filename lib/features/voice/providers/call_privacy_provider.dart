import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/domain/verified_people.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/verified_people_provider.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_app/features/voice/services/identity_store.dart';
import 'package:fluxer_app/features/voice/services/viewer_stream_coordinator.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/stream_viewers.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

final Provider<CallPrivacy?> callPrivacyProvider =
    Provider.autoDispose<CallPrivacy?>((Ref ref) {
      final EngineTransport? engine = ref.watch(
        voiceSessionProvider.select((VoiceSessionState s) => s.engine),
      );
      if (engine == null || engine.call.grant.stage) {
        return null;
      }
      engine.call.addListener(ref.invalidateSelf);
      engine.streams.addListener(ref.invalidateSelf);
      ref.onDispose(() {
        engine.call.removeListener(ref.invalidateSelf);
        engine.streams.removeListener(ref.invalidateSelf);
      });
      final List<VoiceState> voiceStates =
          ref.watch(sessionStreamSourcesProvider)?.voiceStates ??
          const <VoiceState>[];
      final List<StreamPrivacy> streams = <StreamPrivacy>[
        for (final VoiceState stream in voiceStates)
          if (stream.selfStream && stream.connectionId != null)
            _streamPrivacy(engine, stream, voiceStates),
      ]..sort((StreamPrivacy a, StreamPrivacy b) => _compare(engine, a, b));
      return CallPrivacy(
        code: engine.call.privacyCode,
        isAlone: engine.call.isAlone,
        streams: streams,
        people: _people(engine, ref.watch(verifiedPeopleProvider)),
        onlyThisCall: ref.watch(unsavedIdentityProvider) == engine.connectionId,
        sharesPreviews: streams.any(
          (StreamPrivacy stream) =>
              stream.connectionId != engine.connectionId ||
              !ref.watch(
                advancedPreferencesProvider.select(
                  (preferences) => preferences.disableStreamPreviews,
                ),
              ),
        ),
      );
    });

List<PersonPrivacy> _people(EngineTransport engine, VerifiedKeys verified) =>
    <PersonPrivacy>[
      for (final EngineParticipant participant in engine.call.remote.values)
        if (participant.publicKey case final String publicKey)
          PersonPrivacy(
            connectionId: participant.sessionId,
            userId: participant.userId,
            publicKey: publicKey,
            isVerified:
                verified.containsKey(participant.userId) &&
                verified.isVerified(
                  participant.userId,
                  IdentityStore.fingerprint(publicKey),
                ),
          ),
    ]..sort((PersonPrivacy a, PersonPrivacy b) {
      final int byUser = a.userId.compareTo(b.userId);
      return byUser != 0 ? byUser : a.connectionId.compareTo(b.connectionId);
    });

StreamPrivacy _streamPrivacy(
  EngineTransport engine,
  VoiceState voice,
  List<VoiceState> voiceStates,
) {
  final String connectionId = voice.connectionId!;
  final EngineStream? stream = engine.streams.streamOf(connectionId);
  final bool own = connectionId == engine.connectionId;
  final bool watched = own
      ? voiceStates.any(
          (VoiceState viewer) =>
              viewer.connectionId != connectionId &&
              watchesStream(viewer, voice),
        )
      : stream != null;
  final String? code = stream == null || !watched
      ? null
      : engine.streams.sharesCallKeys(stream)
      ? engine.call.privacyCode
      : stream.privacyCode;
  return StreamPrivacy(
    connectionId: connectionId,
    userId: voice.userId,
    code: code,
    state: !watched
        ? own
              ? StreamPrivacyState.noViewers
              : StreamPrivacyState.notWatched
        : code == null
        ? StreamPrivacyState.securing
        : StreamPrivacyState.code,
  );
}

int _compare(EngineTransport engine, StreamPrivacy a, StreamPrivacy b) {
  final bool ownA = a.connectionId == engine.connectionId;
  final bool ownB = b.connectionId == engine.connectionId;
  if (ownA != ownB) {
    return ownA ? -1 : 1;
  }
  final int byUser = a.userId.compareTo(b.userId);
  return byUser != 0 ? byUser : a.connectionId.compareTo(b.connectionId);
}
