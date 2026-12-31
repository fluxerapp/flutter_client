import 'dart:async';

import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/session_recovery_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/callkit_engine_gate_provider.dart';
import 'package:fluxer_app/features/voice/providers/connection_volume_provider.dart';
import 'package:fluxer_app/features/voice/providers/direct_consent_provider.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaker_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stream_audio_provider.dart';
import 'package:fluxer_app/features/voice/providers/track_handoff_provider.dart';
import 'package:fluxer_app/features/voice/providers/transmit_provider.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/utils/connection/call_switch_confirm.dart';
import 'package:fluxer_app/features/voice/utils/media/track_renderer_cache.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_audio_session.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_provider.g.dart';

const Duration kVoiceJoinWatchdogDuration = Duration(seconds: 15);

const int kQueuedJoinMaxRetryMs = 30000;

const int kQueuedJoinMinJitterMs = 250;

const int kQueuedJoinMaxRetries = 30;

const Duration kDeferredServerDisconnectDuration = Duration(seconds: 5);

const List<Duration> kMicPublishRetryDelays = <Duration>[
  Duration(seconds: 2),
  Duration(seconds: 5),
];

const Duration kScreenSharePublicationTimeout = Duration(seconds: 8);

const Timeouts kE2eeConnectTimeouts = Timeouts(
  connection: Duration(seconds: 15),
  debounce: Duration(milliseconds: 20),
  publish: Duration(seconds: 30),
  subscribe: Duration(seconds: 15),
  peerConnection: Duration(seconds: 15),
  iceRestart: Duration(seconds: 15),
);

const Duration kLiveKitConnectWatchdogDuration = Duration(seconds: 35);

const Duration kRegionHotSwapTimeoutDuration = Duration(seconds: 10);

const Duration kMeshConversionTimeoutDuration = Duration(seconds: 10);

const List<Duration> kMicPublishFailureRetryDelays = <Duration>[
  Duration(seconds: 15),
  Duration(seconds: 30),
  Duration(seconds: 60),
];

const Duration kPostReadyVoiceReassertDelay = Duration(seconds: 3);

const Duration kUnavailableGuildVoiceGrace = Duration(minutes: 1);

String? normalizeVoiceGuildId(String? value) {
  if (value == null || value.isEmpty) {
    return null;
  }
  return value;
}

@Riverpod(keepAlive: true)
class VoiceSession extends _$VoiceSession {
  late final SessionContext _ctx = SessionContext(
    read: () => state,
    write: (VoiceSessionState value) => state = value,
    ref: () => ref,
  );

  @override
  VoiceSessionState build() {
    final String? accountUserId = accountUserIdOrNull(ref, watch: true);

    ref.onDispose(_ctx.teardown.teardownOnDispose);
    _bindMediaHandoffs();

    if (accountUserId != null) {
      ref
        ..listen<ChannelPermissionCaches>(
          channelPermissionCacheProvider(accountUserId),
          (ChannelPermissionCaches? _, ChannelPermissionCaches _) {
            _ctx.connection.runVoiceAsync(
              _ctx.permissions.onChannelPermissionsChanged,
              label: 'channel permissions changed',
            );
          },
        )
        ..listen<Map<String, VoiceState>>(
          voiceStatesMapProvider(accountUserId),
          (Map<String, VoiceState>? _, Map<String, VoiceState> next) {
            _ctx.mesh.syncMeshRoster(next);
          },
        );
    }

    ref
      ..listen<int>(gatewayFullRecoveryProvider, (int? previous, int next) {
        if (next <= 0 || previous == next) {
          return;
        }
        _ctx.events.schedulePostReadyVoiceReassert();
      })
      ..listen<Set<String>>(
        blockedUserIdsProvider,
        (_, _) => unawaited(applyAllParticipantVolumes()),
      )
      ..listen<VoiceStreamAudioPrefsState>(
        voiceStreamAudioProvider,
        (_, _) => _ctx.engine.applyStreamVolumes(),
      )
      ..listen<DirectConsentState>(
        directConsentProvider,
        (_, _) => _ctx.engine.applyDirectConsent(),
      )
      ..listen<bool>(
        voiceMicrophoneGateOpenProvider,
        (_, bool open) => _ctx.localAudio.applyMicrophoneGate(open: open),
      )
      ..listen<bool>(
        voicePrioritySpeakerProvider,
        (_, _) => _ctx.localAudio.refreshMicrophoneGate(),
      )
      ..listen<Map<String, int>>(
        connectionVolumesProvider,
        (_, _) => unawaited(applyAllParticipantVolumes()),
      )
      ..listen<VoiceSettingsState>(voiceSettingsProvider, (
        VoiceSettingsState? previous,
        VoiceSettingsState next,
      ) {
        if (previous == next) {
          return;
        }
        if (previous?.shareAudioMuted != next.shareAudioMuted) {
          _ctx.engine.applyShareAudio();
        }
        _ctx.connection.runVoiceAsync(
          () => _ctx.localAudio.onVoiceSettingsChanged(previous, next),
          label: 'apply voice settings',
        );
      })
      ..listen<bool>(voiceCallKitEngineSuppressedProvider, (
        bool? previous,
        bool next,
      ) {
        if (previous != true || next) {
          return;
        }
        if (!state.isInVoice) {
          return;
        }
        _ctx.connection.runVoiceAsync(
          () => _ctx.connection.reconcileRemoteAudioForSelfConnection(
            reason: 'callkit_engine_restored',
          ),
          label: 'reconcile remote audio after CallKit',
        );
        unawaited(
          _ctx.localAudio.reconcileLocalAudioPublish(
            reason: 'callkit_engine_restored',
            attempt: _ctx.connectGeneration,
          ),
        );
      });
    return const VoiceSessionState();
  }

