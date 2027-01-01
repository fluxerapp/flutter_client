import 'dart:async';

import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sfx_playback.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/system_pip_providers.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class RoomEvents {
  RoomEvents(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  EventsListener<RoomEvent>? _roomEventsListener;

  void bindVoiceRoomEvents({
    required Room room,
    required int attempt,
    required String resolvedChannelId,
    required String? resolvedGuildId,
    required String connectionId,
  }) {
    detachRoomEventsListener();
    _ctx.boundRoomAttemptId = attempt;
    final EventsListener<RoomEvent> listener = room.createListener();
    _roomEventsListener = listener;
    final String? selfIdentity = room.localParticipant?.identity;
    listener
      ..on<RoomConnectedEvent>((RoomConnectedEvent evt) {
        if (!_ctx.media.isLatestRoomAttempt(attempt) ||
            _ctx.connection.isIntentionalTeardown(room)) {
          return;
        }
        _ctx.connection.runVoiceAsync(
          () => _ctx.livekit.onLiveKitRoomConnected(
            room: room,
            attempt: attempt,
            resolvedChannelId: resolvedChannelId,
            resolvedGuildId: resolvedGuildId,
            connectionId: connectionId,
          ),
          label: 'room connected handler',
        );
      })
      ..on<RoomDisconnectedEvent>((RoomDisconnectedEvent evt) {
        if (!_ctx.media.isLatestRoomAttempt(attempt) ||
            _ctx.connection.isIntentionalTeardown(room)) {
          return;
        }
        if (_ctx.hotSwap.regionHotSwapPendingRoom != null) {
          talker.warning(
            '[Voice] LiveKit room disconnected during region change: '
            '${evt.reason}',
          );
          return;
        }
        talker.warning('[Voice] LiveKit room disconnected: ${evt.reason}');
        _ctx.recovery.onLiveKitTransportLost(room: room, reason: evt.reason);
      })
      ..on<RoomReconnectingEvent>((RoomReconnectingEvent _) {
        if (!_ctx.media.isLatestRoomAttempt(attempt)) {
          return;
        }
        state = state.copyWith(isReconnecting: true);
      })
      ..on<RoomReconnectedEvent>((RoomReconnectedEvent _) {
        if (!_ctx.media.isLatestRoomAttempt(attempt)) {
          return;
        }
        _ctx.transports.onReconnected(attempt: attempt);
      })
      ..on<TrackPublishedEvent>((TrackPublishedEvent evt) {
        if (!_ctx.media.isLatestRoomAttempt(attempt) ||
            _ctx.connection.isIntentionalTeardown(room)) {
          return;
        }
        _ctx.connection.runVoiceAsync(
          () => _ctx.remoteAudio.subscribeRemotePublicationIfNeeded(
            evt.publication,
          ),
          label: 'subscribe remote track',
        );
      })
      ..on<TrackSubscribedEvent>((TrackSubscribedEvent evt) {
        if (!_ctx.media.isLatestRoomAttempt(attempt) ||
            _ctx.connection.isIntentionalTeardown(room)) {
          return;
        }
        _ctx.connection.runVoiceAsync(
          () => _ctx.remoteAudio.handleRemoteTrackSubscribed(evt.publication),
          label: 'apply volume to remote track',
        );
      })
      ..on<ParticipantConnectedEvent>((ParticipantConnectedEvent evt) {
        if (_ctx.connection.isIntentionalTeardown(room)) {
          return;
        }
        if (selfIdentity != null && evt.participant.identity == selfIdentity) {
          return;
        }
        if (_ctx.localAudio.isInStageChannel()) {
          return;
        }
        final bool isUserParticipant = evt.participant.identity.startsWith(
          'user_',
        );
        _ctx.connection.runVoiceAsync(
          () => playFluxerSoundEffect(
            prefs: ref.read(soundPreferencesProvider),
            sfx: ref.read(fluxerSfxProvider),
            clip: isUserParticipant
                ? FluxerSfxClip.userJoin
                : FluxerSfxClip.viewerJoin,
          ),
          label: 'participant join sound',
        );
      })
      ..on<ParticipantDisconnectedEvent>((ParticipantDisconnectedEvent evt) {
        if (_ctx.connection.isIntentionalTeardown(room)) {
          return;
        }
        if (selfIdentity != null && evt.participant.identity == selfIdentity) {
          return;
        }
        if (_ctx.localAudio.isInStageChannel()) {
          return;
        }
        final bool isUserParticipant = evt.participant.identity.startsWith(
          'user_',
        );
        _ctx.connection.runVoiceAsync(
          () => playFluxerSoundEffect(
            prefs: ref.read(soundPreferencesProvider),
            sfx: ref.read(fluxerSfxProvider),
            clip: isUserParticipant
                ? FluxerSfxClip.userLeave
                : FluxerSfxClip.viewerLeave,
          ),
          label: 'participant leave sound',
        );
      });
  }

  void detachRoomEventsListener() {
    _ctx.boundRoomAttemptId = null;
    final EventsListener<RoomEvent>? listener = _roomEventsListener;
    _roomEventsListener = null;
    if (listener != null) {
      unawaited(listener.dispose());
    }
  }

  void updateViewerStreamKeys(List<String> viewerStreamKeys) {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null) {
      return;
    }
    if (s.engine case final EngineTransport engine) {
      _ctx.engine.watchStreams(engine, viewerStreamKeys);
      return;
    }
    final VoiceState? current = _ctx.teardown.selfConnectionVoiceState();
    ref
        .read(gatewayConnectionProvider)
        .updateVoiceState(
          GatewayVoiceStateUpdate(
            guildId: s.guildId,
            channelId: s.channelId,
            selfMute: current?.selfMute ?? false,
            selfDeaf: current?.selfDeaf ?? false,
            selfVideo: current?.selfVideo ?? false,
            selfStream: current?.selfStream ?? false,
            viewerStreamKeys: viewerStreamKeys,
            connectionId: s.activeConnectionId,
            isMobile: isFluxerNativeMobileOs,
          ),
        );
  }

  Future<void> refreshLocalCameraAfterOrientationChange() async {
    final Room? room = state.liveKitRoom;
    final VoiceTransport? transport = state.transport;
    if ((room == null && transport == null) ||
        !state.isConnected ||
        _ctx.togglingVideo ||
        ref.read(voiceSystemPipActiveProvider)) {
      return;
    }
    final DateTime now = DateTime.now();
    if (_ctx.lastCameraOrientationRefresh != null) {
      if (now.difference(_ctx.lastCameraOrientationRefresh!) <
          const Duration(milliseconds: 300)) {
        return;
      }
    }
    _ctx.lastCameraOrientationRefresh = now;
    _ctx.togglingVideo = true;
    try {
      await _restartLocalCamera(room: room, transport: transport);
    } finally {
      _ctx.togglingVideo = false;
    }
  }

  Future<void> restartStalledCamera() => _withStalledCamera(
    (VoiceTransport transport) =>
        _restartLocalCamera(room: null, transport: transport),
  );

  Future<void> stopStalledCamera() =>
      _withStalledCamera((VoiceTransport transport) async {
        await transport.setCamera(null);
        await _ctx.media.reportLostCamera();
      });

  Future<void> _withStalledCamera(
    Future<void> Function(VoiceTransport transport) action,
  ) async {
    final VoiceTransport? transport = state.transport;
    if (transport == null || !transport.isCameraOn || _ctx.togglingVideo) {
      return;
    }
    _ctx.togglingVideo = true;
    try {
      await action(transport);
    } finally {
      _ctx.togglingVideo = false;
    }
  }

  Future<void> _restartLocalCamera({
    required Room? room,
    required VoiceTransport? transport,
  }) async {
    final CameraCaptureOptions opts = _ctx.media.cameraCaptureOptions();
    if (transport != null) {
      try {
        await transport.restartCamera(opts);
      } on Object catch (e) {
        talker.warning('[Voice] Restarting the camera failed: $e');
      }
      await _ctx.media.reportLostCamera();
      return;
    }
    final LocalParticipant? lp = room?.localParticipant;
    if (lp == null) {
      return;
    }
    for (final LocalTrackPublication<LocalVideoTrack> pub
        in lp.videoTrackPublications) {
      if (pub.isScreenShare) {
        continue;
      }
      final LocalVideoTrack? track = pub.track;
      if (track == null) {
        continue;
      }
      try {
        await track.restartTrack(opts);
      } on Object catch (e) {
        talker.warning('[Voice] restartTrack after orientation: $e');
      }
      return;
    }
  }
}
