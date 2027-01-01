import 'dart:async';

import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/connection_volume_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/utils/audio/participant_volume_utils.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class RemoteAudio {
  RemoteAudio(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  Future<void> applyParticipantVolume(String userId) async {
    if (state.engine case final EngineTransport engine) {
      _ctx.engine.applyParticipantVolumes(engine, <String>[userId]);
      return;
    }
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    await applyParticipantVolumeToMedia(
      media: state.media,
      userId: userId,
      participantVolumePercent: defaultParticipantVolumeForUser(
        participantVolumes: settings.participantVolumes,
        userId: userId,
      ),
      outputVolumePercent: settings.outputVolume,
      connectionVolumes: ref.read(connectionVolumesProvider),
      locallyMuted: _effectiveLocalMutes(settings)[userId] ?? false,
    );
  }

  Future<void> applyAllParticipantVolumes() async {
    if (state.engine case final EngineTransport engine) {
      _ctx.engine.applyAllVolumes(engine);
      return;
    }
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    await applyAllParticipantVolumesToMedia(
      media: state.media,
      participantVolumes: settings.participantVolumes,
      participantLocalMutes: _effectiveLocalMutes(settings),
      outputVolumePercent: settings.outputVolume,
      connectionVolumes: ref.read(connectionVolumesProvider),
    );
  }

  Map<String, bool> _effectiveLocalMutes(VoiceSettingsState settings) {
    return effectiveParticipantLocalMutes(
      participantLocalMutes: settings.participantLocalMutes,
      blockedUserIds: ref.read(blockedUserIdsProvider),
    );
  }

  Future<void> _applyParticipantVolumeForPublication(
    RemoteTrackPublication publication,
  ) async {
    final Participant participant = publication.participant;
    final String? userId = parseUserIdFromParticipantIdentity(
      participant.identity,
    );
    if (userId == null) {
      return;
    }
    final Track? track = publication.track;
    if (track is! RemoteAudioTrack) {
      return;
    }
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    try {
      await applyParticipantVolumeToTrack(
        track: track,
        participantVolumePercent: defaultParticipantVolumeForUser(
          participantVolumes: settings.participantVolumes,
          userId: userId,
        ),
        outputVolumePercent: settings.outputVolume,
        connectionVolumePercent: connectionVolumeFor(
          participant.identity,
          ref.read(connectionVolumesProvider),
        ),
        locallyMuted: _effectiveLocalMutes(settings)[userId] ?? false,
      );
    } on Object catch (error) {
      talker.warning('[Voice] Failed to apply participant volume: $error');
    }
  }

  Future<void> subscribeRemotePublicationIfNeeded(
    RemoteTrackPublication publication,
  ) async {
    if (publication.source != TrackSource.microphone) {
      return;
    }
    if (_ctx.connection.shouldDeferWebRtcMediaWork('remote_audio_subscribe')) {
      return;
    }
    if (_ctx.connection.effectiveAudioStateForSelfConnection().effectiveDeaf) {
      return;
    }
    try {
      await publication.subscribe();
      _ctx.joinTiming?.markOnce('first_remote_audio');
    } on Object catch (e) {
      talker.warning('[Voice] Failed to subscribe remote track: $e');
    }
  }

  Future<void> handleRemoteTrackSubscribed(
    RemoteTrackPublication publication,
  ) async {
    if (publication.source != TrackSource.microphone) {
      return;
    }
    if (_ctx.connection.effectiveAudioStateForSelfConnection().effectiveDeaf) {
      await publication.unsubscribe();
      return;
    }
    await _applyParticipantVolumeForPublication(publication);
  }

  Future<void> reconcileRemoteAudioSubscriptions({
    required bool deaf,
    required String reason,
  }) async {
    if (!_ctx.connection.hasTransport()) {
      return;
    }
    if (!state.isConnected && !state.isConnecting) {
      return;
    }
    if (_ctx.connection.shouldDeferWebRtcMediaWork('reconcile_remote_audio')) {
      return;
    }
    final VoiceTransport? transport = state.transport;
    final Room? room = state.liveKitRoom;
    if (transport != null) {
      transport.setDeafened(deafened: deaf);
    } else if (room != null) {
      await _reconcileLiveKitRemoteAudio(room, deaf: deaf, reason: reason);
    }
    if (!deaf) {
      await applyAllParticipantVolumes();
    }
  }

  Future<void> _reconcileLiveKitRemoteAudio(
    Room room, {
    required bool deaf,
    required String reason,
  }) async {
    final List<Future<void>> pending = <Future<void>>[];
    for (final RemoteParticipant participant
        in room.remoteParticipants.values) {
      for (final RemoteTrackPublication publication
          in participant.audioTrackPublications) {
        if (publication.source != TrackSource.microphone) {
          continue;
        }
        try {
          if (deaf && publication.subscribed) {
            pending.add(publication.unsubscribe());
          } else if (!deaf && !publication.subscribed) {
            pending.add(publication.subscribe());
          }
        } on Object catch (e) {
          talker.warning(
            '[Voice] Failed to reconcile remote audio ($reason, '
            'participant=${participant.identity}): $e',
          );
        }
      }
    }
    if (pending.isNotEmpty) {
      await Future.wait(pending);
    }
  }
}
