import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/api/api_exception.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/api/retry_interceptor.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/desktop/permissions/mac_permission_gate.dart';
import 'package:fluxer_app/core/desktop/permissions/mac_permissions_controller.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/observability/observability_reporting_provider.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_performance_providers.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/system_permissions/media_permission_error.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_kind.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_result.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_service.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/mature_content/utils/channel_gate_navigator.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_sfx_playback.dart';
import 'package:fluxer_app/features/ui/system_permissions/media_permission_blocked_modal.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/domain/voice_connect_failed_target.dart';
import 'package:fluxer_app/features/voice/domain/voice_output_route.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_video_disabled_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_display_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_callkit_engine_gate_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_permissions_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_desktop_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_noise_filter_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_priority_speaker_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_screen_share_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_track_handoff_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/features/voice/services/mesh/voice_mesh_transport.dart';
import 'package:fluxer_app/features/voice/services/voice_settings_applicator.dart';
import 'package:fluxer_app/features/voice/utils/audio/audio_publish_options.dart';
import 'package:fluxer_app/features/voice/utils/audio/audio_route_recovery.dart';
import 'package:fluxer_app/features/voice/utils/audio/effective_audio_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/entrance_sound_playback.dart';
import 'package:fluxer_app/features/voice/utils/audio/participant_volume_utils.dart';
import 'package:fluxer_app/features/voice/utils/audio/processing_profile.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaker_route.dart';
import 'package:fluxer_app/features/voice/utils/audio/voice_join_permissions.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:fluxer_app/features/voice/utils/connection/channel_join_guard.dart';
import 'package:fluxer_app/features/voice/utils/connection/channel_permissions.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_voice_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/e2ee_runtime_sync.dart';
import 'package:fluxer_app/features/voice/utils/connection/join_timing.dart';
import 'package:fluxer_app/features/voice/utils/connection/media_teardown.dart';
import 'package:fluxer_app/features/voice/utils/connection/server_update_decision.dart';
import 'package:fluxer_app/features/voice/utils/connection/transport_recovery.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/e2ee_status.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/p2p_mode.dart';
import 'package:fluxer_app/features/voice/utils/lifecycle/lifecycle_log.dart';
import 'package:fluxer_app/features/voice/utils/media/camera_platform.dart';
import 'package:fluxer_app/features/voice/utils/media/track_renderer_cache.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/android_screen_share_background.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_audio_session.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_presets.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_macos/fluxer_macos.dart';
import 'package:fluxer_voice/fluxer_voice.dart' show VoiceAudioSessionEvent;
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'voice_session_provider.g.dart';

const Duration _kVoiceJoinWatchdogDuration = Duration(seconds: 15);
const int _kQueuedJoinMaxRetryMs = 30000;
const int _kQueuedJoinMinJitterMs = 250;
const int _kQueuedJoinMaxRetries = 30;
const Duration _kDeferredServerDisconnectDuration = Duration(seconds: 5);
const List<Duration> _kMicPublishRetryDelays = <Duration>[
  Duration(seconds: 2),
  Duration(seconds: 5),
];
const Duration _kScreenSharePublicationTimeout = Duration(seconds: 8);
const Timeouts _kE2eeConnectTimeouts = Timeouts(
  connection: Duration(seconds: 15),
  debounce: Duration(milliseconds: 20),
  publish: Duration(seconds: 30),
  subscribe: Duration(seconds: 15),
  peerConnection: Duration(seconds: 15),
  iceRestart: Duration(seconds: 15),
);
const Duration _kLiveKitConnectWatchdogDuration = Duration(seconds: 35);
const Duration _kRegionHotSwapTimeoutDuration = Duration(seconds: 10);
const Duration _kMeshConversionTimeoutDuration = Duration(seconds: 10);
const List<Duration> _kMicPublishFailureRetryDelays = <Duration>[
  Duration(seconds: 15),
  Duration(seconds: 30),
  Duration(seconds: 60),
];
const Duration _kPostReadyVoiceReassertDelay = Duration(seconds: 3);

String? _normalizeVoiceGuildId(String? value) {
  if (value == null || value.isEmpty) {
    return null;
  }
  return value;
}

@Riverpod(keepAlive: true)
class VoiceSession extends _$VoiceSession {
  int _connectGeneration = 0;
  String? _expectedGuildId;
  String? _expectedChannelId;
  Timer? _connectWatchdogTimer;
  int _connectWatchdogArmedGeneration = 0;
  Timer? _liveKitConnectWatchdogTimer;
  int _liveKitConnectWatchdogArmedGeneration = 0;
  DateTime? _lastConnectRequestAt;
  bool _pendingRingAfterConnect = false;
  bool _pendingRingSilently = false;
  List<String>? _outboundRingRecipients;
  bool _togglingVideo = false;
  bool _togglingScreenShare = false;
  bool _refreshingScreenShare = false;
  bool _reconcilingSelfStream = false;
  bool _selfStreamReconcileDirty = false;
  bool? _lastReportedSelfStream;
  int? _handledRoomConnectedAttempt;
  bool _startWithVideoAfterConnect = false;
  DateTime? _lastCameraOrientationRefresh;
  Listenable? _observedLocalParticipant;
  EventsListener<RoomEvent>? _roomEventsListener;
  Room? _managedLiveKitRoom;
  VoiceMeshTransport? _managedMesh;
  Timer? _meshConversionTimer;
  String? _voiceMovePreviousChannelId;
  bool _intentionalLiveKitTeardown = false;
  ChannelE2eeStatus? _lastLoggedE2eeChannelStatus;
  bool? _lastSyncedE2eeEnabled;
  Room? _lastSyncedE2eeRoom;
  Future<void>? _connectLiveKitInFlight;
  Future<void>? _regionHotSwapInFlight;
  Room? _regionHotSwapPendingRoom;
  Timer? _regionHotSwapTimeoutTimer;
  Future<void>? _leaveVoiceInFlight;
  bool _endCallRequested = false;
  String? _leaveChannelId;
  Timer? _deferredServerDisconnectTimer;
  String? _pendingServerDisconnectConnectionId;
  int? _boundRoomAttemptId;
  bool _pendingSelfMute = false;
  bool _pendingSelfDeaf = false;
  bool _ensuringMicrophone = false;
  StreamSubscription<Object?>? _mediaDeviceChangeSubscription;
  Timer? _audioRouteRecoveryTimer;
  Set<String>? _lastKnownInputDeviceIds;
  Set<String>? _lastKnownOutputDeviceIds;
  Set<VoiceOutputRoute>? _lastKnownOutputRoutes;
  Set<int>? _lastKnownOutputDeviceIdsOnPhone;
  Set<String>? _pendingRecoveryInputIds;
  Set<String>? _pendingRecoveryOutputIds;
  bool _isRecoveringAudioRoute = false;
  int? _lastChannelBitrate;
  VoiceChannelPermissions? _channelPermissions;
  String? _voiceServerRoom;
  Timer? _queuedJoinRetryTimer;
  int _queuedJoinAttemptGeneration = -1;
  int _queuedJoinRetries = 0;
  VoiceJoinTiming? _joinTiming;
  Future<void>? _liveKitTeardownTail;
  bool _preJoinPermissionsInFlight = false;
  final Set<Room> _roomsInTeardown = <Room>{};
  final Expando<Future<void>> _roomTeardowns = Expando<Future<void>>(
    'voiceRoomTeardown',
  );
  int? _transportRecoveryGeneration;
  Completer<bool>? _transportRecoveryAttempt;
  Future<void>? _localAudioReconcileInFlight;
  ({String reason, int? attempt})? _localAudioReconcileRerun;
  ({bool micShouldPublish, bool effectiveDeaf})? _lastSelfAudioKey;
  bool? _lastCanPublishAudio;
  Timer? _micPublishFailureRetryTimer;
  int _micPublishFailureRetryCount = 0;
  Timer? _postReadyReassertTimer;

