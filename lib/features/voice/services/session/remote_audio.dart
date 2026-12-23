import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/utils/audio/participant_volume_utils.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class RemoteAudio {
  RemoteAudio(this._ctx);

  final SessionContext _ctx;

  @visibleForTesting
  VoiceTrackVolumeSetter trackVolumeSetter = Helper.setVolume;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  String? _resolveUserIdForIdentity(String identity) {
    final String? parsed = parseUserIdFromParticipantIdentity(identity);
    if (parsed != null) {
      return parsed;
    }
    final String? accountUserId = accountUserIdOrNull(ref);
    if (accountUserId == null) {
      return null;
    }
    final Map<String, VoiceState> voiceStates = ref.read(
      voiceStatesMapProvider(accountUserId),
    );
    return resolveUserIdFromVoiceStates(identity, voiceStates.values);
  }

  String? _resolveParticipantUserId(VoiceMediaParticipant participant) {
    return participant.userId ?? _resolveUserIdForIdentity(participant.identity);
  }

  Future<void> applyParticipantVolume(String userId) async {
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    await applyParticipantVolumeToMedia(
      media: state.media,
      userId: userId,
      participantVolumePercent: defaultParticipantVolumeForUser(
        participantVolumes: settings.participantVolumes,
        userId: userId,
      ),
      outputVolumePercent: settings.outputVolume,
      locallyMuted: _effectiveLocalMutes(settings)[userId] ?? false,
      resolveUserId: _resolveParticipantUserId,
      setTrackVolume: trackVolumeSetter,
    );
  }

  Future<void> applyAllParticipantVolumes() async {
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    await applyAllParticipantVolumesToMedia(
      media: state.media,
      participantVolumes: settings.participantVolumes,
      participantLocalMutes: _effectiveLocalMutes(settings),
      outputVolumePercent: settings.outputVolume,
      resolveUserId: _resolveParticipantUserId,
      setTrackVolume: trackVolumeSetter,
    );
  }

  Map<String, bool> _effectiveLocalMutes(VoiceSettingsState settings) {
    return effectiveParticipantLocalMutes(
      participantLocalMutes: settings.participantLocalMutes,
      blockedUserIds: ref.read(blockedUserIdsProvider),
    );
  }

  Future<void> applyParticipantVolumeForPublication(
    RemoteTrackPublication publication,
  ) async {
    if (publication.source == TrackSource.screenShareAudio) {
      return;
    }
    final Track? track = publication.track;
    if (track is! RemoteAudioTrack) {
      return;
    }
    final Participant participant = publication.participant;
    final String? userId = _resolveUserIdForIdentity(participant.identity);
    if (userId == null) {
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
        locallyMuted: _effectiveLocalMutes(settings)[userId] ?? false,
        setTrackVolume: trackVolumeSetter,
      );
    } on Object catch (error) {
      talker.warning('[Voice] Failed to apply participant volume: $error');
    }
  }

  Future<void> subscribeRemotePublicationIfNeeded(
    RemoteTrackPublication publication,
  ) async {
    if (publication.kind != TrackType.AUDIO ||
        publication.source == TrackSource.screenShareAudio) {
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
      await applyParticipantVolumeForPublication(publication);
    } on Object catch (e) {
      talker.warning('[Voice] Failed to subscribe remote track: $e');
    }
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
    final VoiceMeshTransport? mesh = state.mesh;
    final Room? room = state.liveKitRoom;
    if (mesh != null) {
      mesh.setDeafened(deafened: deaf);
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
        if (publication.source == TrackSource.screenShareAudio) {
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