  void _bindMediaHandoffs() {
    final VoiceTrackRendererCache<RTCVideoRenderer> renderers = ref.read(
      voiceTrackRendererCacheProvider,
    );
    final VoiceScreenShareAudioSession<AudioTrack> screenShareAudio = ref.read(
      voiceScreenShareAudioSessionProvider,
    );
    listenSelf((VoiceSessionState? previous, VoiceSessionState next) {
      if (next.isInVoice) {
        renderers.markSessionActive();
        screenShareAudio.markSessionActive();
        return;
      }
      if (previous?.isInVoice ?? false) {
        renderers.markSessionEnded();
        screenShareAudio.markSessionEnded();
      }
    });
  }

  void reportJoinError(String errorMessage) =>
      _ctx.connection.reportJoinError(errorMessage);

  Future<void> retryFailedVoiceConnection() async {
    if (await _acquireCallLease()) {
      await _ctx.connection.retryFailedVoiceConnection();
    }
  }

  Future<bool> _acquireCallLease() async {
    final AccountSessionsController? sessions = ref.read(
      accountSessionsProvider,
    );
    return sessions == null ||
        await sessions.callLease.acquire(
              ref.read(sessionAccountIdProvider),
              confirm: confirmCallSwitch,
            ) &&
            ref.mounted;
  }

  void dismissFailedVoiceConnection() =>
      _ctx.connection.dismissFailedVoiceConnection();

  Future<bool> connectToVoiceChannel({
    required String? guildId,
    required String channelId,
    bool startOutgoingCall = false,
    bool ringSilently = false,
    List<String>? outboundRingRecipients,
    bool initialSelfMute = false,
    bool initialSelfDeaf = false,
    bool initialSelfVideo = false,
    bool forceJoin = false,
    bool skipChannelGate = false,
    bool p2p = false,
  }) async {
    if (!await _acquireCallLease()) {
      return false;
    }
    return await _ctx.connection.connectToVoiceChannel(
      guildId: guildId,
      channelId: channelId,
      startOutgoingCall: startOutgoingCall,
      ringSilently: ringSilently,
      outboundRingRecipients: outboundRingRecipients,
      initialSelfMute: initialSelfMute,
      initialSelfDeaf: initialSelfDeaf,
      initialSelfVideo: initialSelfVideo,
      forceJoin: forceJoin,
      skipChannelGate: skipChannelGate,
      p2p: p2p,
    );
  }

  void handleVoiceServerUpdate(VoiceServerUpdateEvent event) =>
      _ctx.connection.handleVoiceServerUpdate(event);

  void handleVoiceServerFluxerUpdate(VoiceServerFluxerUpdateEvent event) =>
      _ctx.connection.handleVoiceServerFluxerUpdate(event);

  void handleStreamCreate(StreamCreateEvent event) =>
      _ctx.engine.onStreamCreate(event);

  void handleStreamServerUpdate(StreamServerUpdateEvent event) =>
      _ctx.engine.onStreamServerUpdate(event);