  @override
  VoiceSessionState build() {
    final String? accountUserId = accountUserIdOrNull(ref, watch: true);

    ref.onDispose(_teardownOnDispose);
    _bindMediaHandoffs();

    if (accountUserId != null) {
      ref
        ..listen<ChannelPermissionCaches>(
          channelPermissionCacheProvider(accountUserId),
          (ChannelPermissionCaches? _, ChannelPermissionCaches _) {
            _runVoiceAsync(
              _onChannelPermissionsChanged,
              label: 'channel permissions changed',
            );
          },
        )
        ..listen<Map<String, VoiceState>>(
          voiceStatesMapProvider(accountUserId),
          (Map<String, VoiceState>? _, Map<String, VoiceState> next) {
            _syncMeshRoster(next);
          },
        );
    }

    ref
      ..listen<int>(gatewayFullRecoveryProvider, (int? previous, int next) {
        if (next <= 0 || previous == next) {
          return;
        }
        _schedulePostReadyVoiceReassert();
      })
      ..listen<Set<String>>(
        blockedUserIdsProvider,
        (_, _) => unawaited(applyAllParticipantVolumes()),
      )
      ..listen<bool>(
        voiceMicrophoneGateOpenProvider,
        (_, bool open) => _applyMicrophoneGate(open: open),
      )
      ..listen<VoiceSettingsState>(voiceSettingsProvider, (
        VoiceSettingsState? previous,
        VoiceSettingsState next,
      ) {
        if (previous == next) {
          return;
        }
        _runVoiceAsync(
          () => _onVoiceSettingsChanged(previous, next),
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
        _runVoiceAsync(
          () => _reconcileRemoteAudioForSelfConnection(
            reason: 'callkit_engine_restored',
          ),
          label: 'reconcile remote audio after CallKit',
        );
        unawaited(
          _reconcileLocalAudioPublish(
            reason: 'callkit_engine_restored',
            attempt: _connectGeneration,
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

  void _runVoiceAsync(Future<void> Function() body, {String? label}) {
    unawaited(() async {
      try {
        await body();
      } on Object catch (error, stackTrace) {
        final String tag = label ?? 'async voice work';
        final String message = '[Voice] $tag: $error';
        if (isTransientNetworkError(error)) {
          talker.debug(message, error, stackTrace);
        } else {
          talker.warning(message, error, stackTrace);
        }
      }
    }());
  }

  void _cancelConnectWatchdog() {
    _connectWatchdogTimer?.cancel();
    _connectWatchdogTimer = null;
    _queuedJoinRetryTimer?.cancel();
    _queuedJoinRetryTimer = null;
  }

  void _cancelLiveKitConnectWatchdog() {
    _liveKitConnectWatchdogTimer?.cancel();
    _liveKitConnectWatchdogTimer = null;
  }

  void _armLiveKitConnectWatchdog(int generation) {
    _cancelLiveKitConnectWatchdog();
    _liveKitConnectWatchdogArmedGeneration = generation;
    _liveKitConnectWatchdogTimer = Timer(_kLiveKitConnectWatchdogDuration, () {
      if (_liveKitConnectWatchdogArmedGeneration != generation) {
        return;
      }
      if (_connectGeneration != generation) {
        return;
      }
      if (!state.isConnecting || state.isConnected) {
        return;
      }
      talker.warning(
        '[Voice] LiveKit connect timed out after '
        '${_kLiveKitConnectWatchdogDuration.inSeconds}s '
        '(generation=$generation, channelId=${state.channelId}).',
      );
      unawaited(
        _handleLiveKitConnectFailure(
          generation: generation,
          errorMessage: kVoiceSessionErrorTransportFailed,
          reason: 'livekit_watchdog',
        ),
      );
    });
  }

  bool _isTransportConnected() {
    if (state.mesh != null) {
      return true;
    }
    final Room? room = state.liveKitRoom;
    return room != null && room.connectionState == ConnectionState.connected;
  }

  bool _isTransportLive() {
    if (_isTransportConnected()) {
      return true;
    }
    final Room? room = state.liveKitRoom;
    return room != null && room.connectionState == ConnectionState.reconnecting;
  }

  bool _isRecoveringTransportFor(String channelId) {
    final int? recovery = _transportRecoveryGeneration;
    return recovery != null &&
        recovery == _connectGeneration &&
        state.channelId == channelId;
  }

  bool _isIntentionalTeardown(Room room) {
    return _intentionalLiveKitTeardown || _roomsInTeardown.contains(room);
  }

  bool _hasTransport() => state.liveKitRoom != null || state.mesh != null;

  bool _shouldDeferWebRtcMediaWork(String operation) {
    if (!readVoiceWebRtcEngineSuppressed(ref)) {
      return false;
    }
    talker.debug(
      '[Voice] Deferred $operation: CallKit WebRTC engine suppressed.',
    );
    return true;
  }

  bool _hasLiveConnectionToChannel(
    String channelId, {
    bool includeReconnecting = false,
  }) {
    return voiceSessionHasLiveConnection(
      state: state,
      channelId: channelId,
      hasLiveKitRoom: _hasTransport(),
      isRoomConnected: includeReconnecting
          ? _isTransportLive()
          : _isTransportConnected(),
    );
  }

  bool _shouldSkipDuplicateJoin(String channelId) {
    return shouldSkipVoiceChannelJoin(
      state: state,
      channelId: channelId,
      hasLiveKitRoom: _hasTransport(),
      isRoomConnected: _isTransportLive(),
      expectedChannelId: _expectedChannelId,
      liveKitConnectInFlight: _connectLiveKitInFlight != null,
    );
  }

  Future<void> _clearStaleVoiceSessionIfNeeded(String channelId) async {
    if (_isRecoveringTransportFor(channelId)) {
      return;
    }
    if (!shouldClearStaleVoiceSession(
      state: state,
      channelId: channelId,
      hasLiveKitRoom: _hasTransport(),
      isRoomConnected: _isTransportLive(),
      expectedChannelId: _expectedChannelId,
      liveKitConnectInFlight: _connectLiveKitInFlight != null,
    )) {
      return;
    }
    talker.warning(
      '[Voice] Clearing stale voice session before reconnect '
      '(channelId=$channelId, isConnected=${state.isConnected}, '
      'isConnecting=${state.isConnecting}, '
      'room=${state.liveKitRoom?.connectionState.name ?? 'null'}).',
    );
    await leaveVoice(endCall: false);
  }

  Future<void> _handleLiveKitConnectFailure({
    required int generation,
    required String errorMessage,
    required String reason,
    String? failedChannelId,
  }) async {
    if (generation != _connectGeneration) {
      return;
    }
    if (_transportRecoveryGeneration == generation) {
      await _resetRecoveryConnectAttempt(reason: reason);
      return;
    }
    _cancelLiveKitConnectWatchdog();
    _cancelConnectWatchdog();
    _connectGeneration++;
    _expectedGuildId = null;
    _expectedChannelId = null;
    _pendingRingAfterConnect = false;
    _pendingRingSilently = false;
    _outboundRingRecipients = null;
    _resetPendingSelfAudioFlags();
    final String? channelId = failedChannelId ?? state.channelId;
    final String? guildId = state.guildId;
    final String? connectionId = state.activeConnectionId;
    if (channelId != null) {
      _clearOutgoingCallInitiator(channelId);
    }
    _detachMediaDeviceChangeListener();
    _detachRoomEventsListener();
    _detachLocalParticipantListener();
    final Room? roomToDisconnect = _managedLiveKitRoom ?? state.liveKitRoom;
    _managedLiveKitRoom = null;
    if (roomToDisconnect != null) {
      _sendVoiceDisconnectState(guildId: guildId, connectionId: connectionId);
      await _prepareVoiceMediaTeardownBeforeRoomDisconnect();
      await _disconnectAndDisposeRoom(roomToDisconnect, reason: reason);
      await _releaseAndroidRouteIfCurrent(generation + 1);
    }
    state = state.copyWith(
      isConnecting: false,
      isConnected: false,
      isReconnecting: false,
      errorMessage: errorMessage,
      clearRoom: true,
      clearActiveConnectionId: true,
      clearE2eeKey: true,
      connectFailed: true,
      connectFailedTarget: channelId == null
          ? null
          : VoiceConnectFailedTarget(channelId: channelId, guildId: guildId),
      guildId: guildId,
      channelId: channelId,
    );
  }

  void _armConnectWatchdog(int generation) {
    _cancelConnectWatchdog();
    _connectWatchdogArmedGeneration = generation;
    _connectWatchdogTimer = Timer(_kVoiceJoinWatchdogDuration, () {
      if (_connectWatchdogArmedGeneration != generation) {
        return;
      }
      if (_connectGeneration != generation) {
        return;
      }
      if (!state.isConnecting || state.isConnected) {
        return;
      }
      final String? channelId = _expectedChannelId;
      final String? guildId = _expectedGuildId;
      final String? connectionId = state.activeConnectionId;
      talker.warning(
        '[Voice] Join timed out after '
        '${_kVoiceJoinWatchdogDuration.inSeconds}s '
        '(generation=$generation, channelId=$channelId, '
        'guildId=$guildId).',
      );
      _connectGeneration++;
      _expectedGuildId = null;
      _expectedChannelId = null;
      _pendingRingAfterConnect = false;
      _pendingRingSilently = false;
      _outboundRingRecipients = null;
      _resetPendingSelfAudioFlags();
      _clearOutgoingCallInitiator(channelId);
      if (connectionId != null && guildId != null) {
        _sendVoiceDisconnectState(guildId: guildId, connectionId: connectionId);
      } else if (channelId != null) {
        _sendVoiceLeaveChannelState(guildId: guildId);
      }
      _detachLocalParticipantListener();
      unawaited(_disconnectRoomOnly());
      state = state.copyWith(
        isConnecting: false,
        isConnected: false,
        errorMessage: 'Voice connection timed out.',
        clearRoom: true,
        clearChannel: true,
        clearActiveConnectionId: true,
      );
    });
  }

  void _resetPendingSelfAudioFlags() {
    final local = ref.read(localVoiceStateProvider);
    _pendingSelfMute = local.selfMute;
    _pendingSelfDeaf = local.selfDeaf;
  }

  void _syncPendingSelfAudioFlags({
    required bool selfMute,
    required bool selfDeaf,
  }) {
    _pendingSelfMute = selfMute;
    _pendingSelfDeaf = selfDeaf;
  }

  EffectiveAudioState _effectiveAudioStateForSelfConnection() {
    return effectiveAudioStateFromVoiceState(
      voiceState: _selfConnectionVoiceState(),
      fallbackSelfMute: _pendingSelfMute,
      fallbackSelfDeaf: _pendingSelfDeaf,
    );
  }

  Future<void> _reconcileRemoteAudioForSelfConnection({
    required String reason,
  }) async {
    final EffectiveAudioState audio = _effectiveAudioStateForSelfConnection();
    await _reconcileRemoteAudioSubscriptions(
      deaf: audio.effectiveDeaf,
      reason: reason,
    );
  }

  void reportJoinError(String errorMessage) {
    final String? channelId = state.channelId ?? _expectedChannelId;
    final String? guildId = state.guildId ?? _expectedGuildId;
    state = state.copyWith(
      errorMessage: errorMessage,
      isConnecting: false,
      isConnected: false,
      connectFailed: channelId != null,
      connectFailedTarget: channelId == null
          ? null
          : VoiceConnectFailedTarget(channelId: channelId, guildId: guildId),
    );
  }

  Future<void> retryFailedVoiceConnection() async {
    final VoiceConnectFailedTarget? target = state.connectFailedTarget;
    if (target == null) {
      return;
    }
    state = state.copyWith(
      clearError: true,
      clearConnectFailed: true,
      clearConnectFailedTarget: true,
    );
    await connectToVoiceChannel(
      guildId: target.guildId,
      channelId: target.channelId,
      forceJoin: true,
      skipChannelGate: true,
    );
  }

  void dismissFailedVoiceConnection() {
    if (!state.connectFailed) {
      return;
    }
    state = state.copyWith(
      clearError: true,
      clearChannel: true,
      clearConnectFailed: true,
      clearConnectFailedTarget: true,
    );
  }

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
    _startWithVideoAfterConnect = false;
    talker.info(
      '[Voice] Join requested (guildId=$guildId, channelId=$channelId, '
      'startOutgoingCall=$startOutgoingCall, forceJoin=$forceJoin, '
      'p2p=$p2p).',
    );
    final Future<void>? leaving = _leaveVoiceInFlight;
    if (leaving != null) {
      await leaving;
      if (!ref.mounted) {
        return false;
      }
    }
    if (forceJoin) {
      await _clearStaleVoiceSessionIfNeeded(channelId);
      if (_hasLiveConnectionToChannel(channelId, includeReconnecting: true) ||
          _isRecoveringTransportFor(channelId)) {
        talker.info(
          '[Voice] Force join skipped: already live on channelId=$channelId.',
        );
        return true;
      }
      if (voiceSessionIsJoinInFlight(
        state: state,
        channelId: channelId,
        expectedChannelId: _expectedChannelId,
        liveKitConnectInFlight: _connectLiveKitInFlight != null,
      )) {
        talker.warning(
          '[Voice] Force join: clearing in-flight session for '
          'channelId=$channelId.',
        );
        await leaveVoice(endCall: false);
      }
    } else if (_shouldSkipDuplicateJoin(channelId)) {
      if (_hasLiveConnectionToChannel(channelId, includeReconnecting: true)) {
        talker.info(
          '[Voice] Join skipped: already connected to channelId=$channelId.',
        );
      } else {
        talker.info(
          '[Voice] Join skipped: join already in progress for '
          'channelId=$channelId.',
        );
      }
      return false;
    }
    if (!forceJoin) {
      await _clearStaleVoiceSessionIfNeeded(channelId);
    }
    final bool isGuildVoiceJoin = guildId != null && guildId.isNotEmpty;
    final VoiceJoinEligibility eligibility = readCachedVoiceJoinEligibility(
      ref,
      guildId: guildId,
      channelId: channelId,
    );
    if (!eligibility.canJoin) {
      talker.warning(
        '[Voice] Join aborted: not eligible to join '
        '(channelId=$channelId, guildId=$guildId).',
      );
      state = state.copyWith(
        errorMessage: switch (eligibility.blockReason) {
          VoiceJoinBlockReason.timedOut => kVoiceSessionErrorTimedOut,
          VoiceJoinBlockReason.unclaimed =>
            isGuildVoiceJoin
                ? kVoiceSessionErrorUnclaimed
                : kVoiceSessionErrorUnclaimedDirectCall,
          VoiceJoinBlockReason.userLimit => kVoiceSessionErrorUserLimit,
          VoiceJoinBlockReason.noPermission =>
            kVoiceSessionErrorNoConnectPermission,
          null =>
            isGuildVoiceJoin
                ? kVoiceSessionErrorNoConnectPermission
                : kVoiceSessionErrorDirectCallNotEligible,
        },
      );
      return false;
    }
    if (!skipChannelGate &&
        await isChannelGateBlocking(
          container: ref.container,
          channelId: channelId,
        )) {
      talker.info(
        '[Voice] Join aborted: content warning gate required '
        '(channelId=$channelId).',
      );
      return false;
    }
    final DateTime now = DateTime.now();
    if (!forceJoin &&
        _lastConnectRequestAt != null &&
        now.difference(_lastConnectRequestAt!) < const Duration(seconds: 1)) {
      talker.warning(
        '[Voice] Connect request throttled (< 1s since last attempt).',
      );
      return false;
    }
    final GatewayConnection gateway = ref.read(gatewayConnectionProvider);
    if (gateway.state != GatewayState.connected) {
      talker.warning(
        '[Voice] Cannot join voice: gateway state is '
        '${gateway.state.name} (${GatewayState.connected.name} '
        'required). Voice join opcode was not sent — no '
        '`VOICE_SERVER_UPDATE` will follow.',
      );
      state = state.copyWith(
        errorMessage:
            'Chat is reconnecting. Please wait until you are online, then try '
            'again.',
      );
      return false;
    }
    if (_preJoinPermissionsInFlight) {
      talker.info(
        '[Voice] Join skipped: pre-join permissions in progress '
        '(channelId=$channelId).',
      );
      return false;
    }
    _preJoinPermissionsInFlight = true;
    bool joinMicrophoneGranted = false;
    bool joinCameraGranted = false;
    try {
      joinMicrophoneGranted = await requestVoiceJoinMediaPermissionGranted(
        SystemPermissionKind.microphone,
      );
      if (joinMicrophoneGranted) {
        await requestVoiceBluetoothPermissionOnce();
      }
      if (initialSelfVideo) {
        joinCameraGranted = await requestVoiceJoinMediaPermissionGranted(
          SystemPermissionKind.camera,
        );
      }
    } finally {
      _preJoinPermissionsInFlight = false;
    }
    if (!ref.mounted) {
      return false;
    }
    _lastConnectRequestAt = now;
    _startWithVideoAfterConnect = joinCameraGranted;
    final local = ref.read(localVoiceStateProvider);
    bool resolvedSelfMute = initialSelfDeaf || initialSelfMute;
    bool resolvedSelfDeaf = initialSelfDeaf;
    if (!initialSelfMute && !initialSelfDeaf) {
      resolvedSelfMute = local.selfDeaf || local.selfMute;
      resolvedSelfDeaf = local.selfDeaf;
    }
    if (guildId != null) {
      final int? permissionBits = ref
          .read(channelPermissionCacheProvider(readAccountUserId(ref)).notifier)
          .getChannelBits(channelId);
      if (permissionBits != null &&
          !hasPermission(permissionBits, Permission.speak)) {
        resolvedSelfMute = true;
      }
    }
    if (!joinMicrophoneGranted) {
      if (!resolvedSelfMute) {
        unawaited(
          handleMediaPermissionBlocked(MediaPermissionBlockedKind.microphone),
        );
      }
      resolvedSelfMute = true;
    }
    if (initialSelfVideo && !joinCameraGranted) {
      unawaited(
        handleMediaPermissionBlocked(MediaPermissionBlockedKind.camera),
      );
    }
    _pendingSelfMute = resolvedSelfMute;
    _pendingSelfDeaf = resolvedSelfDeaf;
    _connectGeneration++;
    logVoiceLifecycle(
      'connect_requested',
      connectGeneration: _connectGeneration,
      channelId: channelId,
      reason: forceJoin ? 'force_join' : 'join',
    );
    _voiceMovePreviousChannelId =
        state.isConnected &&
            state.channelId != null &&
            state.channelId != channelId
        ? state.channelId
        : null;
    _expectedGuildId = _normalizeVoiceGuildId(guildId);
    _expectedChannelId = channelId;
    _pendingRingAfterConnect = startOutgoingCall;
    _pendingRingSilently = startOutgoingCall && ringSilently;
    if (startOutgoingCall && !ringSilently) {
      _outboundRingRecipients =
          outboundRingRecipients == null || outboundRingRecipients.isEmpty
          ? null
          : List<String>.from(outboundRingRecipients);
    } else {
      _outboundRingRecipients = null;
    }
    if (startOutgoingCall) {
      ref
          .read(
            outgoingVoiceCallInitiatorProvider(readAccountUserId(ref)).notifier,
          )
          .markInitiated(
            channelId: channelId,
            outboundRingRecipients: outboundRingRecipients ?? const [],
          );
    }
    state = state.copyWith(
      isConnecting: true,
      isConnected: false,
      clearError: true,
      guildId: _expectedGuildId,
      channelId: channelId,
    );
    _joinTiming = VoiceJoinTiming(channelId: channelId);
    _joinTiming?.mark('opcode');
    final bool selfMute = resolvedSelfMute;
    final bool selfDeaf = resolvedSelfDeaf;
    final bool joinSent = gateway.updateVoiceState(
      GatewayVoiceStateUpdate(
        guildId: _expectedGuildId,
        channelId: channelId,
        selfMute: selfMute,
        selfDeaf: selfDeaf,
        selfVideo: false,
        selfStream: false,
        isMobile: isFluxerNativeMobileOs,
        p2p: p2p ? true : null,
      ),
    );
    talker.info(
      '[Voice] Voice join opcode sent (channelId=$channelId, '
      'guildId=$_expectedGuildId, generation=$_connectGeneration).',
    );
    if (!joinSent) {
      talker.warning(
        '[Voice] Voice join opcode dropped (gateway disconnected between '
        'check and send, state=${gateway.state}).',
      );
      _connectGeneration--;
      _expectedGuildId = null;
      _expectedChannelId = null;
      _pendingRingAfterConnect = false;
      _pendingRingSilently = false;
      _outboundRingRecipients = null;
      _startWithVideoAfterConnect = false;
      _voiceMovePreviousChannelId = null;
      _clearOutgoingCallInitiator(channelId);
      state = state.copyWith(
        isConnecting: false,
        isConnected: false,
        errorMessage:
            'Lost connection before joining voice. Please try again in a '
            'moment.',
        clearChannel: true,
        clearActiveConnectionId: true,
        clearRoom: true,
      );
      return false;
    }
    _armConnectWatchdog(_connectGeneration);
    prefetchVoiceParticipantsForChannel(
      ref,
      guildId: _expectedGuildId,
      channelId: channelId,
    );
    return true;
  }

  String? _acceptedVoiceServerChannelId({
    required String? guildId,
    required String? channelId,
  }) {
    final String? expectedChannelId = _expectedChannelId;
    if (expectedChannelId == null) {
      talker.warning(
        '[Voice] Ignoring VOICE_SERVER_UPDATE: no expected channel '
        '(event guildId=$guildId channelId=$channelId).',
      );
      return null;
    }
    final String resolvedChannelId = channelId ?? expectedChannelId;
    if (resolvedChannelId != expectedChannelId) {
      talker.warning(
        '[Voice] Ignoring VOICE_SERVER_UPDATE: channelId mismatch '
        '(expected=$expectedChannelId, '
        'resolved=$resolvedChannelId, '
        'event.channelId=$channelId).',
      );
      return null;
    }
    final String? expectedGuildNorm = _normalizeVoiceGuildId(_expectedGuildId);
    final String? incomingGuildNorm = _normalizeVoiceGuildId(guildId);
    final bool guildMatches =
        expectedGuildNorm == incomingGuildNorm ||
        expectedGuildNorm == null ||
        incomingGuildNorm == null;
    if (!guildMatches) {
      talker.warning(
        '[Voice] Ignoring VOICE_SERVER_UPDATE: guildId mismatch '
        '(expected=$_expectedGuildId, event=$guildId, '
        'channel expected=$expectedChannelId, '
        'event channel=$channelId).',
      );
      return null;
    }
    if (expectedGuildNorm == null && incomingGuildNorm != null) {
      talker.info(
        '[Voice] Accepting VOICE_SERVER_UPDATE guild from server for '
        'null-guild join (channelId=$resolvedChannelId, '
        'guildId=$incomingGuildNorm).',
      );
    } else if (expectedGuildNorm != null && incomingGuildNorm == null) {
      talker.debug(
        '[Voice] Accepting VOICE_SERVER_UPDATE with omitted guild_id; '
        'using expected guildId=$expectedGuildNorm '
        '(channelId=$resolvedChannelId).',
      );
    }
    return resolvedChannelId;
  }

  void _adoptServerVoiceMove(String channelId) {
    talker.info(
      '[Voice] VOICE_SERVER_UPDATE: server moved this connection '
      '(from=${state.channelId}, to=$channelId).',
    );
    _connectGeneration++;
    _voiceMovePreviousChannelId = state.channelId;
    _expectedChannelId = channelId;
    state = voiceSessionStateAfterServerMove(
      state: state,
      channelId: channelId,
    );
    prefetchVoiceParticipantsForChannel(
      ref,
      guildId: _expectedGuildId,
      channelId: channelId,
    );
  }

  void handleVoiceServerUpdate(VoiceServerUpdateEvent event) {
    final String? moveChannelId = event.channelId;
    if (moveChannelId != null &&
        event.token.isNotEmpty &&
        event.endpoint.isNotEmpty &&
        isServerInitiatedVoiceMove(
          state: state,
          expectedGuildId: _normalizeVoiceGuildId(_expectedGuildId),
          expectedChannelId: _expectedChannelId,
          incomingGuildId: _normalizeVoiceGuildId(event.guildId),
          incomingChannelId: moveChannelId,
        )) {
      _adoptServerVoiceMove(moveChannelId);
    }
    final String? resolvedChannelId = _acceptedVoiceServerChannelId(
      guildId: event.guildId,
      channelId: event.channelId,
    );
    if (resolvedChannelId == null) {
      return;
    }
    if (event.token.isEmpty || event.endpoint.isEmpty) {
      talker.warning(
        '[Voice] VOICE_SERVER_UPDATE missing token or endpoint '
        '(guildId=${event.guildId}, channelId=$resolvedChannelId).',
      );
      if ((state.isConnected && _isTransportLive()) ||
          _connectLiveKitInFlight != null ||
          _regionHotSwapInFlight != null) {
        return;
      }
      if (_isRecoveringTransportFor(resolvedChannelId)) {
        _completeTransportRecoveryAttempt(success: false);
        return;
      }
      _runVoiceAsync(
        () => _handleLiveKitConnectFailure(
          generation: _connectGeneration,
          errorMessage: 'Voice server did not return connection details.',
          reason: 'missing_server_details',
          failedChannelId: resolvedChannelId,
        ),
        label: 'voice server update missing details',
      );
      return;
    }
    final VoiceMeshTransport? mesh = state.mesh;
    if (mesh != null &&
        mesh.connectionId == event.connectionId &&
        mesh.channelId == resolvedChannelId) {
      talker.info(
        '[Voice] VOICE_SERVER_UPDATE: P2P call switched to a standard call '
        '(channelId=$resolvedChannelId).',
      );
      _startWithVideoAfterConnect =
          _selfConnectionVoiceState()?.selfVideo ?? false;
      _connectGeneration++;
      _detachLocalParticipantListener();
      if (mesh.hasScreenShare) {
        unawaited(disableAndroidScreenShareBackground());
      }
      unawaited(_closeMesh(mesh));
      unawaited(_reconcileSelfStreamState(reason: 'p2p_conversion'));
    }
    final Room? existingRoom = state.liveKitRoom;
    if (isVoiceServerRegionChange(
      state: state,
      resolvedChannelId: resolvedChannelId,
      hasLiveKitRoom: _hasTransport(),
      isRoomConnected: _isTransportConnected(),
      incomingEndpoint: event.endpoint,
      incomingToken: event.token,
      incomingChannelId: event.channelId,
      e2eeKey: event.e2eeKey,
      currentRoom: _voiceServerRoom,
      incomingRoom: event.room,
    )) {
      if (existingRoom == null) {
        talker.warning(
          '[Voice] Region change requested but no LiveKit room is active.',
        );
        return;
      }
      talker.info(
        '[Voice] VOICE_SERVER_UPDATE: region change '
        '(channelId=$resolvedChannelId, '
        'previous=${state.voiceServerEndpoint}, new=${event.endpoint}).',
      );
      _cancelDeferredServerDisconnect();
      final int attempt = _connectGeneration;
      unawaited(
        _regionHotSwapLiveKit(
          event: event,
          resolvedChannelId: resolvedChannelId,
          existingRoom: existingRoom,
          attempt: attempt,
        ),
      );
      return;
    }
    if (shouldDeferVoiceServerUpdateWhileReconnecting(
      sessionChannelId: state.channelId,
      resolvedChannelId: resolvedChannelId,
      roomReconnecting:
          state.liveKitRoom?.connectionState == ConnectionState.reconnecting,
      activeConnectionId: state.activeConnectionId,
      activeEndpoint: state.voiceServerEndpoint,
      incomingConnectionId: event.connectionId,
      incomingEndpoint: event.endpoint,
    )) {
      talker.info(
        '[Voice] Ignoring VOICE_SERVER_UPDATE: LiveKit is reconnecting to the '
        'same server (channelId=$resolvedChannelId).',
      );
      return;
    }
    if (shouldIgnoreVoiceServerUpdateForStableSession(
      state: state,
      resolvedChannelId: resolvedChannelId,
      hasLiveKitRoom: _hasTransport(),
      isRoomConnected: _isTransportConnected(),
      incomingEndpoint: event.endpoint,
      incomingToken: event.token,
      incomingChannelId: event.channelId,
      e2eeKey: event.e2eeKey,
      currentRoom: _voiceServerRoom,
      incomingRoom: event.room,
    )) {
      talker.info(
        '[Voice] Ignoring VOICE_SERVER_UPDATE: already connected to '
        'channelId=$resolvedChannelId.',
      );
      return;
    }
    if (isDuplicateVoiceServerUpdateInFlight(
      state: state,
      connectionId: event.connectionId,
      endpoint: event.endpoint,
    )) {
      talker.debug('[Voice] Ignoring duplicate VOICE_SERVER_UPDATE in-flight.');
      return;
    }
    _cancelDeferredServerDisconnect();
    final bool hasE2eeKey = event.e2eeKey != null && event.e2eeKey!.isNotEmpty;
    talker.info(
      '[Voice] VOICE_SERVER_UPDATE accepted; starting LiveKit '
      '(channelId=$resolvedChannelId, connectionId=${event.connectionId}, '
      'e2eeKey=$hasE2eeKey).',
    );
    _joinTiming?.mark('voice_server_update');
    _cancelConnectWatchdog();
    _cancelLiveKitConnectWatchdog();
    final int attempt = _connectGeneration;
    unawaited(
      _connectLiveKit(
        event: event,
        resolvedChannelId: resolvedChannelId,
        attempt: attempt,
      ),
    );
  }

  void handleVoiceServerP2pUpdate(VoiceServerP2pUpdateEvent event) {
    final String? resolvedChannelId = _acceptedVoiceServerChannelId(
      guildId: event.guildId,
      channelId: event.channelId,
    );
    if (resolvedChannelId == null) {
      return;
    }
    final VoiceMeshTransport? current = state.mesh;
    if (current != null &&
        current.connectionId == event.connectionId &&
        current.channelId == resolvedChannelId) {
      talker.debug('[Voice] Ignoring duplicate P2P VOICE_SERVER_UPDATE.');
      return;
    }
    talker.info(
      '[Voice] P2P VOICE_SERVER_UPDATE accepted '
      '(channelId=$resolvedChannelId, connectionId=${event.connectionId}).',
    );
    _cancelDeferredServerDisconnect();
    _joinTiming?.mark('voice_server_update');
    _cancelConnectWatchdog();
    _cancelLiveKitConnectWatchdog();
    unawaited(
      _connectMesh(
        event: event,
        resolvedChannelId: resolvedChannelId,
        attempt: _connectGeneration,
      ),
    );
  }

  Future<void> _connectMesh({
    required VoiceServerP2pUpdateEvent event,
    required String resolvedChannelId,
    required int attempt,
  }) async {
    while (_connectLiveKitInFlight != null) {
      await _connectLiveKitInFlight;
      if (attempt != _connectGeneration) {
        return;
      }
    }
    while (_regionHotSwapInFlight != null) {
      await _regionHotSwapInFlight;
      if (attempt != _connectGeneration) {
        return;
      }
    }
    final String? moveFromChannelId = _voiceMovePreviousChannelId;
    _voiceMovePreviousChannelId = null;
    await _disconnectRoomOnly(releaseAudioSession: false, replacing: true);
    if (attempt != _connectGeneration) {
      return;
    }
    if (moveFromChannelId != null &&
        moveFromChannelId.isNotEmpty &&
        moveFromChannelId != resolvedChannelId) {
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: FluxerSfxClip.userMove,
        ),
      );
    }
    final String? resolvedGuildId =
        _normalizeVoiceGuildId(event.guildId) ?? _expectedGuildId;
    final VoiceMeshTransport mesh = VoiceMeshTransport(
      connectionId: event.connectionId,
      userId: ref.read(currentUserIdProvider),
      guildId: resolvedGuildId,
      channelId: resolvedChannelId,
      iceServers: event.iceServers,
      sendSignal:
          ({
            required String? guildId,
            required String channelId,
            required String to,
            required Map<String, Object?> data,
          }) => ref
              .read(gatewayConnectionProvider)
              .sendVoiceSignal(
                guildId: guildId,
                channelId: channelId,
                to: to,
                data: data,
              ),
      sendConnectionReports:
          (List<VoiceP2pConnectionReportsRequestReports> reports) {
            unawaited(_sendVoiceP2pConnectionReports(reports));
          },
      onRemoteAudioTrack: (String userId) {
        unawaited(applyParticipantVolume(userId));
      },
    );
    _managedMesh = mesh;
    _boundRoomAttemptId = attempt;
    _intentionalLiveKitTeardown = false;
    state = state.copyWith(
      isConnecting: true,
      isReconnecting: false,
      activeConnectionId: event.connectionId,
      mesh: mesh,
      channelId: resolvedChannelId,
      guildId: resolvedGuildId,
    );
    await _acquireVoiceAudioSession();
    if (attempt != _connectGeneration || !identical(state.mesh, mesh)) {
      return;
    }
    mesh.syncRoster(
      ref.read(voiceStatesMapProvider(readAccountUserId(ref))).values,
    );
    logVoiceLifecycle(
      'mesh_connected',
      connectGeneration: attempt,
      channelId: resolvedChannelId,
      connectionId: event.connectionId,
    );
    _onTransportConnected(
      attempt: attempt,
      resolvedChannelId: resolvedChannelId,
      resolvedGuildId: resolvedGuildId,
      connectionId: event.connectionId,
      localParticipant: mesh.local,
    );
    if (_startWithVideoAfterConnect) {
      _startWithVideoAfterConnect = false;
      unawaited(_enableCameraAfterConnect(attempt: attempt));
    }
  }

  Future<void> _closeMesh(VoiceMeshTransport mesh) async {
    _meshConversionTimer?.cancel();
    _meshConversionTimer = null;
    if (identical(_managedMesh, mesh)) {
      _managedMesh = null;
    }
    if (identical(state.mesh, mesh)) {
      state = state.copyWith(clearRoom: true);
      await waitForVoiceMediaWidgetsToRelease();
      await drainVoiceMediaHandoffs(ref);
    }
    await mesh.close();
  }

  void _syncMeshRoster(Map<String, VoiceState> voiceStates) {
    final VoiceMeshTransport? mesh = state.mesh;
    if (mesh == null || !state.isConnected) {
      return;
    }
    final ({int added, int removed}) change = mesh.syncRoster(
      voiceStates.values,
    );
    final VoiceState? own = voiceStates[mesh.connectionId];
    if (own == null || own.channelId != mesh.channelId) {
      return;
    }
    if (own.p2p) {
      _meshConversionTimer?.cancel();
      _meshConversionTimer = null;
      if (change.added > 0 || change.removed > 0) {
        unawaited(
          playFluxerSoundEffect(
            prefs: ref.read(soundPreferencesProvider),
            sfx: ref.read(fluxerSfxProvider),
            clip: change.added > 0
                ? FluxerSfxClip.userJoin
                : FluxerSfxClip.userLeave,
          ),
        );
      }
      return;
    }
    _meshConversionTimer ??= Timer(_kMeshConversionTimeoutDuration, () {
      _meshConversionTimer = null;
      if (!identical(state.mesh, mesh)) {
        return;
      }
      talker.warning(
        '[Voice] Standard call did not start '
        '${_kMeshConversionTimeoutDuration.inSeconds}s after leaving P2P.',
      );
      unawaited(_leaveAfterFailedConversion());
    });
  }

  Future<void> _leaveAfterFailedConversion() async {
    await leaveVoice(endCall: false);
    state = state.copyWith(errorMessage: kVoiceSessionErrorTransportFailed);
  }

  void handleVoiceSignal(VoiceSignalEvent event) {
    state.mesh?.handleSignal(event);
  }

  Future<void> _sendVoiceP2pConnectionReports(
    List<VoiceP2pConnectionReportsRequestReports> reports,
  ) async {
    if (!ref.mounted) {
      return;
    }
    if (isFluxerNativeMobileOs && !ref.read(observabilityReportingProvider)) {
      return;
    }
    try {
      await ref
          .read(fluxerClientProvider)
          .voice
          .createVoiceP2pConnectionReports(
            body: VoiceP2pConnectionReportsRequest(reports: reports),
          );
    } on Object catch (error) {
      talker.debug('[Voice][Mesh] Connection reports dropped: $error');
    }
  }

  void handleGatewayResumed() {
    state.mesh?.handleGatewayResumed();
  }

  void _schedulePostReadyVoiceReassert() {
    _postReadyReassertTimer?.cancel();
    _postReadyReassertTimer = null;
    state.mesh?.handleGatewayResumed();
    if (!state.isConnected) {
      return;
    }
    final int generation = _connectGeneration;
    _postReadyReassertTimer = Timer(_kPostReadyVoiceReassertDelay, () {
      _postReadyReassertTimer = null;
      if (!ref.mounted ||
          generation != _connectGeneration ||
          !state.isConnected) {
        return;
      }
      _reassertSelfVoiceStateIfMissing();
    });
  }

  void _reassertSelfVoiceStateIfMissing() {
    final VoiceSessionState s = state;
    final String? connectionId = s.activeConnectionId;
    final String? channelId = s.channelId;
    if (connectionId == null || channelId == null || channelId.isEmpty) {
      return;
    }
    if (voiceStatesContainConnection(
      voiceStates: ref.read(voiceStatesMapProvider(readAccountUserId(ref))),
      connectionId: connectionId,
    )) {
      return;
    }
    talker.info(
      '[Voice] Own voice state missing after gateway READY; re-asserting '
      '(channelId=$channelId, connectionId=$connectionId).',
    );
    final bool selfVideo =
        s.liveKitRoom?.localParticipant?.isCameraEnabled() ??
        s.mesh?.local.hasCamera ??
        false;
    ref
        .read(gatewayConnectionProvider)
        .updateVoiceState(
          GatewayVoiceStateUpdate(
            guildId: s.guildId,
            channelId: channelId,
            selfMute: _pendingSelfMute,
            selfDeaf: _pendingSelfDeaf,
            selfVideo: selfVideo,
            selfStream: _lastReportedSelfStream ?? false,
            connectionId: connectionId,
            isMobile: isFluxerNativeMobileOs,
            p2p: s.mesh != null ? true : null,
          ),
        );
  }

  void switchToStandardCall() {
    final VoiceSessionState s = state;
    if (s.mesh == null || !s.isConnected || s.channelId == null) {
      return;
    }
    final VoiceState? current = _selfConnectionVoiceState();
    talker.info('[Voice] Switching P2P call to a standard call.');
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
            connectionId: s.activeConnectionId,
            isMobile: isFluxerNativeMobileOs,
            p2p: false,
          ),
        );
  }

  bool _guildHasVoiceE2ee(String? guildId) {
    if (guildId == null) {
      return true;
    }
    return ref
        .read(guildListViewModelProvider)
        .guilds
        .any((g) => g.id == guildId && g.hasVoiceE2ee);
  }

  void _logVoiceE2eeSnapshot(
    String reason, {
    Room? room,
    String? channelId,
    String? guildId,
  }) {
    final Room? activeRoom = room ?? state.liveKitRoom;
    final String? resolvedChannelId = channelId ?? state.channelId;
    final String? resolvedGuildId = guildId ?? state.guildId;
    final bool hasServerKey =
        state.e2eeKey != null && state.e2eeKey!.isNotEmpty;
    final bool liveKitManagerReady = activeRoom?.e2eeManager != null;
    ChannelE2eeStatus? channelStatus;
    if (resolvedChannelId != null) {
      channelStatus = computeChannelE2eeStatus(
        voiceStates: ref.read(voiceStatesMapProvider(readAccountUserId(ref))),
        guildId: resolvedGuildId,
        channelId: resolvedChannelId,
        guildHasVoiceE2ee: _guildHasVoiceE2ee(resolvedGuildId),
      );
    }
    talker.info(
      '[Voice][E2EE] $reason | '
      'serverKey=$hasServerKey '
      'liveKitManager=$liveKitManagerReady '
      'channelStatus=${channelStatus?.name ?? 'n/a'} '
      'connected=${state.isConnected} '
      'channelId=$resolvedChannelId',
    );
  }

  void syncE2eeFromVoiceStates() {
    if (!state.isConnected || state.channelId == null) {
      return;
    }
    final Room? room = state.liveKitRoom;
    if (room == null) {
      return;
    }
    final String channelId = state.channelId!;
    final String? guildId = state.guildId;
    final ChannelE2eeStatus status = computeChannelE2eeStatus(
      voiceStates: ref.read(voiceStatesMapProvider(readAccountUserId(ref))),
      guildId: guildId,
      channelId: channelId,
      guildHasVoiceE2ee: _guildHasVoiceE2ee(guildId),
    );
    if (_lastLoggedE2eeChannelStatus != status) {
      _lastLoggedE2eeChannelStatus = status;
      switch (status) {
        case ChannelE2eeStatus.encrypted:
          talker.info(
            '[Voice][E2EE] Channel is fully E2EE-capable; '
            'ensuring LiveKit encryption stays on.',
          );
        case ChannelE2eeStatus.broken:
          talker.warning(
            '[Voice][E2EE] Mixed E2EE capability in channel; '
            'falling back to plaintext for interop.',
          );
        case ChannelE2eeStatus.none:
          talker.debug('[Voice][E2EE] Channel has no active E2EE mix.');
      }
    }
    final bool? desired = desiredRuntimeE2eeEnabled(
      status: status,
      hasE2eeKey: state.e2eeKey != null && state.e2eeKey!.isNotEmpty,
      guildHasVoiceE2ee: _guildHasVoiceE2ee(guildId),
    );
    if (desired == null) {
      return;
    }
    if (identical(_lastSyncedE2eeRoom, room) &&
        _lastSyncedE2eeEnabled == desired) {
      return;
    }
    _lastSyncedE2eeRoom = room;
    _lastSyncedE2eeEnabled = desired;
    if (desired) {
      unawaited(
        room
            .setE2EEEnabled(true)
            .then((_) {
              talker.info(
                '[Voice][E2EE] LiveKit encryption enabled (runtime sync).',
              );
            })
            .catchError((Object error) {
              _lastSyncedE2eeEnabled = null;
              talker.warning(
                '[Voice][E2EE] Failed to enable LiveKit E2EE: $error',
              );
            }),
      );
    } else {
      unawaited(
        room
            .setE2EEEnabled(false)
            .then((_) {
              talker.info(
                '[Voice][E2EE] LiveKit encryption disabled (runtime sync).',
              );
            })
            .catchError((Object error) {
              _lastSyncedE2eeEnabled = null;
              talker.warning(
                '[Voice][E2EE] Failed to disable LiveKit E2EE: $error',
              );
            }),
      );
    }
  }

  void handleSelfVoiceStateUpdate(VoiceState voiceState) {
    final String? userId = ref.read(currentUserIdProvider);
    if (userId == null || voiceState.userId != userId) {
      return;
    }
    final String? connectionId = state.activeConnectionId;
    if (connectionId == null) {
      return;
    }
    if (voiceState.connectionId != null &&
        voiceState.connectionId != connectionId) {
      return;
    }
    if (voiceState.channelId == null) {
      _scheduleDeferredServerDisconnect(connectionId);
      return;
    }
    _cancelDeferredServerDisconnect();
    _syncPendingSelfAudioFlags(
      selfMute: voiceState.selfMute,
      selfDeaf: voiceState.selfDeaf,
    );
    final EffectiveAudioState audio = effectiveAudioStateFromVoiceState(
      voiceState: voiceState,
      fallbackSelfMute: _pendingSelfMute,
      fallbackSelfDeaf: _pendingSelfDeaf,
    );
    final ({bool micShouldPublish, bool effectiveDeaf}) audioKey = (
      micShouldPublish: audio.micShouldPublish,
      effectiveDeaf: audio.effectiveDeaf,
    );
    final bool isStage = ref
        .read(stageChannelIndexProvider(readAccountUserId(ref)))
        .isStage(voiceState.channelId);
    if (isStage && state.isConnected) {
      _runVoiceAsync(
        () => _enforceStreamPermission(reason: 'stage_voice_state'),
        label: 'enforce stage stream permission',
      );
    }
    final bool canPublish = _canPublishAudioInChannel();
    final bool stagePublishChanged =
        isStage && canPublish != _lastCanPublishAudio;
    if (audioKey == _lastSelfAudioKey && !stagePublishChanged) {
      return;
    }
    _lastSelfAudioKey = audioKey;
    if (isStage) {
      _lastCanPublishAudio = canPublish;
    }
    if (state.isConnected || state.isConnecting) {
      _runVoiceAsync(
        () => _reconcileRemoteAudioSubscriptions(
          deaf: audio.effectiveDeaf,
          reason: 'voice_state_update',
        ),
        label: 'reconcile remote audio after voice state',
      );
    }
    if (state.isConnected) {
      unawaited(_reconcileLocalAudioPublish(reason: 'voice_state_update'));
    }
  }

  void handleGuildDeleted(String guildId) {
    if (!voiceSessionIsInGuild(state: state, guildId: guildId)) {
      return;
    }
    talker.info(
      '[Voice] Leaving voice: guild is gone or unavailable '
      '(guildId=$guildId, channelId=${state.channelId}).',
    );
    unawaited(leaveVoice(endCall: false));
  }

  void handleEntranceSoundPlay(EntranceSoundPlayEvent event) {
    if (!state.isConnected || state.channelId != event.channelId) {
      return;
    }
    if (_effectiveAudioStateForSelfConnection().effectiveDeaf) {
      return;
    }
    final SoundPreferencesState prefs = ref.read(soundPreferencesProvider);
    if (prefs.allSoundsDisabled) {
      return;
    }
    final VoiceSettingsState voiceSettings = ref.read(voiceSettingsProvider);
    if (voiceSettings.entranceSoundMutes[event.userId] ?? false) {
      return;
    }
    final double volume = entranceSoundPlayerVolume(
      masterVolumePercent: prefs.masterVolume,
      outputVolumePercent: voiceSettings.outputVolume,
      listenerVolumePercent:
          voiceSettings.entranceSoundVolumes[event.userId] ??
          kDefaultVoiceVolumePercent,
    );
    if (volume <= 0) {
      return;
    }
    unawaited(
      ref
          .read(entranceSoundPlayerProvider)
          .play(url: event.url, volume: volume),
    );
  }

  void handleVoiceJoinQueued(VoiceJoinQueuedEvent event) {
    if (state.isConnected || !state.isConnecting) {
      return;
    }
    if (_expectedChannelId != event.channelId ||
        _normalizeVoiceGuildId(event.guildId) != _expectedGuildId) {
      return;
    }
    final int generation = _connectGeneration;
    _queuedJoinRetries = _queuedJoinAttemptGeneration == generation
        ? _queuedJoinRetries + 1
        : 1;
    _queuedJoinAttemptGeneration = generation;
    _cancelConnectWatchdog();
    if (_queuedJoinRetries > _kQueuedJoinMaxRetries) {
      talker.warning(
        '[Voice] Join stayed queued too long, giving up '
        '(channelId=${event.channelId}, retries=$_queuedJoinRetries).',
      );
      handleGatewayError(
        const GatewayErrorEvent(code: 'STAGE_FULL', message: ''),
      );
      return;
    }
    final int baseDelay = event.retryAfterMs.clamp(0, _kQueuedJoinMaxRetryMs);
    final int jitter = Random().nextInt(
      max(_kQueuedJoinMinJitterMs, baseDelay ~/ 2),
    );
    talker.info(
      '[Voice] Join queued, retrying in ${baseDelay + jitter}ms '
      '(channelId=${event.channelId}).',
    );
    final String channelId = event.channelId;
    _queuedJoinRetryTimer = Timer(
      Duration(milliseconds: baseDelay + jitter),
      () {
        if (!ref.mounted ||
            _connectGeneration != generation ||
            state.isConnected ||
            !state.isConnecting ||
            _expectedChannelId != channelId) {
          return;
        }
        _armConnectWatchdog(generation);
        ref
            .read(gatewayConnectionProvider)
            .updateVoiceState(
              GatewayVoiceStateUpdate(
                guildId: _expectedGuildId,
                channelId: channelId,
                selfMute: _pendingSelfMute,
                selfDeaf: _pendingSelfDeaf,
                selfVideo: false,
                selfStream: false,
                isMobile: isFluxerNativeMobileOs,
              ),
            );
      },
    );
  }

  void handleGatewayError(GatewayErrorEvent event) {
    final String? errorMessage = kVoiceGatewayJoinErrors[event.code];
    if (errorMessage == null) {
      return;
    }
    if (!state.isConnecting || state.isConnected) {
      return;
    }
    talker.warning('[Voice] Join rejected: ${event.code}');
    final String? channelId = state.channelId;
    final bool consentRequired =
        errorMessage == kVoiceSessionErrorP2pConsentRequired;
    _cancelConnectWatchdog();
    _connectGeneration++;
    _expectedGuildId = null;
    _expectedChannelId = null;
    _pendingRingAfterConnect = false;
    _pendingRingSilently = false;
    _outboundRingRecipients = null;
    _resetPendingSelfAudioFlags();
    _detachRoomEventsListener();
    _detachLocalParticipantListener();
    unawaited(_disconnectRoomOnly());
    state = state.copyWith(
      isConnecting: false,
      isConnected: false,
      isReconnecting: false,
      errorMessage: errorMessage,
      connectFailed: consentRequired ? true : null,
      connectFailedTarget: consentRequired && channelId != null
          ? VoiceConnectFailedTarget(
              channelId: channelId,
              guildId: state.guildId,
            )
          : null,
      clearRoom: true,
      clearE2eeKey: true,
      clearChannel: true,
      clearActiveConnectionId: true,
    );
  }

  Future<void> _connectLiveKit({
    required VoiceServerUpdateEvent event,
    required String resolvedChannelId,
    required int attempt,
  }) async {
    while (_connectLiveKitInFlight != null) {
      await _connectLiveKitInFlight;
      if (attempt != _connectGeneration) {
        return;
      }
    }
    final Completer<void> inFlightCompleter = Completer<void>();
    _connectLiveKitInFlight = inFlightCompleter.future;
    try {
      await _connectLiveKitImpl(
        event: event,
        resolvedChannelId: resolvedChannelId,
        attempt: attempt,
      );
    } finally {
      if (!inFlightCompleter.isCompleted) {
        inFlightCompleter.complete();
      }
      _connectLiveKitInFlight = null;
    }
  }

  Future<void> _connectLiveKitImpl({
    required VoiceServerUpdateEvent event,
    required String resolvedChannelId,
    required int attempt,
  }) async {
    while (_regionHotSwapInFlight != null) {
      await _regionHotSwapInFlight;
      if (attempt != _connectGeneration) {
        return;
      }
    }
    final String? moveFromChannelId = _voiceMovePreviousChannelId;
    _voiceMovePreviousChannelId = null;
    if (_hasLiveConnectionToChannel(resolvedChannelId)) {
      talker.info(
        '[Voice] Skipping LiveKit reconnect: already connected to '
        'channelId=$resolvedChannelId.',
      );
      return;
    }
    await _disconnectRoomOnly(
      skipGatewayDisconnect: !shouldSendVoiceDisconnectForReplacedRoom(
        state: state,
        incomingConnectionId: event.connectionId,
      ),
      releaseAudioSession: false,
      replacing: true,
    );
    if (attempt != _connectGeneration) {
      return;
    }
    _handledRoomConnectedAttempt = null;
    _intentionalLiveKitTeardown = false;
    if (moveFromChannelId != null &&
        moveFromChannelId.isNotEmpty &&
        moveFromChannelId != resolvedChannelId) {
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: FluxerSfxClip.userMove,
        ),
      );
    }
    final String? e2eeKey = event.e2eeKey;
    final bool useE2ee = e2eeKey != null && e2eeKey.isNotEmpty;
    final RoomOptions roomOptions;
    try {
      roomOptions = await _roomOptionsForVoice(
        resolvedChannelId: resolvedChannelId,
        e2eeKey: e2eeKey,
        guildId: _normalizeVoiceGuildId(event.guildId) ?? _expectedGuildId,
      );
    } on Object catch (e) {
      talker.error('[Voice][E2EE] Key provider setup failed: $e');
      if (attempt == _connectGeneration) {
        _cancelConnectWatchdog();
        state = state.copyWith(
          isConnecting: false,
          errorMessage: 'Could not connect to voice.',
        );
      }
      return;
    }
    final Room room = Room(roomOptions: roomOptions);
    _managedLiveKitRoom = room;
    if (attempt != _connectGeneration) {
      talker.warning(
        '[Voice] LiveKit connect superseded after room creation '
        '(attempt=$attempt, generation=$_connectGeneration).',
      );
      _managedLiveKitRoom = null;
      await _disconnectAndDisposeRoom(room, reason: 'superseded_after_create');
      if (identical(state.liveKitRoom, room)) {
        state = state.copyWith(clearRoom: true);
      }
      return;
    }
    final String? resolvedGuildId =
        _normalizeVoiceGuildId(event.guildId) ?? _expectedGuildId;
    _voiceServerRoom = event.room;
    state = state.copyWith(
      isConnecting: true,
      isReconnecting: false,
      voiceServerEndpoint: event.endpoint,
      activeConnectionId: event.connectionId,
      liveKitRoom: room,
      e2eeKey: e2eeKey,
      channelId: resolvedChannelId,
      guildId: resolvedGuildId,
    );
    _bindVoiceRoomEvents(
      room: room,
      attempt: attempt,
      resolvedChannelId: resolvedChannelId,
      resolvedGuildId: resolvedGuildId,
      connectionId: event.connectionId,
    );
    final ConnectOptions connectOptions = ConnectOptions(
      autoSubscribe: false,
      timeouts: useE2ee ? _kE2eeConnectTimeouts : Timeouts.defaultTimeouts,
    );
    _armLiveKitConnectWatchdog(attempt);
    try {
      await _acquireVoiceAudioSession();
      await room.connect(
        event.endpoint,
        event.token,
        connectOptions: connectOptions,
      );
      _joinTiming?.mark('room.connect');
      if (useE2ee) {
        await room.setE2EEEnabled(true);
        _logVoiceE2eeSnapshot(
          'LiveKit transport connected with E2EE',
          room: room,
          channelId: resolvedChannelId,
          guildId: resolvedGuildId,
        );
        talker.info(
          '[Voice][E2EE] Transport connected: end-to-end encryption is active.',
        );
      } else {
        talker.info(
          '[Voice][E2EE] Transport connected: plaintext voice '
          '(gateway did not send e2ee_key).',
        );
      }
      if (attempt != _connectGeneration) {
        talker.warning(
          '[Voice] LiveKit connect superseded after room.connect '
          '(attempt=$attempt, generation=$_connectGeneration).',
        );
        _detachRoomEventsListener();
        _detachLocalParticipantListener();
        logVoiceLifecycle(
          'livekit_connect_superseded',
          connectGeneration: _connectGeneration,
          channelId: resolvedChannelId,
          connectionId: event.connectionId,
          reason: 'superseded_after_connect',
          connectionState: room.connectionState.name,
        );
        if (identical(_managedLiveKitRoom, room)) {
          _managedLiveKitRoom = null;
        }
        if (identical(state.liveKitRoom, room)) {
          state = state.copyWith(clearRoom: true);
        }
        unawaited(
          _disconnectAndDisposeRoom(room, reason: 'superseded_after_connect'),
        );
        return;
      }
      if (room.connectionState == ConnectionState.connected) {
        _cancelLiveKitConnectWatchdog();
        await _onLiveKitRoomConnected(
          room: room,
          attempt: attempt,
          resolvedChannelId: resolvedChannelId,
          resolvedGuildId: resolvedGuildId,
          connectionId: event.connectionId,
        );
      }
      if (_startWithVideoAfterConnect && attempt == _connectGeneration) {
        _startWithVideoAfterConnect = false;
        unawaited(_enableCameraAfterConnect(attempt: attempt));
      }
    } on Object catch (e) {
      talker.error('[Voice] LiveKit transport connect failed: $e');
      if (useE2ee) {
        talker.error(
          '[Voice][E2EE] Encrypted transport failed. '
          'Check logs above for key setup or LiveKit E2EE errors.',
        );
      }
      if (attempt == _connectGeneration) {
        _startWithVideoAfterConnect = false;
        await _handleLiveKitConnectFailure(
          generation: attempt,
          errorMessage: kVoiceSessionErrorTransportFailed,
          reason: 'livekit_connect',
        );
      }
    }
  }

  void _cancelRegionHotSwapTimeout() {
    _regionHotSwapTimeoutTimer?.cancel();
    _regionHotSwapTimeoutTimer = null;
  }

  Future<void> _abortRegionHotSwap({Room? pendingRoom}) async {
    _cancelRegionHotSwapTimeout();
    final Room? room = pendingRoom ?? _regionHotSwapPendingRoom;
    _regionHotSwapPendingRoom = null;
    if (room == null) {
      return;
    }
    await _disconnectAndDisposeRoom(room, reason: 'region_hotswap_abort');
  }

  Future<void> _regionHotSwapLiveKit({
    required VoiceServerUpdateEvent event,
    required String resolvedChannelId,
    required Room existingRoom,
    required int attempt,
  }) async {
    while (_regionHotSwapInFlight != null) {
      await _regionHotSwapInFlight;
      if (attempt != _connectGeneration) {
        return;
      }
    }
    final Completer<void> inFlightCompleter = Completer<void>();
    _regionHotSwapInFlight = inFlightCompleter.future;
    try {
      await _regionHotSwapLiveKitImpl(
        event: event,
        resolvedChannelId: resolvedChannelId,
        existingRoom: existingRoom,
        attempt: attempt,
      );
    } finally {
      if (!inFlightCompleter.isCompleted) {
        inFlightCompleter.complete();
      }
      _regionHotSwapInFlight = null;
    }
  }

  Future<void> _regionHotSwapLiveKitImpl({
    required VoiceServerUpdateEvent event,
    required String resolvedChannelId,
    required Room existingRoom,
    required int attempt,
  }) async {
    if (attempt != _connectGeneration) {
      return;
    }
    logVoiceLifecycle(
      'region_hotswap_start',
      connectGeneration: attempt,
      channelId: resolvedChannelId,
      connectionId: event.connectionId,
    );
    await _abortRegionHotSwap();
    final String? e2eeKey = _e2eeKeyForRegionHotSwap(event.e2eeKey);
    final RoomOptions roomOptions;
    try {
      roomOptions = await _roomOptionsForVoice(
        resolvedChannelId: resolvedChannelId,
        e2eeKey: e2eeKey,
        guildId: _normalizeVoiceGuildId(event.guildId) ?? state.guildId,
      );
    } on Object catch (e, st) {
      talker.error('[Voice][E2EE] Region change key setup failed: $e', e, st);
      if (attempt == _connectGeneration) {
        state = state.copyWith(isReconnecting: false);
      }
      return;
    }
    final Room newRoom = Room(roomOptions: roomOptions);
    _regionHotSwapPendingRoom = newRoom;
    state = state.copyWith(isReconnecting: true, clearError: true);
    _cancelRegionHotSwapTimeout();
    _regionHotSwapTimeoutTimer = Timer(_kRegionHotSwapTimeoutDuration, () {
      if (!identical(_regionHotSwapPendingRoom, newRoom) ||
          identical(state.liveKitRoom, newRoom)) {
        return;
      }
      talker.warning('[Voice] LiveKit region change timed out.');
      unawaited(_abortRegionHotSwap(pendingRoom: newRoom));
      if (attempt == _connectGeneration) {
        state = state.copyWith(isReconnecting: false);
      }
    });
    bool committed = false;
    try {
      await newRoom.connect(
        event.endpoint,
        event.token,
        connectOptions: ConnectOptions(
          autoSubscribe: false,
          timeouts: e2eeKey != null
              ? _kE2eeConnectTimeouts
              : Timeouts.defaultTimeouts,
        ),
      );
      if (attempt != _connectGeneration ||
          !identical(_regionHotSwapPendingRoom, newRoom)) {
        await _disconnectAndDisposeRoom(
          newRoom,
          reason: 'region_hotswap_superseded',
        );
        return;
      }
      _cancelRegionHotSwapTimeout();
      if (e2eeKey != null) {
        await newRoom.setE2EEEnabled(true);
        _logVoiceE2eeSnapshot(
          'region change connected with E2EE',
          room: newRoom,
          channelId: resolvedChannelId,
          guildId: state.guildId,
        );
      }
      if (attempt != _connectGeneration ||
          !identical(_regionHotSwapPendingRoom, newRoom)) {
        await _disconnectAndDisposeRoom(
          newRoom,
          reason: 'region_hotswap_cancelled',
        );
        return;
      }
      _regionHotSwapPendingRoom = null;
      _detachRoomEventsListener();
      _detachLocalParticipantListener();
      _managedLiveKitRoom = newRoom;
      committed = true;
      final String? resolvedGuildId =
          _normalizeVoiceGuildId(event.guildId) ?? state.guildId;
      _voiceServerRoom = event.room;
      state = state.copyWith(
        voiceServerEndpoint: event.endpoint,
        activeConnectionId: event.connectionId,
        liveKitRoom: newRoom,
        e2eeKey: e2eeKey,
      );
      _bindVoiceRoomEvents(
        room: newRoom,
        attempt: attempt,
        resolvedChannelId: resolvedChannelId,
        resolvedGuildId: resolvedGuildId,
        connectionId: event.connectionId,
      );
      await _disconnectRegionHotSwapPreviousRoom(existingRoom);
      if (attempt != _connectGeneration ||
          !identical(state.liveKitRoom, newRoom)) {
        return;
      }
      _runVoiceAsync(
        () => _applyVoiceOutputRouting(ref.read(voiceSettingsProvider)),
        label: 'reapply output route after region change',
      );
      final bool shareDropped = await _restoreLocalMediaAfterRegionHotSwap(
        newRoom: newRoom,
        resolvedChannelId: resolvedChannelId,
        attempt: attempt,
      );
      if (attempt != _connectGeneration ||
          !identical(state.liveKitRoom, newRoom)) {
        return;
      }
      state = state.copyWith(isReconnecting: false);
      _attachLocalParticipantListener(newRoom.localParticipant);
      _runVoiceAsync(
        () => _reconcileRemoteAudioForSelfConnection(
          reason: 'region_endpoint_change',
        ),
        label: 'reconcile remote audio after region change',
      );
      unawaited(applyAllParticipantVolumes());
      unawaited(
        _reconcileLocalAudioPublish(
          reason: 'region_endpoint_change',
          attempt: attempt,
        ),
      );
      if (shareDropped) {
        unawaited(
          _reconcileSelfStreamState(reason: 'region_share_not_restored'),
        );
      }
      talker.info(
        '[Voice] LiveKit region change complete (endpoint=${event.endpoint}).',
      );
    } on Object catch (e, st) {
      talker.error('[Voice] LiveKit region change failed: $e', e, st);
      if (committed) {
        if (attempt == _connectGeneration &&
            identical(state.liveKitRoom, newRoom)) {
          state = state.copyWith(isReconnecting: false);
          _attachLocalParticipantListener(newRoom.localParticipant);
          unawaited(
            _reconcileLocalAudioPublish(
              reason: 'region_change_recovered',
              attempt: attempt,
            ),
          );
        }
        return;
      }
      await _abortRegionHotSwap(pendingRoom: newRoom);
      if (attempt == _connectGeneration) {
        state = state.copyWith(isReconnecting: false);
        final Room? current = state.liveKitRoom;
        if (current != null &&
            identical(current, existingRoom) &&
            current.connectionState == ConnectionState.disconnected) {
          _onLiveKitTransportLost(room: current);
        }
      }
    }
  }

  Future<bool> _restoreLocalMediaAfterRegionHotSwap({
    required Room newRoom,
    required String resolvedChannelId,
    required int attempt,
  }) async {
    if (attempt != _connectGeneration) {
      return false;
    }
    final LocalParticipant? participant = newRoom.localParticipant;
    if (participant == null) {
      return false;
    }
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    final VoiceSettingsApplicator applicator = _voiceSettingsApplicator(
      channelId: resolvedChannelId,
    );
    final int channelBitrate = await _bitrateForChannel(resolvedChannelId);
    final EffectiveAudioState audio = _effectiveAudioStateForSelfConnection();
    if (audio.micShouldPublish) {
      await applicator.setMicrophoneEnabled(
        room: newRoom,
        settings: settings,
        enabled: true,
        channelBitrate: channelBitrate,
      );
    }
    final VoiceState? voiceState = _selfConnectionVoiceState();
    if (voiceState?.selfVideo ?? false) {
      await participant.setCameraEnabled(
        true,
        cameraCaptureOptions: _cameraCaptureOptions(),
      );
    }
    var shareDropped = false;
    if (voiceState?.selfStream ?? false) {
      final bool hasBackground = await isAndroidScreenShareBackgroundRunning();
      if (!hasBackground) {
        shareDropped = true;
        talker.warning(
          '[Voice] Screen-share background service stopped during region '
          'change; dropping the share instead of restarting it without '
          'capture consent.',
        );
      } else {
        await applicator.setScreenShareEnabled(
          participant: participant,
          room: newRoom,
          settings: settings,
          enabled: true,
          captureScreenAudio:
              screenShareCapturesSystemAudio && settings.shareScreenAudio,
          sourceId: ref.read(activeScreenShareSourceProvider)?.id,
        );
      }
    }
    return shareDropped;
  }

  String? _e2eeKeyForRegionHotSwap(String? incomingKey) {
    if (incomingKey != null && incomingKey.isNotEmpty) {
      return incomingKey;
    }
    final String? current = state.e2eeKey;
    if (current != null && current.isNotEmpty) {
      return current;
    }
    return null;
  }

  VoiceSettingsApplicator _voiceSettingsApplicator({
    String? channelId,
    String? guildId,
  }) {
    final VoiceSettingsApplicator base = ref.read(
      voiceSettingsApplicatorProvider,
    );
    final String? resolvedChannelId =
        channelId ?? (state.isInVoice ? state.channelId : null);
    if (resolvedChannelId == null || resolvedChannelId.isEmpty) {
      return base;
    }
    final String? resolvedGuildId = _normalizeVoiceGuildId(
      guildId ?? state.guildId,
    );
    final VoiceChannelMode mode = voiceChannelMode(
      voiceStatesForChannel(
        voiceStates: ref.read(voiceStatesMapProvider(readAccountUserId(ref))),
        channelId: resolvedChannelId,
        guildId: resolvedGuildId,
      ),
    );
    return base.forChannelMode(mode);
  }

  Future<RoomOptions> _roomOptionsForVoice({
    required String resolvedChannelId,
    required String? e2eeKey,
    String? guildId,
  }) async {
    final bool useE2ee = e2eeKey != null && e2eeKey.isNotEmpty;
    BaseKeyProvider? keyProvider;
    if (useE2ee) {
      keyProvider = await BaseKeyProvider.create();
      await keyProvider.setSharedKey(e2eeKey);
      talker.info('[Voice][E2EE] Shared key configured on BaseKeyProvider.');
    }
    final VoiceSettingsState voiceSettings = ref.read(voiceSettingsProvider);
    final VoiceSettingsApplicator applicator = _voiceSettingsApplicator(
      channelId: resolvedChannelId,
      guildId: guildId,
    );
    final int channelBitrate = await _bitrateForChannel(resolvedChannelId);
    final RoomOptions baseRoomOptions = applicator.buildRoomOptions(
      voiceSettings,
      channelBitrate: channelBitrate,
    );
    return RoomOptions(
      dynacast: baseRoomOptions.dynacast,
      encryption: keyProvider != null
          ? E2EEOptions(keyProvider: keyProvider)
          : null,
      defaultAudioCaptureOptions: baseRoomOptions.defaultAudioCaptureOptions,
      defaultAudioPublishOptions: baseRoomOptions.defaultAudioPublishOptions,
      defaultCameraCaptureOptions: baseRoomOptions.defaultCameraCaptureOptions,
      defaultScreenShareCaptureOptions:
          baseRoomOptions.defaultScreenShareCaptureOptions,
    );
  }

  Future<void> _disconnectRegionHotSwapPreviousRoom(Room previousRoom) async {
    await _disconnectAndDisposeRoom(
      previousRoom,
      reason: 'region_hotswap_previous',
      releaseLocalCapture: false,
    );
  }

  Future<void> _ringAfterConnect(
    String channelId, {
    required bool silently,
  }) async {
    final List<String>? explicitRecipients = silently
        ? null
        : _outboundRingRecipients;
    _outboundRingRecipients = null;
    try {
      final FluxerClient client = ref.read(fluxerClientProvider);
      final List<String>? bodyRecipients = silently
          ? <String>[]
          : (explicitRecipients != null && explicitRecipients.isNotEmpty
                ? explicitRecipients
                : null);
      await client.channels.ringCallRecipients(
        channelId: channelId,
        body: CallRingBodySchema(recipients: bodyRecipients),
      );
    } on Object catch (e) {
      talker.warning('[Voice] ringCallRecipients: $e');
      final String? code = ApiException.from(e).code;
      if (code == 'NEW_CONVERSATIONS_LIMITED' || code == 'ACCOUNT_LIMITED') {
        unawaited(showApiErrorFromRoot(ApiErrorAction.openDm, e));
        await leaveVoice();
      }
    }
  }

  void _clearOutgoingCallInitiator(String? channelId) {
    if (channelId == null) {
      return;
    }
    ref
        .read(
          outgoingVoiceCallInitiatorProvider(readAccountUserId(ref)).notifier,
        )
        .clearChannel(channelId);
  }

  Future<void> _setSessionCameraEnabled({required bool enabled}) async {
    final VoiceMeshTransport? mesh = state.mesh;
    if (mesh != null) {
      await mesh.setCamera(enabled ? _cameraCaptureOptions() : null);
      return;
    }
    await state.liveKitRoom?.localParticipant?.setCameraEnabled(
      enabled,
      cameraCaptureOptions: _cameraCaptureOptions(),
    );
  }

  Future<void> _enableCameraAfterConnect({required int attempt}) async {
    if (_togglingVideo || !_hasTransport() || !_canStreamInChannel()) {
      return;
    }
    final SystemPermissionOutcome cameraOutcome = await requestSystemPermission(
      SystemPermissionKind.camera,
    );
    if (cameraOutcome != SystemPermissionOutcome.granted ||
        attempt != _connectGeneration) {
      return;
    }
    _togglingVideo = true;
    try {
      try {
        await _setSessionCameraEnabled(enabled: true);
      } on Object catch (e) {
        talker.error('[Voice] setCameraEnabled on connect: $e');
        unawaited(_handleCaptureFailure(MediaPermissionBlockedKind.camera, e));
        return;
      }
      if (attempt != _connectGeneration) {
        return;
      }
      final VoiceState? vs = _selfConnectionVoiceState();
      await _applySelfVoiceState(
        selfMute: vs?.selfMute ?? false,
        selfDeaf: vs?.selfDeaf ?? false,
        selfVideo: true,
      );
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: FluxerSfxClip.cameraOn,
        ),
      );
    } finally {
      _togglingVideo = false;
    }
  }

  void playSelfJoinChime() {
    unawaited(
      playFluxerSoundEffect(
        prefs: ref.read(soundPreferencesProvider),
        sfx: ref.read(fluxerSfxProvider),
        clip: FluxerSfxClip.userJoin,
      ),
    );
  }

  Future<void> leaveVoice({bool endCall = true}) async {
    if (endCall) {
      _endCallRequested = true;
    }
    if (_leaveVoiceInFlight != null) {
      await _leaveVoiceInFlight;
      await _finishRequestedEndCall();
      return;
    }
    final Completer<void> leaveCompleter = Completer<void>();
    _leaveVoiceInFlight = leaveCompleter.future;
    VoiceSettingsApplicator.clearPendingIosBroadcast();
    try {
      await _leaveVoiceImpl();
    } on Object catch (error, stackTrace) {
      if (isTransientNetworkError(error)) {
        talker.debug('[Voice] leaveVoice: $error', error, stackTrace);
      } else {
        talker.warning('[Voice] leaveVoice: $error', error, stackTrace);
      }
    } finally {
      try {
        await _finishRequestedEndCall();
      } finally {
        if (!leaveCompleter.isCompleted) {
          leaveCompleter.complete();
        }
        _leaveVoiceInFlight = null;
      }
    }
  }

  Future<bool> leaveInterruptedGatewayVoice(String channelId) async {
    if (channelId.isEmpty) {
      return false;
    }
    if (state.isInVoice && state.channelId == channelId) {
      await leaveVoice(endCall: false);
      return true;
    }
    final String? userId = ref.read(currentUserIdProvider);
    if (userId == null) {
      return false;
    }
    VoiceState? selfOnServer;
    for (final VoiceState voiceState
        in ref.read(voiceStatesMapProvider(readAccountUserId(ref))).values) {
      if (voiceState.userId == userId && voiceState.channelId == channelId) {
        selfOnServer = voiceState;
        break;
      }
    }
    if (selfOnServer == null) {
      return false;
    }
    final String? connectionId = selfOnServer.connectionId;
    final String? guildId = selfOnServer.guildId;
    if (connectionId != null && guildId != null) {
      _sendVoiceDisconnectState(guildId: guildId, connectionId: connectionId);
    } else {
      _sendVoiceLeaveChannelState(guildId: guildId);
    }
    return true;
  }

  Future<void> _finishRequestedEndCall() async {
    if (!_endCallRequested) {
      return;
    }
    _endCallRequested = false;
    final String? channelId = _leaveChannelId;
    if (channelId == null) {
      return;
    }
    try {
      final FluxerClient client = ref.read(fluxerClientProvider);
      await client.channels.endCall(channelId: channelId);
    } on Object catch (e) {
      talker.warning('[Voice] endCall: $e');
    }
  }

  Future<void> _leaveVoiceImpl() async {
    _joinTiming = null;
    _intentionalLiveKitTeardown = true;
    _leaveChannelId = state.channelId;
    final String? channelId = state.channelId;
    final String? guildId = state.guildId;
    final String? connectionId = state.activeConnectionId;
    _connectGeneration++;
    _expectedGuildId = null;
    _expectedChannelId = null;
    _transportRecoveryGeneration = null;
    _completeTransportRecoveryAttempt(success: false);
    _micPublishFailureRetryTimer?.cancel();
    _micPublishFailureRetryTimer = null;
    _micPublishFailureRetryCount = 0;
    _postReadyReassertTimer?.cancel();
    _postReadyReassertTimer = null;
    _abortInFlightLiveKitConnects();
    logVoiceLifecycle(
      'leave_voice',
      connectGeneration: _connectGeneration,
      channelId: state.channelId,
      connectionId: state.activeConnectionId,
      reason: _endCallRequested ? 'end_call' : 'leave_only',
    );
    _cancelConnectWatchdog();
    _cancelLiveKitConnectWatchdog();
    _cancelRegionHotSwapTimeout();
    _cancelDeferredServerDisconnect();
    _startWithVideoAfterConnect = false;
    if (!ref.read(stageStartDraftStateProvider).silencesVoice) {
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: FluxerSfxClip.voiceDisconnect,
        ),
      );
    }
    ref.read(voiceScreenShareWatchTileProvider.notifier).setActiveTileId(null);
    ref.read(voiceScreenShareFullscreenProvider.notifier).reset();
    ref.read(activeScreenShareSourceProvider.notifier).set(null);
    unawaited(ref.read(voiceDesktopFullscreenProvider.notifier).exit());
    ref.read(voiceCallLayoutProvider.notifier).reset();
    ref.read(voiceCallDisplayPreferencesProvider.notifier).reset();
    ref.read(voiceLocalVideoDisabledProvider.notifier).clear();
    ref.read(voicePrioritySpeakerProvider.notifier).resetPrioritySpeakerState();
    _channelPermissions = null;
    _lastSelfAudioKey = null;
    _lastCanPublishAudio = null;
    _clearE2eeSyncCache();
    await disableAndroidScreenShareBackground();
    _pendingRingAfterConnect = false;
    _pendingRingSilently = false;
    _outboundRingRecipients = null;
    _lastLoggedE2eeChannelStatus = null;
    _resetPendingSelfAudioFlags();
    while (_regionHotSwapInFlight != null) {
      await _regionHotSwapInFlight;
    }
    while (_connectLiveKitInFlight != null) {
      await _connectLiveKitInFlight;
    }
    await _abortRegionHotSwap();
    if (channelId != null) {
      _clearOutgoingCallInitiator(channelId);
    }
    if (connectionId != null && guildId != null) {
      _sendVoiceDisconnectState(guildId: guildId, connectionId: connectionId);
    } else if (channelId != null) {
      _sendVoiceLeaveChannelState(guildId: guildId);
    }
    await _disconnectRoomOnly(
      guildId: guildId,
      connectionId: connectionId,
      skipGatewayDisconnect: true,
    );
    _lastReportedSelfStream = null;
    _selfStreamReconcileDirty = false;
    _handledRoomConnectedAttempt = null;
    state = const VoiceSessionState();
    ref.read(voiceSettingsProvider.notifier).clearOutputRouteOverride();
  }

  void _abortInFlightLiveKitConnects() {
    final Room? pending = _regionHotSwapPendingRoom;
    if (pending != null) {
      _cancelRegionHotSwapTimeout();
      _regionHotSwapPendingRoom = null;
      unawaited(_disconnectAndDisposeRoom(pending, reason: 'leave_abort'));
    }
    final Room? connecting = _managedLiveKitRoom ?? state.liveKitRoom;
    if (_connectLiveKitInFlight != null &&
        connecting != null &&
        connecting.connectionState != ConnectionState.connected) {
      _runVoiceAsync(
        connecting.disconnect,
        label: 'abort in-flight LiveKit connect',
      );
    }
  }

  void _teardownOnDispose() {
    _transportRecoveryGeneration = null;
    _completeTransportRecoveryAttempt(success: false);
    _micPublishFailureRetryTimer?.cancel();
    _micPublishFailureRetryTimer = null;
    _postReadyReassertTimer?.cancel();
    _postReadyReassertTimer = null;
    _intentionalLiveKitTeardown = true;
    _connectGeneration++;
    logVoiceLifecycle(
      'session_provider_dispose',
      connectGeneration: _connectGeneration,
      channelId: _expectedChannelId,
      connectionId: _pendingServerDisconnectConnectionId,
      reason: 'teardown_on_dispose',
    );
    _cancelConnectWatchdog();
    _cancelLiveKitConnectWatchdog();
    _cancelRegionHotSwapTimeout();
    unawaited(_abortRegionHotSwap());
    _cancelDeferredServerDisconnect();
    unawaited(disableAndroidScreenShareBackground());
    _detachMediaDeviceChangeListener();
    _detachLocalParticipantListener();
    _detachRoomEventsListener();
    _meshConversionTimer?.cancel();
    _meshConversionTimer = null;
    final VoiceMeshTransport? meshToClose = _managedMesh;
    _managedMesh = null;
    if (meshToClose != null) {
      unawaited(meshToClose.close());
    }
    final Room? roomToDisconnect = _managedLiveKitRoom;
    _managedLiveKitRoom = null;
    if (roomToDisconnect == null) {
      unawaited(releaseNativeVoiceAudioSession(kVoiceCallAudioOwner));
      return;
    }
    unawaited(
      _disconnectAndDisposeRoom(roomToDisconnect).whenComplete(() {
        unawaited(releaseNativeVoiceAudioSession(kVoiceCallAudioOwner));
      }),
    );
  }

  Future<void> _prepareVoiceMediaTeardownBeforeRoomDisconnect({
    bool replacing = false,
  }) async {
    if (state.isInVoice) {
      state = state.copyWith(
        isConnecting: replacing,
        isConnected: false,
        isReconnecting: false,
        clearRoom: true,
        clearE2eeKey: true,
      );
      await waitForVoiceMediaWidgetsToRelease();
    }
    await drainVoiceMediaHandoffs(ref);
  }

  Future<void> _enqueueLiveKitTeardown(Future<void> Function() action) {
    final Future<void> previous = _liveKitTeardownTail ?? Future<void>.value();
    final Future<void> next = previous.then((_) => action());
    _liveKitTeardownTail = next.catchError((Object _, StackTrace _) {});
    return next;
  }

  Future<void> _disconnectAndDisposeRoom(
    Room room, {
    String? reason,
    bool releaseLocalCapture = true,
  }) {
    final Future<void>? existing = _roomTeardowns[room];
    if (existing != null) {
      return existing;
    }
    _roomsInTeardown.add(room);
    final Future<void> teardown = _enqueueLiveKitTeardown(
      () => _disconnectAndDisposeRoomImpl(
        room,
        reason: reason,
        releaseLocalCapture: releaseLocalCapture,
      ),
    );
    _roomTeardowns[room] = teardown;
    return teardown;
  }

  Future<void> _disconnectAndDisposeRoomImpl(
    Room room, {
    String? reason,
    bool releaseLocalCapture = true,
  }) async {
    logVoiceLifecycle(
      'livekit_room_teardown',
      connectGeneration: _connectGeneration,
      channelId: state.channelId,
      connectionId: state.activeConnectionId,
      reason: reason,
      connectionState: room.connectionState.name,
    );
    final String reasonSuffix = reason == null ? '' : ' after $reason';
    try {
      final LocalParticipant? localParticipant = room.localParticipant;
      if (localParticipant != null && releaseLocalCapture) {
        try {
          await localParticipant.setScreenShareEnabled(false);
        } on Object catch (error) {
          talker.debug(
            '[Voice] failed to disable screen share on disconnect: $error',
          );
        }
        try {
          await localParticipant.setCameraEnabled(false);
        } on Object catch (error) {
          talker.debug(
            '[Voice] failed to disable camera on disconnect: $error',
          );
        }
      }
      await room.disconnect();
    } on Object catch (e) {
      talker.warning('[Voice] failed to disconnect$reasonSuffix: $e');
    } finally {
      try {
        await room.dispose();
      } on Object catch (e) {
        talker.warning('[Voice] failed to dispose room$reasonSuffix: $e');
      }
      _roomsInTeardown.remove(room);
    }
  }

  Future<void> _releaseAndroidRouteIfCurrent(int generation) async {
    if (generation != _connectGeneration) {
      return;
    }
    await releaseNativeVoiceAudioSession(kVoiceCallAudioOwner);
  }

  Future<void> _acquireVoiceAudioSession() async {
    if (!Platform.isAndroid) {
      return;
    }
    await ensureAndroidAppOwnsVoiceAudioSession();
    await acquireNativeVoiceAudioSession(kVoiceCallAudioOwner);
  }

  Future<void> _disconnectRoomOnly({
    String? guildId,
    String? connectionId,
    bool skipGatewayDisconnect = false,
    bool releaseAudioSession = true,
    bool replacing = false,
  }) async {
    final int generation = _connectGeneration;
    _detachMediaDeviceChangeListener();
    _detachRoomEventsListener();
    _detachLocalParticipantListener();
    final VoiceSessionState sessionState = state;
    final VoiceMeshTransport? meshToClose = _managedMesh;
    final Room? roomToDisconnect =
        _managedLiveKitRoom ?? sessionState.liveKitRoom;
    _managedLiveKitRoom = null;
    _clearE2eeSyncCache();
    if (roomToDisconnect == null && meshToClose == null) {
      if (releaseAudioSession) {
        await _releaseAndroidRouteIfCurrent(generation);
      }
      return;
    }
    if (roomToDisconnect != null && !_intentionalLiveKitTeardown) {
      final LocalParticipant? localParticipant =
          roomToDisconnect.localParticipant;
      if (localParticipant != null) {
        try {
          await localParticipant.setMicrophoneEnabled(false);
        } on Object catch (error) {
          talker.debug('[Voice] failed to disable mic on disconnect: $error');
        }
      }
    }
    if (!skipGatewayDisconnect) {
      _sendVoiceDisconnectState(
        guildId: guildId ?? sessionState.guildId,
        connectionId: connectionId ?? sessionState.activeConnectionId,
      );
    }
    await _prepareVoiceMediaTeardownBeforeRoomDisconnect(replacing: replacing);
    if (meshToClose != null) {
      await _closeMesh(meshToClose);
    }
    if (roomToDisconnect != null) {
      await _disconnectAndDisposeRoom(roomToDisconnect);
    }
    if (releaseAudioSession) {
      await _releaseAndroidRouteIfCurrent(generation);
    }
  }

  void _sendVoiceDisconnectState({
    required String? guildId,
    required String? connectionId,
  }) {
    if (guildId == null || connectionId == null) {
      return;
    }
    ref
        .read(gatewayConnectionProvider)
        .updateVoiceState(
          GatewayVoiceStateUpdate(
            guildId: guildId,
            selfMute: true,
            selfDeaf: true,
            selfVideo: false,
            selfStream: false,
            connectionId: connectionId,
            isMobile: isFluxerNativeMobileOs,
          ),
        );
  }

  void _sendVoiceLeaveChannelState({required String? guildId}) {
    ref
        .read(gatewayConnectionProvider)
        .updateVoiceState(
          GatewayVoiceStateUpdate(
            guildId: guildId,
            selfMute: false,
            selfDeaf: false,
            selfVideo: false,
            selfStream: false,
            isMobile: isFluxerNativeMobileOs,
          ),
        );
  }

  Future<bool> _ensureSystemPermissionForVoice(
    SystemPermissionKind kind, {
    required String deniedErrorCode,
  }) async {
    final SystemPermissionOutcome outcome;
    try {
      outcome = await requestSystemPermission(kind);
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[Voice] Permission $kind failed: $error',
        error,
        stackTrace,
      );
      return false;
    }
    if (outcome == SystemPermissionOutcome.granted) {
      if (state.errorMessage == deniedErrorCode) {
        state = state.copyWith(clearError: true);
      }
      return true;
    }
    if (outcome == SystemPermissionOutcome.requiresSettings) {
      await ensureSystemPermission(resolveSystemPermissionContext(null), kind);
      return false;
    }
    state = state.copyWith(errorMessage: deniedErrorCode);
    return false;
  }

  Future<bool> _handleCaptureFailure(
    MediaPermissionBlockedKind kind,
    Object error,
  ) async =>
      isMediaPermissionDeniedError(error) &&
      await handleMediaPermissionBlocked(kind);

  void clearError() {
    if (state.errorMessage == null && !state.connectFailed) {
      return;
    }
    if (!state.isConnected) {
      _connectGeneration++;
      _expectedGuildId = null;
      _expectedChannelId = null;
      _pendingRingAfterConnect = false;
      _pendingRingSilently = false;
      _outboundRingRecipients = null;
      _resetPendingSelfAudioFlags();
      final String? ch = state.channelId;
      if (ch != null) {
        _clearOutgoingCallInitiator(ch);
      }
      _cancelConnectWatchdog();
    }
    state = state.copyWith(
      clearError: true,
      isConnecting: false,
      clearConnectFailed: true,
      clearConnectFailedTarget: true,
      clearChannel: state.connectFailed,
    );
  }

  VoiceState? _selfConnectionVoiceState() {
    return resolveSelfConnectionVoiceState(
      voiceStates: ref.read(voiceStatesMapProvider(readAccountUserId(ref))),
      activeConnectionId: state.activeConnectionId,
      userId: ref.read(currentUserIdProvider),
      channelId: state.channelId,
    );
  }

  Future<void> toggleSelfMute() async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null) {
      await ref.read(localVoiceStateProvider.notifier).toggleSelfMute();
      final bool muted = ref.read(localVoiceStateProvider).selfMute;
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: muted ? FluxerSfxClip.mute : FluxerSfxClip.unmute,
        ),
      );
      return;
    }
    final VoiceState? vs = _selfConnectionVoiceState();
    final bool nextMute = !(vs?.selfMute ?? false);
    if (!nextMute) {
      final bool micGranted = await _ensureSystemPermissionForVoice(
        SystemPermissionKind.microphone,
        deniedErrorCode: kVoiceSessionErrorMicPermission,
      );
      if (!ref.mounted || !micGranted) {
        return;
      }
    }
    await setSelfMute(isMuted: nextMute, playSound: true);
    await ref
        .read(localVoiceStateProvider.notifier)
        .setSelfMute(muted: nextMute);
  }

  Future<void> setSelfMute({
    required bool isMuted,
    bool playSound = false,
  }) async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null) {
      return;
    }
    final VoiceState? vs = _selfConnectionVoiceState();
    if ((vs?.selfMute ?? false) == isMuted) {
      return;
    }
    final bool nextDeaf = vs?.selfDeaf ?? false;
    await _applySelfVoiceState(
      selfMute: isMuted,
      selfDeaf: nextDeaf,
      selfVideo: vs?.selfVideo ?? false,
    );
    if (playSound) {
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: isMuted ? FluxerSfxClip.mute : FluxerSfxClip.unmute,
        ),
      );
    }
  }

  Future<void> toggleSelfDeafen() async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null) {
      final bool wasDeaf = ref.read(localVoiceStateProvider).selfDeaf;
      await ref.read(localVoiceStateProvider.notifier).toggleSelfDeaf();
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: wasDeaf ? FluxerSfxClip.undeaf : FluxerSfxClip.deaf,
        ),
      );
      return;
    }
    final VoiceState? vs = _selfConnectionVoiceState();
    final bool isDeaf = vs?.selfDeaf ?? false;
    await ref
        .read(localVoiceStateProvider.notifier)
        .setSelfDeaf(deafened: !isDeaf);
    final LocalVoiceStateData local = ref.read(localVoiceStateProvider);
    await _applySelfVoiceState(
      selfMute: local.selfMute,
      selfDeaf: local.selfDeaf,
      selfVideo: vs?.selfVideo ?? false,
    );
    unawaited(
      playFluxerSoundEffect(
        prefs: ref.read(soundPreferencesProvider),
        sfx: ref.read(fluxerSfxProvider),
        clip: isDeaf ? FluxerSfxClip.undeaf : FluxerSfxClip.deaf,
      ),
    );
  }

  Future<void> toggleSelfVideo() async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null || !s.isConnected) {
      return;
    }
    if (_togglingVideo) {
      return;
    }
    final VoiceState? vs = _selfConnectionVoiceState();
    final bool nextVideo = !(vs?.selfVideo ?? false);
    if (!_hasTransport()) {
      return;
    }
    if (nextVideo && !_canStreamInChannel()) {
      talker.warning(
        '[Voice] toggleSelfVideo blocked: no stream permission in channel.',
      );
      return;
    }
    if (nextVideo) {
      final bool camOk = await _ensureSystemPermissionForVoice(
        SystemPermissionKind.camera,
        deniedErrorCode: kVoiceSessionErrorCameraPermission,
      );
      if (!ref.mounted || !camOk) {
        return;
      }
    }
    _togglingVideo = true;
    try {
      try {
        await _setSessionCameraEnabled(enabled: nextVideo);
      } on Object catch (e) {
        talker.error('[Voice] setCameraEnabled: $e');
        unawaited(_handleCaptureFailure(MediaPermissionBlockedKind.camera, e));
        return;
      }
      await _applySelfVoiceState(
        selfMute: vs?.selfMute ?? false,
        selfDeaf: vs?.selfDeaf ?? false,
        selfVideo: nextVideo,
      );
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: nextVideo ? FluxerSfxClip.cameraOn : FluxerSfxClip.cameraOff,
        ),
      );
    } finally {
      _togglingVideo = false;
    }
  }

  Future<void> stopSelfMedia({
    required String screenShareNotificationText,
  }) async {
    if (_selfConnectionVoiceState()?.selfVideo ?? false) {
      await toggleSelfVideo();
    }
    if (_hasPublishedLocalScreenShareVideo(requireTrack: false)) {
      await toggleSelfStream(
        screenShareNotificationText: screenShareNotificationText,
      );
    }
  }

  Future<void> flipCamera() async {
    if (!isMobileVoiceCameraPlatform()) {
      return;
    }
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null || !s.isConnected) {
      return;
    }
    final VoiceState? vs = _selfConnectionVoiceState();
    if (!(vs?.selfVideo ?? false)) {
      return;
    }
    if (_togglingVideo) {
      return;
    }
    _togglingVideo = true;
    try {
      final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
      final VoiceCameraFacing nextFacing = settings.cameraFacing.switched();
      await ref
          .read(voiceSettingsProvider.notifier)
          .setCameraFacing(nextFacing);
      final VoiceMeshTransport? mesh = s.mesh;
      final Room? room = s.liveKitRoom;
      if (mesh != null) {
        await mesh.applyCameraOptions(_cameraCaptureOptions());
      } else if (room != null) {
        await _voiceSettingsApplicator().refreshCamera(
          room: room,
          settings: ref.read(voiceSettingsProvider),
          cameraEnabled: true,
        );
      }
    } finally {
      _togglingVideo = false;
    }
  }

  Future<void> toggleSelfStream({
    required String screenShareNotificationText,
    ScreenShareSource? source,
  }) async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null || !s.isConnected) {
      return;
    }
    if (_togglingScreenShare) {
      return;
    }
    final bool isSupported = ref
        .read(screenShareCapabilityProvider)
        .maybeWhen(data: (bool value) => value, orElse: () => false);
    if (!isSupported) {
      talker.warning(
        '[Voice] toggleSelfStream blocked: screen sharing is not supported '
        'on this platform/device.',
      );
      state = state.copyWith(
        errorMessage: kVoiceSessionErrorScreenShareUnsupported,
      );
      return;
    }
    final VoiceMeshTransport? mesh = s.mesh;
    if (mesh != null && Platform.isIOS) {
      state = state.copyWith(
        errorMessage: kVoiceSessionErrorP2pScreenShareUnavailable,
      );
      return;
    }
    final bool nextSelfStream = !_hasPublishedLocalScreenShareVideo(
      requireTrack: false,
    );
    if (nextSelfStream && !_canStreamInChannel()) {
      talker.warning(
        '[Voice] toggleSelfStream blocked: no stream permission in channel.',
      );
      return;
    }
    final Room? room = s.liveKitRoom;
    final LocalParticipant? lp = room?.localParticipant;
    if (mesh == null && (room == null || lp == null)) {
      return;
    }
    talker.debug('[Voice] toggleSelfStream requested: enable=$nextSelfStream');
    _clearScreenShareError();
    _togglingScreenShare = true;
    try {
      final bool hasCapturePermission = await _requestScreenCapturePermission(
        shouldEnableScreenShare: nextSelfStream,
      );
      if (!hasCapturePermission) {
        if (!macPermissions.isSupported) {
          state = state.copyWith(
            errorMessage: kVoiceSessionErrorScreenSharePermissionDenied,
          );
        }
        return;
      }
      if (nextSelfStream) {
        final bool hasBackground = await enableAndroidScreenShareBackground(
          notificationText: screenShareNotificationText,
        );
        if (!hasBackground) {
          talker.warning(
            '[Voice] Screen-share background service could not be started.',
          );
          await disableAndroidScreenShareBackground();
          state = state.copyWith(
            errorMessage: kVoiceSessionErrorScreenShareToggle,
          );
          return;
        }
        talker.debug('[Voice] Screen-share background service is running.');
      }
      var awaitingBroadcast = false;
      try {
        final VoiceSettingsApplicator applicator = _voiceSettingsApplicator();
        final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
        if (mesh != null) {
          await mesh.setScreenShare(
            nextSelfStream
                ? applicator.buildScreenShareCaptureOptions(
                    settings,
                    sourceId: source?.id,
                  )
                : null,
            target: (VideoDimensions? source) =>
                applicator.screenShareTarget(settings, source: source),
          );
        } else if (room != null && lp != null) {
          awaitingBroadcast = await applicator.setScreenShareEnabled(
            participant: lp,
            room: room,
            settings: settings,
            enabled: nextSelfStream,
            captureScreenAudio:
                nextSelfStream &&
                screenShareCapturesSystemAudio &&
                settings.shareScreenAudio,
            sourceId: source?.id,
            onBroadcastSettled: _onIosBroadcastSettled,
          );
        }
      } on Object catch (e, st) {
        talker.error(
          '[Voice] setScreenShareEnabled failed '
          '(enable=$nextSelfStream): $e',
          e,
          st,
        );
        if (nextSelfStream) {
          await disableAndroidScreenShareBackground();
          if (await _handleCaptureFailure(
            MediaPermissionBlockedKind.screen,
            e,
          )) {
            return;
          }
        }
        state = state.copyWith(errorMessage: _classifyScreenShareException(e));
        return;
      }
      if (awaitingBroadcast) {
        return;
      }
      if (!nextSelfStream) {
        await disableAndroidScreenShareBackground();
      }
      talker.debug(
        '[Voice] setScreenShareEnabled completed: enable=$nextSelfStream',
      );
      await _reconcileSelfStreamState(
        reason: nextSelfStream ? 'toggle_enable' : 'toggle_disable',
        waitForPublication: nextSelfStream,
      );
      final bool published = _hasPublishedLocalScreenShareVideo(
        requireTrack: true,
      );
      if (nextSelfStream && !published) {
        talker.warning(
          '[Voice] Screen-share track did not publish within the wait window.',
        );
        await _cancelTimedOutAndroidScreenShare(room: room, participant: lp);
        await disableAndroidScreenShareBackground();
        state = state.copyWith(
          errorMessage: kVoiceSessionErrorScreenShareToggle,
        );
        return;
      }
      ref
          .read(activeScreenShareSourceProvider.notifier)
          .set(nextSelfStream ? source : null);
      _playScreenShareSound(
        nextSelfStream ? FluxerSfxClip.streamStart : FluxerSfxClip.streamStop,
      );
    } finally {
      _togglingScreenShare = false;
    }
  }

  Future<void> changeSelfStreamSource({
    required String screenShareNotificationText,
    required ScreenShareSource source,
  }) async {
    if (!_hasPublishedLocalScreenShareVideo(requireTrack: false)) {
      await toggleSelfStream(
        screenShareNotificationText: screenShareNotificationText,
        source: source,
      );
      return;
    }
    final VoiceSessionState s = state;
    if (!s.isConnected || _togglingScreenShare) {
      return;
    }
    final VoiceMeshTransport? mesh = s.mesh;
    final Room? room = s.liveKitRoom;
    if (mesh == null && room == null) {
      return;
    }
    talker.debug('[Voice] changeSelfStreamSource requested: ${source.kind}');
    _clearScreenShareError();
    _togglingScreenShare = true;
    try {
      final VoiceSettingsApplicator applicator = _voiceSettingsApplicator();
      final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
      if (mesh != null) {
        await mesh.setScreenShare(
          applicator.buildScreenShareCaptureOptions(
            settings,
            sourceId: source.id,
          ),
          target: (VideoDimensions? dimensions) =>
              applicator.screenShareTarget(settings, source: dimensions),
        );
      } else if (room != null) {
        await applicator.refreshScreenShare(
          room: room,
          settings: settings,
          sourceId: source.id,
        );
      }
      ref.read(activeScreenShareSourceProvider.notifier).set(source);
      await _reconcileSelfStreamState(
        reason: 'change_source',
        waitForPublication: true,
      );
    } on Object catch (e, st) {
      talker.error('[Voice] changeSelfStreamSource failed: $e', e, st);
      state = state.copyWith(errorMessage: _classifyScreenShareException(e));
      await _reconcileSelfStreamState(reason: 'change_source_failed');
    } finally {
      _togglingScreenShare = false;
    }
  }

  void _playScreenShareSound(FluxerSfxClip clip) {
    unawaited(
      playFluxerSoundEffect(
        prefs: ref.read(soundPreferencesProvider),
        sfx: ref.read(fluxerSfxProvider),
        clip: clip,
      ),
    );
  }

  void _clearScreenShareError() {
    final String? error = state.errorMessage;
    if (error == kVoiceSessionErrorScreenShareToggle ||
        error == kVoiceSessionErrorScreenSharePermissionDenied ||
        error == kVoiceSessionErrorScreenShareUnsupported ||
        error == kVoiceSessionErrorP2pScreenShareUnavailable) {
      state = state.copyWith(clearError: true);
    }
  }

  Future<bool> _requestScreenCapturePermission({
    required bool shouldEnableScreenShare,
  }) async {
    if (!shouldEnableScreenShare) {
      return true;
    }
    if (macPermissions.isSupported) {
      return await ensureMacPermission(
        MacPermissionKind.screen,
        liveProbe: true,
      );
    }
    if (!Platform.isAndroid) {
      return true;
    }
    final bool hasCapturePermission = await Helper.requestCapturePermission();
    if (!hasCapturePermission) {
      talker.warning('[Voice] Screen-share capture permission denied by user.');
    }
    return hasCapturePermission;
  }

  void _onIosBroadcastSettled(Object? error) {
    if (!ref.mounted) {
      return;
    }
    if (error != null) {
      talker.warning('[Voice] iOS broadcast publish failed: $error');
      state = state.copyWith(
        errorMessage: _classifyScreenShareException(error),
      );
      return;
    }
    unawaited(_reconcileSelfStreamState(reason: 'ios_broadcast_published'));
    _playScreenShareSound(FluxerSfxClip.streamStart);
  }

  Future<void> _cancelTimedOutAndroidScreenShare({
    required Room? room,
    required LocalParticipant? participant,
  }) async {
    if (!Platform.isAndroid) {
      return;
    }
    await _disableLocalScreenShare(room: room, participant: participant);
  }

  Future<void> _disableLocalScreenShare({
    required Room? room,
    required LocalParticipant? participant,
  }) async {
    try {
      final VoiceMeshTransport? mesh = state.mesh;
      if (mesh != null) {
        await mesh.setScreenShare(null);
      } else if (room != null && participant != null) {
        await _voiceSettingsApplicator().setScreenShareEnabled(
          participant: participant,
          room: room,
          settings: ref.read(voiceSettingsProvider),
          enabled: false,
        );
      }
    } on Object catch (e) {
      talker.warning('[Voice] Disabling local screen share failed: $e');
    }
  }

  String _classifyScreenShareException(Object error) {
    final String msg = error.toString().toLowerCase();
    talker.debug('[Voice] classifying screen share exception: $msg');
    if (msg.contains('permission') && msg.contains('deni')) {
      return kVoiceSessionErrorScreenSharePermissionDenied;
    }
    if (msg.contains('mediaprojection') ||
        msg.contains('media projection') ||
        msg.contains('projection') && msg.contains('denied')) {
      return kVoiceSessionErrorScreenSharePermissionDenied;
    }
    if (msg.contains('securityexception') ||
        msg.contains('not allowed') ||
        msg.contains('user cancel') ||
        msg.contains('user denied')) {
      return kVoiceSessionErrorScreenSharePermissionDenied;
    }
    if (msg.contains('foreground') && msg.contains('service') ||
        msg.contains('background execution') ||
        msg.contains('media_projection')) {
      return kVoiceSessionErrorScreenShareToggle;
    }
    return kVoiceSessionErrorScreenShareToggle;
  }

  Future<void> _applySelfVoiceState({
    required bool selfMute,
    required bool selfDeaf,
    required bool selfVideo,
  }) async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null) {
      return;
    }
    _syncPendingSelfAudioFlags(selfMute: selfMute, selfDeaf: selfDeaf);
    final String? connectionId = s.activeConnectionId;
    final VoiceState? current = _selfConnectionVoiceState();
    final bool selfStream = current?.selfStream ?? false;
    ref
        .read(gatewayConnectionProvider)
        .updateVoiceState(
          GatewayVoiceStateUpdate(
            guildId: s.guildId,
            channelId: s.channelId,
            selfMute: selfMute,
            selfDeaf: selfDeaf,
            selfVideo: selfVideo,
            selfStream: selfStream,
            connectionId: connectionId,
            isMobile: isFluxerNativeMobileOs,
          ),
        );
    final EffectiveAudioState audio = computeEffectiveAudioState(
      selfMute: selfMute,
      selfDeaf: selfDeaf,
      serverMute: (current?.mute ?? false) || (current?.suppress ?? false),
      serverDeaf: current?.deaf ?? false,
    );
    if (_hasTransport() && state.isConnected) {
      final bool micOn = audio.micShouldPublish && _canPublishAudioInChannel();
      try {
        await _setSessionMicrophoneEnabled(enabled: micOn);
      } on Object catch (e) {
        unawaited(
          _handleCaptureFailure(MediaPermissionBlockedKind.microphone, e),
        );
        if (isTrackPublishFailure(e)) {
          talker.warning('[Voice] setMicrophoneEnabled failed: $e');
          state = state.copyWith(errorMessage: kVoiceSessionErrorMicPublish);
        } else {
          talker.error('[Voice] setMicrophoneEnabled: $e');
        }
      }
    }
    if (_hasTransport() && (state.isConnected || state.isConnecting)) {
      unawaited(
        _reconcileRemoteAudioSubscriptions(
          deaf: audio.effectiveDeaf,
          reason: 'self_voice_state',
        ),
      );
    }
  }

  Future<void> _applySelfStreamState({required bool selfStream}) async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null) {
      return;
    }
    final VoiceState? current = _selfConnectionVoiceState();
    if (current?.selfStream == selfStream) {
      return;
    }
    ref
        .read(gatewayConnectionProvider)
        .updateVoiceState(
          GatewayVoiceStateUpdate(
            guildId: s.guildId,
            channelId: s.channelId,
            selfMute: current?.selfMute ?? false,
            selfDeaf: current?.selfDeaf ?? false,
            selfVideo: current?.selfVideo ?? false,
            selfStream: selfStream,
            connectionId: s.activeConnectionId,
            isMobile: isFluxerNativeMobileOs,
          ),
        );
  }

  bool _hasPublishedLocalScreenShareVideo({required bool requireTrack}) {
    final VoiceMeshTransport? mesh = state.mesh;
    if (mesh != null) {
      return mesh.hasScreenShare;
    }
    final LocalParticipant? lp = state.liveKitRoom?.localParticipant;
    if (lp == null) {
      return false;
    }
    for (final LocalTrackPublication<LocalVideoTrack> publication
        in lp.videoTrackPublications) {
      if (!publication.isScreenShare || publication.muted) {
        continue;
      }
      if (requireTrack && publication.track == null) {
        continue;
      }
      return true;
    }
    return false;
  }

  Future<void> _waitForScreenSharePublication() async {
    if (_hasPublishedLocalScreenShareVideo(requireTrack: true)) {
      return;
    }
    final VoiceMeshTransport? mesh = state.mesh;
    final Listenable? participant = mesh != null
        ? mesh.local
        : state.liveKitRoom?.localParticipant;
    if (participant == null) {
      return;
    }
    final Completer<void> published = Completer<void>();
    void onChanged() {
      if (published.isCompleted) {
        return;
      }
      if (_hasPublishedLocalScreenShareVideo(requireTrack: true)) {
        published.complete();
      }
    }

    participant.addListener(onChanged);
    onChanged();
    try {
      await published.future.timeout(
        _kScreenSharePublicationTimeout,
        onTimeout: () {},
      );
    } finally {
      participant.removeListener(onChanged);
    }
  }

  Future<void> _reconcileSelfStreamState({
    required String reason,
    bool waitForPublication = false,
  }) async {
    if (_reconcilingSelfStream) {
      _selfStreamReconcileDirty = true;
      return;
    }
    _reconcilingSelfStream = true;
    try {
      if (waitForPublication) {
        await _waitForScreenSharePublication();
      }
      final bool actualSelfStream = _hasPublishedLocalScreenShareVideo(
        requireTrack: false,
      );
      final bool currentSelfStream =
          _selfConnectionVoiceState()?.selfStream ?? false;
      if (actualSelfStream &&
          _hasPublishedLocalScreenShareVideo(requireTrack: true)) {
        _clearScreenShareError();
      }
      if (actualSelfStream == currentSelfStream) {
        return;
      }
      if (_lastReportedSelfStream == actualSelfStream) {
        return;
      }
      talker.debug(
        '[Voice] selfStream reconcile ($reason): '
        '$currentSelfStream -> $actualSelfStream',
      );
      _lastReportedSelfStream = actualSelfStream;
      if (!actualSelfStream &&
          !_togglingScreenShare &&
          !_refreshingScreenShare &&
          !state.isReconnecting) {
        unawaited(disableAndroidScreenShareBackground());
      }
      await _applySelfStreamState(selfStream: actualSelfStream);
    } finally {
      _reconcilingSelfStream = false;
      if (_selfStreamReconcileDirty) {
        _selfStreamReconcileDirty = false;
        unawaited(_reconcileSelfStreamState(reason: reason));
      }
    }
  }

  void _handleLocalParticipantChanged() {
    if (_reconcilingSelfStream) {
      final bool published = _hasPublishedLocalScreenShareVideo(
        requireTrack: false,
      );
      if (published != _lastReportedSelfStream) {
        _selfStreamReconcileDirty = true;
      }
      return;
    }
    unawaited(_reconcileSelfStreamState(reason: 'local_participant_changed'));
  }

  void _attachLocalParticipantListener(Listenable? participant) {
    if (participant == _observedLocalParticipant) {
      return;
    }
    _detachLocalParticipantListener();
    if (participant == null) {
      return;
    }
    _observedLocalParticipant = participant;
    participant.addListener(_handleLocalParticipantChanged);
  }

  void _detachLocalParticipantListener() {
    final Listenable? participant = _observedLocalParticipant;
    if (participant == null) {
      return;
    }
    participant.removeListener(_handleLocalParticipantChanged);
    _observedLocalParticipant = null;
  }

  bool _isLatestRoomAttempt(int attempt) {
    return attempt == _connectGeneration && attempt == _boundRoomAttemptId;
  }

  void _cancelDeferredServerDisconnect() {
    _deferredServerDisconnectTimer?.cancel();
    _deferredServerDisconnectTimer = null;
    _pendingServerDisconnectConnectionId = null;
  }

  void _scheduleDeferredServerDisconnect(String connectionId) {
    _cancelDeferredServerDisconnect();
    if (!state.isConnected && !state.isConnecting) {
      return;
    }
    _pendingServerDisconnectConnectionId = connectionId;
    _deferredServerDisconnectTimer = Timer(
      _kDeferredServerDisconnectDuration,
      () {
        if (_pendingServerDisconnectConnectionId != connectionId) {
          return;
        }
        if (state.activeConnectionId != connectionId) {
          return;
        }
        if (!state.isConnected) {
          return;
        }
        talker.info(
          '[Voice] Deferred server disconnect executing '
          '(connectionId=$connectionId).',
        );
        unawaited(leaveVoice(endCall: false));
      },
    );
  }

  void _onLiveKitTransportLost({required Room room, DisconnectReason? reason}) {
    final String? channelId = state.channelId;
    final bool recover =
        voiceTransportLossAction(reason) == VoiceTransportLossAction.recover &&
        identical(state.liveKitRoom, room) &&
        state.isConnected &&
        channelId != null &&
        channelId.isNotEmpty;
    if (!recover) {
      _runVoiceAsync(
        () => leaveVoice(endCall: false),
        label: 'leave after disconnect',
      );
      return;
    }
    _runVoiceAsync(
      () => _recoverLiveKitTransport(
        room: room,
        channelId: channelId,
        reason: reason,
      ),
      label: 'recover voice transport',
    );
  }

  void _completeTransportRecoveryAttempt({required bool success}) {
    final Completer<bool>? pending = _transportRecoveryAttempt;
    _transportRecoveryAttempt = null;
    if (pending != null && !pending.isCompleted) {
      pending.complete(success);
    }
  }

  void _clearE2eeSyncCache() {
    _lastSyncedE2eeRoom = null;
    _lastSyncedE2eeEnabled = null;
  }

  Future<void> _resetRecoveryConnectAttempt({required String reason}) async {
    _cancelLiveKitConnectWatchdog();
    _detachMediaDeviceChangeListener();
    _detachRoomEventsListener();
    _detachLocalParticipantListener();
    final Room? room = _managedLiveKitRoom ?? state.liveKitRoom;
    _managedLiveKitRoom = null;
    _clearE2eeSyncCache();
    state = state.copyWith(
      isConnecting: true,
      isConnected: false,
      isReconnecting: true,
      clearRoom: true,
      clearE2eeKey: true,
      clearActiveConnectionId: true,
    );
    _completeTransportRecoveryAttempt(success: false);
    if (room != null) {
      await waitForVoiceMediaWidgetsToRelease();
      await drainVoiceMediaHandoffs(ref);
      await _disconnectAndDisposeRoom(room, reason: reason);
    }
  }

  Future<void> _recoverLiveKitTransport({
    required Room room,
    required String channelId,
    DisconnectReason? reason,
  }) async {
    final String? guildId = _normalizeVoiceGuildId(state.guildId);
    final VoiceState? self = _selfConnectionVoiceState();
    final bool selfMute = self?.selfMute ?? _pendingSelfMute;
    final bool selfDeaf = self?.selfDeaf ?? _pendingSelfDeaf;
    final int recovery = ++_connectGeneration;
    _transportRecoveryGeneration = recovery;
    logVoiceLifecycle(
      'transport_recovery_start',
      connectGeneration: recovery,
      channelId: channelId,
      connectionId: state.activeConnectionId,
      reason: reason?.name ?? 'unknown',
    );
    _cancelConnectWatchdog();
    _cancelLiveKitConnectWatchdog();
    _cancelDeferredServerDisconnect();
    _startWithVideoAfterConnect = self?.selfVideo ?? false;
    _syncPendingSelfAudioFlags(selfMute: selfMute, selfDeaf: selfDeaf);
    _expectedGuildId = guildId;
    _expectedChannelId = channelId;
    await _resetRecoveryConnectAttempt(reason: 'transport_lost');
    bool isCurrent() =>
        ref.mounted &&
        _connectGeneration == recovery &&
        _transportRecoveryGeneration == recovery;
    for (final Duration delay in kVoiceTransportRecoveryDelays) {
      await Future<void>.delayed(delay);
      if (!isCurrent()) {
        return;
      }
      final GatewayConnection gateway = ref.read(gatewayConnectionProvider);
      if (gateway.state != GatewayState.connected) {
        continue;
      }
      final Completer<bool> attempt = Completer<bool>();
      _transportRecoveryAttempt = attempt;
      _expectedGuildId = guildId;
      _expectedChannelId = channelId;
      final bool sent = gateway.updateVoiceState(
        GatewayVoiceStateUpdate(
          guildId: guildId,
          channelId: channelId,
          selfMute: _pendingSelfMute,
          selfDeaf: _pendingSelfDeaf,
          selfVideo: false,
          selfStream: false,
          isMobile: isFluxerNativeMobileOs,
        ),
      );
      if (!sent) {
        _completeTransportRecoveryAttempt(success: false);
        continue;
      }
      talker.info(
        '[Voice] Rejoining voice after transport loss '
        '(channelId=$channelId, generation=$recovery).',
      );
      bool recovered = await attempt.future.timeout(
        kVoiceTransportRecoveryAttemptTimeout,
        onTimeout: () => false,
      );
      if (!recovered &&
          isCurrent() &&
          _connectLiveKitInFlight != null &&
          !attempt.isCompleted) {
        recovered = await attempt.future.timeout(
          _kLiveKitConnectWatchdogDuration,
          onTimeout: () => false,
        );
      }
      if (recovered) {
        return;
      }
      if (!isCurrent()) {
        return;
      }
      if (_connectLiveKitInFlight != null || state.liveKitRoom != null) {
        await _resetRecoveryConnectAttempt(reason: 'transport_recovery_retry');
      }
    }
    if (!isCurrent()) {
      return;
    }
    _transportRecoveryGeneration = null;
    talker.warning(
      '[Voice] Voice transport recovery gave up (channelId=$channelId).',
    );
    await leaveVoice(endCall: false);
    state = state.copyWith(errorMessage: kVoiceSessionErrorTransportFailed);
  }

  Future<void> _onLiveKitRoomConnected({
    required Room room,
    required int attempt,
    required String resolvedChannelId,
    required String? resolvedGuildId,
    required String connectionId,
  }) async {
    if (!_isLatestRoomAttempt(attempt)) {
      return;
    }
    if (_handledRoomConnectedAttempt == attempt) {
      unawaited(
        _reconcileLocalAudioPublish(reason: 'room_connected_duplicate'),
      );
      return;
    }
    _handledRoomConnectedAttempt = attempt;
    _intentionalLiveKitTeardown = false;
    logVoiceLifecycle(
      'livekit_room_connected',
      connectGeneration: attempt,
      channelId: resolvedChannelId,
      connectionId: connectionId,
      connectionState: room.connectionState.name,
    );
    _cancelLiveKitConnectWatchdog();
    _onTransportConnected(
      attempt: attempt,
      resolvedChannelId: resolvedChannelId,
      resolvedGuildId: resolvedGuildId,
      connectionId: connectionId,
      localParticipant: room.localParticipant,
    );
  }

  void _onTransportConnected({
    required int attempt,
    required String resolvedChannelId,
    required String? resolvedGuildId,
    required String connectionId,
    required Listenable? localParticipant,
  }) {
    if (_transportRecoveryGeneration != null) {
      logVoiceLifecycle(
        'transport_recovered',
        connectGeneration: attempt,
        channelId: resolvedChannelId,
        connectionId: connectionId,
      );
      _transportRecoveryGeneration = null;
    }
    _completeTransportRecoveryAttempt(success: true);
    _lastSelfAudioKey = null;
    _lastCanPublishAudio = null;
    _attachLocalParticipantListener(localParticipant);
    state = state.copyWith(
      isConnecting: false,
      isConnected: true,
      isReconnecting: false,
      channelId: resolvedChannelId,
      guildId: resolvedGuildId,
      activeConnectionId: connectionId,
      clearError: true,
    );
    _refreshChannelPermissionsSnapshot();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (ref.read(stageStartDraftStateProvider).silencesVoice) {
        return;
      }
      unawaited(
        playFluxerSoundEffect(
          prefs: ref.read(soundPreferencesProvider),
          sfx: ref.read(fluxerSfxProvider),
          clip: FluxerSfxClip.userJoin,
        ),
      );
    });
    if (_pendingRingAfterConnect) {
      unawaited(
        _ringAfterConnect(resolvedChannelId, silently: _pendingRingSilently),
      );
      _pendingRingAfterConnect = false;
      _pendingRingSilently = false;
    }
    _joinTiming?.mark('connected');
    unawaited(_reconcileRemoteAudioForSelfConnection(reason: 'room_connected'));
    _attachMediaDeviceChangeListener();
    _runVoiceAsync(() => _startCallAudio(attempt), label: 'start call audio');
  }

  Future<void> _startCallAudio(int attempt) async {
    await _applyVoiceOutputRouting(ref.read(voiceSettingsProvider));
    if (!ref.mounted || !_isLatestRoomAttempt(attempt) || !state.isConnected) {
      return;
    }
    await _ensureLocalMicrophone(reason: 'room_connected', attempt: attempt);
    if (Platform.isAndroid && ref.mounted && _isLatestRoomAttempt(attempt)) {
      await refreshNativeVoiceOutputRoute();
    }
  }

  void _attachMediaDeviceChangeListener() {
    if (_mediaDeviceChangeSubscription != null) {
      return;
    }
    if (Platform.isIOS) {
      unawaited(ref.read(voiceIosNativeRouteSyncProvider.notifier).refresh());
    }
    if (Platform.isAndroid) {
      unawaited(_seedKnownOutputRoutes());
      _mediaDeviceChangeSubscription = nativeVoiceAudioSessionEvents().listen((
        VoiceAudioSessionEvent event,
      ) {
        if (event.micSilenced) {
          talker.warning('[Voice] Android silenced the microphone');
        }
        if (event.devicesChanged) {
          _scheduleAudioRouteRecovery(const <MediaDevice>[]);
        }
      });
      return;
    }
    _mediaDeviceChangeSubscription = Hardware.instance.onDeviceChange.stream
        .listen(_scheduleAudioRouteRecovery);
  }

  Future<void> _seedKnownOutputRoutes() async {
    final Set<VoiceOutputRoute> routes = await readAvailableVoiceOutputRoutes();
    final List<VoiceOutputDevice> devices = await readVoiceOutputDevices();
    if (_mediaDeviceChangeSubscription != null) {
      _lastKnownOutputRoutes ??= routes;
      _lastKnownOutputDeviceIdsOnPhone ??= voiceOutputDeviceIds(devices);
    }
  }

  void _detachMediaDeviceChangeListener() {
    _audioRouteRecoveryTimer?.cancel();
    _audioRouteRecoveryTimer = null;
    _pendingRecoveryInputIds = null;
    _pendingRecoveryOutputIds = null;
    _lastKnownInputDeviceIds = null;
    _lastKnownOutputDeviceIds = null;
    _lastKnownOutputRoutes = null;
    _lastKnownOutputDeviceIdsOnPhone = null;
    _isRecoveringAudioRoute = false;
    unawaited(_mediaDeviceChangeSubscription?.cancel());
    _mediaDeviceChangeSubscription = null;
  }

  Set<String> _audioInputDeviceIds(List<MediaDevice> devices) {
    return devices
        .where((MediaDevice device) => device.kind == 'audioinput')
        .map((MediaDevice device) => device.deviceId)
        .toSet();
  }

  Set<String> _audioOutputDeviceIds(List<MediaDevice> devices) {
    return devices
        .where((MediaDevice device) => device.kind == 'audiooutput')
        .map((MediaDevice device) => device.deviceId)
        .toSet();
  }

  void _scheduleAudioRouteRecovery(List<MediaDevice> devices) {
    _pendingRecoveryInputIds = _audioInputDeviceIds(devices);
    _pendingRecoveryOutputIds = _audioOutputDeviceIds(devices);
    _audioRouteRecoveryTimer?.cancel();
    _audioRouteRecoveryTimer = Timer(kVoiceAudioRouteRecoveryDebounce, () {
      final Set<String>? inputIds = _pendingRecoveryInputIds;
      final Set<String>? outputIds = _pendingRecoveryOutputIds;
      _pendingRecoveryInputIds = null;
      _pendingRecoveryOutputIds = null;
      if (inputIds != null && outputIds != null) {
        unawaited(
          _recoverAudioAfterDeviceChange(
            inputIds: inputIds,
            outputIds: outputIds,
          ),
        );
      }
    });
  }

  Future<void> _recoverAudioAfterDeviceChange({
    required Set<String> inputIds,
    required Set<String> outputIds,
  }) async {
    if (_isRecoveringAudioRoute) {
      _audioRouteRecoveryTimer?.cancel();
      _audioRouteRecoveryTimer = Timer(kVoiceAudioRouteRecoveryDebounce, () {
        unawaited(
          _recoverAudioAfterDeviceChange(
            inputIds: inputIds,
            outputIds: outputIds,
          ),
        );
      });
      return;
    }
    final Room? room = state.liveKitRoom;
    final VoiceMeshTransport? mesh = state.mesh;
    if (!shouldRecoverVoiceAudioOnDeviceChange(
      isConnected: state.isConnected,
      hasLiveKitRoom: _hasTransport(),
    )) {
      return;
    }

    final bool inputChanged = didAudioInputDeviceIdsChange(
      previous: _lastKnownInputDeviceIds,
      current: inputIds,
    );
    final bool outputChanged = didAudioOutputDeviceIdsChange(
      previous: _lastKnownOutputDeviceIds,
      current: outputIds,
    );
    _lastKnownInputDeviceIds = inputIds;
    _lastKnownOutputDeviceIds = outputIds;

    bool outputRoutesChanged = false;
    if (Platform.isAndroid) {
      final Set<VoiceOutputRoute> routes =
          await readAvailableVoiceOutputRoutes();
      final List<VoiceOutputDevice> devices = await readVoiceOutputDevices();
      if (!ref.mounted || _mediaDeviceChangeSubscription == null) {
        return;
      }
      final Set<VoiceOutputRoute>? previousRoutes = _lastKnownOutputRoutes;
      final Set<int>? previousDeviceIds = _lastKnownOutputDeviceIdsOnPhone;
      outputRoutesChanged =
          previousRoutes != null && !setEquals(previousRoutes, routes);
      final VoiceOutputDevice? connected =
          newlyConnectedExternalVoiceOutputDevice(
            previousIds: previousDeviceIds,
            devices: devices,
          );
      final VoiceSettings settingsNotifier = ref.read(
        voiceSettingsProvider.notifier,
      );
      final VoiceSettingsState currentSettings = ref.read(
        voiceSettingsProvider,
      );
      if (connected != null && routes.contains(connected.route)) {
        await settingsNotifier.selectOutputDevice(connected);
      } else if (didConnectExternalVoiceOutputRoute(
            previous: previousRoutes,
            current: routes,
          ) ||
          isVoiceOutputOverrideGone(
            overrideRoute: currentSettings.outputRouteOverride,
            overrideDeviceId: currentSettings.outputDeviceOverride,
            routes: routes,
            devices: devices,
          )) {
        settingsNotifier.clearOutputRouteOverride();
      }
      _lastKnownOutputRoutes = routes;
      _lastKnownOutputDeviceIdsOnPhone = voiceOutputDeviceIds(devices);
    }

    if (!inputChanged && !outputChanged && !outputRoutesChanged) {
      return;
    }

    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    final VoiceSettingsApplicator applicator = _voiceSettingsApplicator();
    final bool isAndroid = Platform.isAndroid;
    final bool isIos = Platform.isIOS;
    final bool isMobile = isAndroid || isIos;
    final bool isDesktop = !isMobile;

    _isRecoveringAudioRoute = true;
    try {
      if (shouldReapplyDesktopAudioOutputOnDeviceChange(
        isDesktop: isDesktop,
        outputChanged: outputChanged,
        configuredOutputDeviceId: settings.outputDeviceId,
        availableOutputDeviceIds: outputIds,
      )) {
        await _runAudioRouteRecoveryStep(
          'applyDesktopAudioOutput',
          () => _applyAudioOutputDevice(settings.outputDeviceId),
        );
      } else if (shouldClearMissingDesktopOutputDevice(
        isDesktop: isDesktop,
        outputChanged: outputChanged,
        configuredOutputDeviceId: settings.outputDeviceId,
        availableOutputDeviceIds: outputIds,
      )) {
        await _runAudioRouteRecoveryStep('clearDesktopAudioOutput', () async {
          await ref
              .read(voiceSettingsProvider.notifier)
              .setOutputDeviceId(kDefaultVoiceDeviceId);
        });
      }
      if (inputChanged &&
          shouldRefreshMicrophoneOnAudioRouteChange(
            isIos: isIos,
            isAndroid: isAndroid,
            isForeground: ref.read(appUiForegroundProvider),
            configuredInputDeviceId: settings.inputDeviceId,
            availableInputDeviceIds: inputIds,
          ) &&
          _shouldPublishMicrophone()) {
        await _runAudioRouteRecoveryStep('refreshMicrophone', () async {
          if (mesh != null) {
            await mesh.refreshMicrophone(
              options: applicator.buildAudioCaptureOptions(settings),
              inputGain: inputVoiceVolumePercentToGain(settings.inputVolume),
            );
          } else if (room != null) {
            await applicator.refreshMicrophoneAfterRouteChange(
              room: room,
              settings: settings,
              channelBitrate: await _currentChannelBitrate(),
            );
          }
        });
      }
    } finally {
      _isRecoveringAudioRoute = false;
    }
  }

  Future<void> _runAudioRouteRecoveryStep(
    String step,
    Future<void> Function() action,
  ) async {
    try {
      await action();
    } on Object catch (error) {
      talker.warning('[Voice] audio route recovery $step failed: $error');
    }
  }

  bool _shouldPublishMicrophone() {
    final EffectiveAudioState audio = _effectiveAudioStateForSelfConnection();
    return audio.micShouldPublish && _canPublishAudioInChannel();
  }

  Future<int> _currentChannelBitrate() {
    return _bitrateForChannel(state.channelId ?? _expectedChannelId);
  }

  Future<int> _bitrateForChannel(String? channelId) async {
    final db.FluxerDatabase database = ref.read(fluxerDatabaseProvider);
    final db.Channel? row = channelId == null || channelId.isEmpty
        ? null
        : await database.channelDao.getChannelById(channelId);
    final String? guildId = row?.guildId;
    final db.Server? server = guildId == null || guildId.isEmpty
        ? null
        : await database.guildDao.getServerById(guildId);
    final int bitrate = resolveVoiceChannelAudioBitrateBps(
      row?.bitrate,
      server == null
          ? null
          : (jsonDecode(server.featuresJson) as List<dynamic>).cast<String>(),
    );
    _lastChannelBitrate = bitrate;
    return bitrate;
  }

  Future<void> handleChannelUpdated(String channelId) async {
    if (!state.isConnected || state.channelId != channelId) {
      return;
    }
    final int? previous = _lastChannelBitrate;
    final int next = await _bitrateForChannel(channelId);
    if (!ref.mounted ||
        previous == next ||
        !state.isConnected ||
        state.channelId != channelId ||
        !_shouldPublishMicrophone()) {
      return;
    }
    if (state.mesh != null) {
      await _setSessionMicrophoneEnabled(enabled: true);
      return;
    }
    final Room? room = state.liveKitRoom;
    if (room == null) {
      return;
    }
    await _voiceSettingsApplicator().refreshMicrophone(
      room: room,
      settings: ref.read(voiceSettingsProvider),
      microphoneEnabled: true,
      channelBitrate: next,
    );
  }

  void handleChannelDeleted(String channelId) {
    if (!state.isInVoice || state.channelId != channelId) {
      return;
    }
    talker.info('[Voice] Leaving voice: channel was deleted ($channelId).');
    unawaited(leaveVoice(endCall: false));
  }

  Future<void> _setSessionMicrophoneEnabled({required bool enabled}) async {
    if (_shouldDeferWebRtcMediaWork('microphone_publish')) {
      return;
    }
    if (enabled) {
      await _prepareNoiseFilter();
      if (!ref.mounted) {
        return;
      }
    }
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    final VoiceSettingsApplicator applicator = _voiceSettingsApplicator();
    final VoiceMeshTransport? mesh = state.mesh;
    if (mesh != null) {
      final int channelBitrate = await _currentChannelBitrate();
      mesh.setMicrophoneGate(open: ref.read(voiceMicrophoneGateOpenProvider));
      await mesh.setMicrophoneEnabled(
        enabled: enabled,
        options: applicator.buildAudioCaptureOptions(settings),
        inputGain: inputVoiceVolumePercentToGain(settings.inputVolume),
        maxBitrate: channelBitrate,
      );
      return;
    }
    final Room? room = state.liveKitRoom;
    if (room == null) {
      return;
    }
    await applicator.setMicrophoneEnabled(
      room: room,
      settings: settings,
      enabled: enabled,
      channelBitrate: await _currentChannelBitrate(),
    );
    if (enabled) {
      _applyMicrophoneGate(open: ref.read(voiceMicrophoneGateOpenProvider));
    }
  }

  Future<void> _prepareNoiseFilter() =>
      ref.read(voiceNoiseFilterProvider.notifier).prepareCapture();

  void _applyMicrophoneGate({required bool open}) {
    final VoiceMeshTransport? mesh = state.mesh;
    if (mesh != null) {
      mesh.setMicrophoneGate(open: open);
      return;
    }
    final LocalTrackPublication? publication = state
        .liveKitRoom
        ?.localParticipant
        ?.getTrackPublicationBySource(TrackSource.microphone);
    final LocalTrack? track = publication?.track;
    if (track == null) {
      return;
    }
    track.mediaStreamTrack.enabled = open;
  }

  Future<void> _applyVoiceOutputRouting(VoiceSettingsState settings) async {
    final VoiceSettingsApplicator applicator = _voiceSettingsApplicator();
    await applicator.applySpeakerOutput(settings: settings);
    await _applyAudioOutputDevice(settings.outputDeviceId);
  }

  Future<void> _applyAudioOutputDevice(String outputDeviceId) async {
    if (Platform.isAndroid ||
        outputDeviceId == kDefaultVoiceDeviceId ||
        outputDeviceId.isEmpty) {
      return;
    }
    try {
      await Helper.selectAudioOutput(outputDeviceId);
    } on Object {
      return;
    }
  }

  Future<void> _onVoiceSettingsChanged(
    VoiceSettingsState? previous,
    VoiceSettingsState next,
  ) async {
    if (!state.isInVoice) {
      return;
    }
    final ResolvedVoiceProcessing? previousProcessing = previous == null
        ? null
        : _voiceSettingsApplicator().resolveProcessing(previous);
    final bool processingChanged =
        previous == null ||
        previous.voiceProcessingMode != next.voiceProcessingMode ||
        previous.noiseSuppressionBackend != next.noiseSuppressionBackend;
    if (processingChanged) {
      await _prepareNoiseFilter();
      if (!ref.mounted || !state.isInVoice) {
        return;
      }
    }
    final VoiceSettingsApplicator applicator = _voiceSettingsApplicator();
    final bool outputRoutingChanged =
        previous == null ||
        previous.outputDeviceId != next.outputDeviceId ||
        ((previous.outputRoute != next.outputRoute ||
                previous.outputRouteOverride != next.outputRouteOverride ||
                previous.outputDeviceOverride != next.outputDeviceOverride) &&
            !Platform.isIOS);
    if (outputRoutingChanged) {
      await _applyVoiceOutputRouting(next);
    }
    final Room? room = state.liveKitRoom;
    final VoiceMeshTransport? mesh = state.mesh;
    if ((room == null && mesh == null) || !state.isConnected) {
      return;
    }
    final bool audioChanged =
        previous == null ||
        previousProcessing == null ||
        voiceCaptureRestartRequired(
          previousSettings: previous,
          previous: previousProcessing,
          nextSettings: next,
          next: applicator.resolveProcessing(next),
        );
    final bool inputVolumeChanged =
        previous == null || previous.inputVolume != next.inputVolume;
    final bool cameraChanged =
        previous == null ||
        previous.videoDeviceId != next.videoDeviceId ||
        previous.cameraFacing != next.cameraFacing ||
        previous.cameraResolution != next.cameraResolution;
    final bool screenShareQualityChanged =
        previous != null &&
        (previous.streamingMode != next.streamingMode ||
            previous.screenshareResolution != next.screenshareResolution ||
            previous.videoFrameRate != next.videoFrameRate ||
            previous.screenShareBitrate != next.screenShareBitrate);
    if (mesh != null) {
      await _applyMeshSettingsChange(
        mesh,
        next,
        audioChanged: audioChanged,
        inputVolumeChanged: inputVolumeChanged,
        cameraChanged: cameraChanged,
        screenShareQualityChanged: screenShareQualityChanged,
      );
    } else if (room != null) {
      if (audioChanged) {
        final VoiceState? vs = _selfConnectionVoiceState();
        final bool micEnabled =
            !(vs?.selfMute ?? false) && !(vs?.selfDeaf ?? false);
        await applicator.refreshMicrophone(
          room: room,
          settings: next,
          microphoneEnabled: micEnabled,
          channelBitrate: await _currentChannelBitrate(),
        );
      } else if (inputVolumeChanged) {
        final LocalParticipant? participant = room.localParticipant;
        if (participant != null) {
          await applicator.applyInputVolumeToMicrophone(
            participant: participant,
            inputVolumePercent: next.inputVolume,
          );
        }
      }
      if (cameraChanged) {
        final VoiceState? vs = _selfConnectionVoiceState();
        await applicator.refreshCamera(
          room: room,
          settings: next,
          cameraEnabled: vs?.selfVideo ?? false,
        );
      }
      final bool screenShareCodecChanged =
          previous == null ||
          previous.preferredScreenShareCodec !=
              next.preferredScreenShareCodec ||
          previous.screenShareAv1OptIn != next.screenShareAv1OptIn ||
          previous.screenShareHevcOptIn != next.screenShareHevcOptIn;
      final bool sharing = _hasPublishedLocalScreenShareVideo(
        requireTrack: false,
      );
      if (screenShareCodecChanged && sharing) {
        _refreshingScreenShare = true;
        try {
          await applicator.refreshScreenShare(room: room, settings: next);
        } finally {
          _refreshingScreenShare = false;
        }
      } else if (screenShareQualityChanged && sharing) {
        _refreshingScreenShare = true;
        try {
          await applicator.applyLiveScreenShareSettings(
            room: room,
            settings: next,
          );
        } finally {
          _refreshingScreenShare = false;
        }
      }
    }
    final bool participantVolumesChanged =
        previous == null ||
        previous.participantVolumes != next.participantVolumes;
    final bool participantLocalMutesChanged =
        previous == null ||
        previous.participantLocalMutes != next.participantLocalMutes;
    final bool outputVolumeChanged =
        previous == null || previous.outputVolume != next.outputVolume;
    if (participantVolumesChanged ||
        participantLocalMutesChanged ||
        outputVolumeChanged) {
      await applyAllParticipantVolumes();
    }
  }

  Future<void> _applyMeshSettingsChange(
    VoiceMeshTransport mesh,
    VoiceSettingsState next, {
    required bool audioChanged,
    required bool inputVolumeChanged,
    required bool cameraChanged,
    required bool screenShareQualityChanged,
  }) async {
    final VoiceSettingsApplicator applicator = _voiceSettingsApplicator();
    final double inputGain = inputVoiceVolumePercentToGain(next.inputVolume);
    if (audioChanged) {
      await mesh.refreshMicrophone(
        options: applicator.buildAudioCaptureOptions(next),
        inputGain: inputGain,
      );
    } else if (inputVolumeChanged) {
      await mesh.applyInputGain(inputGain);
    }
    if (cameraChanged) {
      await mesh.applyCameraOptions(applicator.buildCameraCaptureOptions(next));
    }
    if (screenShareQualityChanged) {
      await mesh.applyScreenShareTarget(
        options: applicator.buildScreenShareCaptureOptions(next),
        target: (VideoDimensions? source) =>
            applicator.screenShareTarget(next, source: source),
      );
    }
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
    );
  }

  Future<void> applyAllParticipantVolumes() async {
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    await applyAllParticipantVolumesToMedia(
      media: state.media,
      participantVolumes: settings.participantVolumes,
      participantLocalMutes: _effectiveLocalMutes(settings),
      outputVolumePercent: settings.outputVolume,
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
    if (publication.source != TrackSource.microphone) {
      return;
    }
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
        locallyMuted: _effectiveLocalMutes(settings)[userId] ?? false,
      );
    } on Object catch (error) {
      talker.warning('[Voice] Failed to apply participant volume: $error');
    }
  }

  CameraCaptureOptions _cameraCaptureOptions() {
    return _voiceSettingsApplicator().buildCameraCaptureOptions(
      ref.read(voiceSettingsProvider),
    );
  }

  Future<void> _subscribeRemotePublicationIfNeeded(
    RemoteTrackPublication publication,
  ) async {
    if (publication.source != TrackSource.microphone) {
      return;
    }
    if (_shouldDeferWebRtcMediaWork('remote_audio_subscribe')) {
      return;
    }
    if (_effectiveAudioStateForSelfConnection().effectiveDeaf) {
      return;
    }
    try {
      await publication.subscribe();
      _joinTiming?.markOnce('first_remote_audio');
      await _applyParticipantVolumeForPublication(publication);
    } on Object catch (e) {
      talker.warning('[Voice] Failed to subscribe remote track: $e');
    }
  }

  Future<void> _reconcileRemoteAudioSubscriptions({
    required bool deaf,
    required String reason,
  }) async {
    if (!_hasTransport()) {
      return;
    }
    if (!state.isConnected && !state.isConnecting) {
      return;
    }
    if (_shouldDeferWebRtcMediaWork('reconcile_remote_audio')) {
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

  Future<void> _ensureLocalMicrophone({
    required String reason,
    required int attempt,
  }) async {
    if (!_isLatestRoomAttempt(attempt) || !state.isConnected) {
      return;
    }
    if (_ensuringMicrophone) {
      return;
    }
    _ensuringMicrophone = true;
    try {
      await _reconcileLocalAudioPublish(reason: reason, attempt: attempt);
    } finally {
      _ensuringMicrophone = false;
    }
  }

  Future<void> _reconcileLocalAudioPublish({
    required String reason,
    int? attempt,
  }) {
    final Future<void>? inFlight = _localAudioReconcileInFlight;
    if (inFlight != null) {
      _localAudioReconcileRerun = (reason: reason, attempt: attempt);
      return inFlight;
    }
    final Future<void> run = _runLocalAudioReconcileLoop(
      reason: reason,
      attempt: attempt,
    );
    _localAudioReconcileInFlight = run;
    return run.whenComplete(() {
      if (identical(_localAudioReconcileInFlight, run)) {
        _localAudioReconcileInFlight = null;
      }
    });
  }

  Future<void> _runLocalAudioReconcileLoop({
    required String reason,
    int? attempt,
  }) async {
    String nextReason = reason;
    int? nextAttempt = attempt;
    while (true) {
      _localAudioReconcileRerun = null;
      try {
        await _reconcileLocalAudioPublishOnce(
          reason: nextReason,
          attempt: nextAttempt,
        );
      } on Object catch (error, stackTrace) {
        if (isTransientNetworkError(error)) {
          talker.debug(
            '[Voice] Reconcile audio ($nextReason) failed: $error',
            error,
            stackTrace,
          );
        } else {
          talker.warning(
            '[Voice] Reconcile audio ($nextReason) failed: $error',
            error,
            stackTrace,
          );
        }
      }
      final ({String reason, int? attempt})? rerun = _localAudioReconcileRerun;
      _localAudioReconcileRerun = null;
      if (rerun == null || !ref.mounted) {
        return;
      }
      nextReason = rerun.reason;
      nextAttempt = rerun.attempt;
    }
  }

  void _clearMicPublishFailure() {
    _micPublishFailureRetryTimer?.cancel();
    _micPublishFailureRetryTimer = null;
    _micPublishFailureRetryCount = 0;
    if (state.errorMessage == kVoiceSessionErrorMicPublish) {
      state = state.copyWith(clearError: true);
    }
  }

  void _scheduleMicPublishFailureRetry() {
    _micPublishFailureRetryTimer?.cancel();
    final int generation = _connectGeneration;
    final Duration delay =
        _kMicPublishFailureRetryDelays[_micPublishFailureRetryCount.clamp(
          0,
          _kMicPublishFailureRetryDelays.length - 1,
        )];
    _micPublishFailureRetryCount++;
    _micPublishFailureRetryTimer = Timer(delay, () {
      _micPublishFailureRetryTimer = null;
      if (!ref.mounted || generation != _connectGeneration) {
        return;
      }
      unawaited(
        _reconcileLocalAudioPublish(
          reason: 'mic_publish_retry',
          attempt: generation,
        ),
      );
    });
  }

  Future<void> _reconcileLocalAudioPublishOnce({
    required String reason,
    int? attempt,
  }) async {
    if (!state.isConnected || !_isTransportConnected()) {
      return;
    }
    if (attempt != null && !_isLatestRoomAttempt(attempt)) {
      return;
    }
    if (!_canPublishAudioInChannel()) {
      _clearMicPublishFailure();
      await _setSessionMicrophoneEnabled(enabled: false);
      final VoiceState? vs = _selfConnectionVoiceState();
      if (vs != null && !vs.selfMute) {
        await _applySelfVoiceState(
          selfMute: true,
          selfDeaf: vs.selfDeaf,
          selfVideo: vs.selfVideo,
        );
      }
      return;
    }
    final EffectiveAudioState audio = _effectiveAudioStateForSelfConnection();
    talker.debug(
      '[Voice] Reconcile audio ($reason): micShouldPublish=${audio.micShouldPublish} '
      'effectiveMute=${audio.effectiveMute}',
    );
    if (!audio.micShouldPublish) {
      _clearMicPublishFailure();
      await _setSessionMicrophoneEnabled(enabled: false);
      return;
    }
    Object? lastError;
    for (int i = 0; i <= _kMicPublishRetryDelays.length; i++) {
      if (attempt != null && !_isLatestRoomAttempt(attempt)) {
        return;
      }
      try {
        await _setSessionMicrophoneEnabled(enabled: true);
        _clearMicPublishFailure();
        return;
      } on Object catch (e) {
        lastError = e;
        if (!isTrackPublishFailure(e)) {
          unawaited(
            _handleCaptureFailure(MediaPermissionBlockedKind.microphone, e),
          );
          rethrow;
        }
        if (i < _kMicPublishRetryDelays.length) {
          talker.warning(
            '[Voice] Mic publish retry ${i + 1} after failure: $e',
          );
          await Future<void>.delayed(_kMicPublishRetryDelays[i]);
        }
      }
    }
    talker.warning(
      '[Voice] Microphone publish failed (retrying later): $lastError',
    );
    try {
      await _setSessionMicrophoneEnabled(enabled: false);
    } on Object catch (error) {
      talker.debug('[Voice] Failed to release mic after publish error: $error');
    }
    state = state.copyWith(errorMessage: kVoiceSessionErrorMicPublish);
    _scheduleMicPublishFailureRetry();
  }

  bool _isInStageChannel() => ref
      .read(stageChannelIndexProvider(readAccountUserId(ref)))
      .isStage(state.channelId);

  bool _canPublishAudioInChannel() {
    final String? channelId = state.channelId;
    final String? guildId = state.guildId;
    if (channelId == null) {
      return true;
    }
    if (guildId == null) {
      return true;
    }
    if (ref
        .read(stageChannelIndexProvider(readAccountUserId(ref)))
        .isStage(channelId)) {
      return isStageSpeakerState(_selfConnectionVoiceState());
    }
    final int? bits = _channelPermissionBits(channelId);
    if (bits == null) {
      return true;
    }
    return hasPermission(bits, Permission.speak);
  }

  int? _channelPermissionBits(String channelId) => ref
      .read(channelPermissionCacheProvider(readAccountUserId(ref)).notifier)
      .getChannelBits(channelId);

  bool _canStreamInChannel() {
    final String? channelId = state.channelId;
    final String? guildId = state.guildId;
    if (channelId == null || guildId == null) {
      return true;
    }
    final bool isStage = _isInStageChannel();
    return resolveSelfCanStream(
      isStage: isStage,
      permissionBits: _channelPermissionBits(channelId),
      stageSpeaker: isStage && isStageSpeakerState(_selfConnectionVoiceState()),
      stageVideoAllowed:
          !isStage || ref.read(stageVideoAllowedProvider(guildId, channelId)),
    );
  }

  bool _hasLocalScreenShareCapture() {
    final VoiceMeshTransport? mesh = state.mesh;
    if (mesh != null) {
      return mesh.hasScreenShare;
    }
    return state.liveKitRoom?.localParticipant?.getTrackPublicationBySource(
          TrackSource.screenShareVideo,
        ) !=
        null;
  }

  bool _hasLocalCameraCapture() {
    final VoiceMeshTransport? mesh = state.mesh;
    if (mesh != null) {
      return mesh.local.hasCamera;
    }
    return state.liveKitRoom?.localParticipant?.getTrackPublicationBySource(
          TrackSource.camera,
        ) !=
        null;
  }

  Future<void> _enforceStreamPermission({required String reason}) async {
    final String? channelId = state.channelId;
    if (!state.isConnected ||
        channelId == null ||
        _channelPermissionBits(channelId) == null ||
        _canStreamInChannel()) {
      return;
    }
    if (!_togglingScreenShare && _hasLocalScreenShareCapture()) {
      talker.info(
        '[Voice] Stopping screen share without permission ($reason).',
      );
      _togglingScreenShare = true;
      try {
        await _disableLocalScreenShare(
          room: state.liveKitRoom,
          participant: state.liveKitRoom?.localParticipant,
        );
        await disableAndroidScreenShareBackground();
        ref.read(activeScreenShareSourceProvider.notifier).set(null);
      } finally {
        _togglingScreenShare = false;
      }
      await _reconcileSelfStreamState(reason: 'stream_permission_lost');
    }
    if (!_togglingVideo && _hasLocalCameraCapture()) {
      talker.info('[Voice] Stopping camera without permission ($reason).');
      _togglingVideo = true;
      try {
        await _setSessionCameraEnabled(enabled: false);
        final VoiceState? vs = _selfConnectionVoiceState();
        await _applySelfVoiceState(
          selfMute: vs?.selfMute ?? false,
          selfDeaf: vs?.selfDeaf ?? false,
          selfVideo: false,
        );
      } on Object catch (e) {
        talker.warning('[Voice] Stopping camera without permission failed: $e');
      } finally {
        _togglingVideo = false;
      }
    }
  }

  Future<void> _onChannelPermissionsChanged() async {
    if (!state.isConnected || state.channelId == null) {
      return;
    }
    _refreshChannelPermissionsSnapshot();
    await _enforceStreamPermission(reason: 'permission_cache_changed');
    final bool canPublish = _canPublishAudioInChannel();
    if (canPublish == _lastCanPublishAudio) {
      return;
    }
    _lastCanPublishAudio = canPublish;
    await _reconcileLocalAudioPublish(reason: 'permission_cache_changed');
  }

  void _refreshChannelPermissionsSnapshot() {
    final String? channelId = state.channelId;
    if (channelId == null) {
      return;
    }
    final VoiceChannelPermissions? next = ref.read(
      voiceChannelPermissionsProvider(channelId),
    );
    if (next == null) {
      return;
    }
    final VoiceChannelPermissions? previous = _channelPermissions;
    _channelPermissions = next;
    if (previous != null &&
        previous.canPrioritySpeaker != next.canPrioritySpeaker) {
      talker.debug(
        '[Voice] canPrioritySpeaker changed: ${previous.canPrioritySpeaker} -> '
        '${next.canPrioritySpeaker} (channelId=$channelId)',
      );
    }
  }

  void _bindVoiceRoomEvents({
    required Room room,
    required int attempt,
    required String resolvedChannelId,
    required String? resolvedGuildId,
    required String connectionId,
  }) {
    _detachRoomEventsListener();
    _boundRoomAttemptId = attempt;
    final EventsListener<RoomEvent> listener = room.createListener();
    _roomEventsListener = listener;
    final String? selfIdentity = room.localParticipant?.identity;
    listener
      ..on<RoomConnectedEvent>((RoomConnectedEvent evt) {
        if (!_isLatestRoomAttempt(attempt) || _isIntentionalTeardown(room)) {
          return;
        }
        _runVoiceAsync(
          () => _onLiveKitRoomConnected(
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
        if (!_isLatestRoomAttempt(attempt) || _isIntentionalTeardown(room)) {
          return;
        }
        if (_regionHotSwapPendingRoom != null) {
          talker.warning(
            '[Voice] LiveKit room disconnected during region change: '
            '${evt.reason}',
          );
          return;
        }
        talker.warning('[Voice] LiveKit room disconnected: ${evt.reason}');
        _onLiveKitTransportLost(room: room, reason: evt.reason);
      })
      ..on<RoomReconnectingEvent>((RoomReconnectingEvent _) {
        if (!_isLatestRoomAttempt(attempt)) {
          return;
        }
        state = state.copyWith(isReconnecting: true);
      })
      ..on<RoomReconnectedEvent>((RoomReconnectedEvent _) {
        if (!_isLatestRoomAttempt(attempt)) {
          return;
        }
        state = state.copyWith(isReconnecting: false);
        _runVoiceAsync(
          () => _applyVoiceOutputRouting(ref.read(voiceSettingsProvider)),
          label: 'reapply output route after reconnect',
        );
        _runVoiceAsync(
          () => _reconcileRemoteAudioForSelfConnection(
            reason: 'room_reconnected',
          ),
          label: 'reconcile remote audio after reconnect',
        );
        _runVoiceAsync(
          () => _reconcileLocalAudioPublish(
            reason: 'room_reconnected',
            attempt: attempt,
          ),
          label: 'reconcile local publish after reconnect',
        );
      })
      ..on<TrackPublishedEvent>((TrackPublishedEvent evt) {
        if (!_isLatestRoomAttempt(attempt) || _isIntentionalTeardown(room)) {
          return;
        }
        _runVoiceAsync(
          () => _subscribeRemotePublicationIfNeeded(evt.publication),
          label: 'subscribe remote track',
        );
      })
      ..on<ParticipantConnectedEvent>((ParticipantConnectedEvent evt) {
        if (_isIntentionalTeardown(room)) {
          return;
        }
        if (selfIdentity != null && evt.participant.identity == selfIdentity) {
          return;
        }
        if (_isInStageChannel()) {
          return;
        }
        final bool isUserParticipant = evt.participant.identity.startsWith(
          'user_',
        );
        _runVoiceAsync(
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
        if (_isIntentionalTeardown(room)) {
          return;
        }
        if (selfIdentity != null && evt.participant.identity == selfIdentity) {
          return;
        }
        if (_isInStageChannel()) {
          return;
        }
        final bool isUserParticipant = evt.participant.identity.startsWith(
          'user_',
        );
        _runVoiceAsync(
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

  void _detachRoomEventsListener() {
    _boundRoomAttemptId = null;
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
    final VoiceState? current = _selfConnectionVoiceState();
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
    final VoiceMeshTransport? mesh = state.mesh;
    if ((room == null && mesh == null) || !state.isConnected) {
      return;
    }
    final DateTime now = DateTime.now();
    if (_lastCameraOrientationRefresh != null) {
      if (now.difference(_lastCameraOrientationRefresh!) <
          const Duration(milliseconds: 300)) {
        return;
      }
    }
    _lastCameraOrientationRefresh = now;
    final CameraCaptureOptions opts = _cameraCaptureOptions();
    if (mesh != null) {
      try {
        await mesh.restartCamera(opts);
      } on Object catch (e) {
        talker.warning('[Voice] restartTrack after orientation: $e');
      }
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