  void handleStreamDelete(StreamDeleteEvent event) =>
      _ctx.engine.onStreamDelete(event);

  void handleVoiceServerP2pUpdate(VoiceServerP2pUpdateEvent event) =>
      _ctx.connection.handleVoiceServerP2pUpdate(event);

  void handleVoiceSignal(VoiceSignalEvent event) =>
      _ctx.mesh.handleVoiceSignal(event);

  void handleGatewayResumed() => _ctx.mesh.handleGatewayResumed();

  void switchToStandardCall() => _ctx.mesh.switchToStandardCall();

  void syncE2eeFromVoiceStates() => _ctx.e2ee.syncE2eeFromVoiceStates();

  void handleSelfVoiceStateUpdate(VoiceState voiceState) =>
      _ctx.events.handleSelfVoiceStateUpdate(voiceState);

  void handleGuildDeleted(String guildId) =>
      _ctx.events.handleGuildDeleted(guildId);

  bool handleGuildUnavailable(String guildId) =>
      _ctx.events.handleGuildUnavailable(guildId);

  void handleGuildAvailable(String guildId) =>
      _ctx.events.handleGuildAvailable(guildId);

  void handleEntranceSoundPlay(EntranceSoundPlayEvent event) =>
      _ctx.events.handleEntranceSoundPlay(event);

  void handleVoiceJoinQueued(VoiceJoinQueuedEvent event) =>
      _ctx.events.handleVoiceJoinQueued(event);

  void handleGatewayError(GatewayErrorEvent event) =>
      _ctx.events.handleGatewayError(event);

  void playSelfJoinChime() => _ctx.teardown.playSelfJoinChime();

  Future<void> leaveVoice({bool endCall = true}) =>
      _ctx.teardown.leaveVoice(endCall: endCall);

  Future<bool> leaveInterruptedGatewayVoice(String channelId) =>
      _ctx.teardown.leaveInterruptedGatewayVoice(channelId);

  void clearError() => _ctx.teardown.clearError();

  bool get wantsMute => _ctx.pendingSelfMute;

  bool get wantsDeafen => _ctx.pendingSelfDeaf;

  Future<void> toggleSelfMute() => _ctx.media.toggleSelfMute();

  Future<void> setSelfMute({required bool isMuted, bool playSound = false}) =>
      _ctx.media.setSelfMute(isMuted: isMuted, playSound: playSound);

  Future<void> toggleSelfDeafen() => _ctx.media.toggleSelfDeafen();

  Future<void> toggleSelfVideo() => _ctx.media.toggleSelfVideo();

  Future<void> stopSelfMedia({required String screenShareNotificationText}) =>
      _ctx.media.stopSelfMedia(
        screenShareNotificationText: screenShareNotificationText,
      );

  Future<void> flipCamera() => _ctx.media.flipCamera();

  Future<void> toggleSelfStream({
    required String screenShareNotificationText,
    ScreenShareSource? source,
  }) => _ctx.screenShare.toggleSelfStream(
    screenShareNotificationText: screenShareNotificationText,
    source: source,
  );

  Future<void> changeSelfStreamSource({
    required String screenShareNotificationText,
    required ScreenShareSource source,
  }) => _ctx.screenShare.changeSelfStreamSource(
    screenShareNotificationText: screenShareNotificationText,
    source: source,
  );

  Future<VideoSnapshot?> snapshotScreenShare({required int maxLongEdge}) =>
      _ctx.screenShare.snapshotScreenShare(maxLongEdge: maxLongEdge);

  Future<void> handleChannelUpdated(String channelId) =>
      _ctx.events.handleChannelUpdated(channelId);

  void handleChannelDeleted(String channelId) =>
      _ctx.events.handleChannelDeleted(channelId);

  Future<void> applyParticipantVolume(String userId) =>
      _ctx.remoteAudio.applyParticipantVolume(userId);

  Future<void> applyAllParticipantVolumes() =>
      _ctx.remoteAudio.applyAllParticipantVolumes();

  void updateViewerStreamKeys(List<String> viewerStreamKeys) =>
      _ctx.roomEvents.updateViewerStreamKeys(viewerStreamKeys);

  Future<void> refreshLocalCameraAfterOrientationChange() =>
      _ctx.roomEvents.refreshLocalCameraAfterOrientationChange();
}
