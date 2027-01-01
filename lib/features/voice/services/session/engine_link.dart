import 'dart:async';

import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/soundboard/services/actions.dart';
import 'package:fluxer_app/features/voice/domain/connect_failure.dart';
import 'package:fluxer_app/features/voice/domain/output_route.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/connection_volume_provider.dart';
import 'package:fluxer_app/features/voice/providers/direct_consent_provider.dart';
import 'package:fluxer_app/features/voice/providers/engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stream_audio_provider.dart';
import 'package:fluxer_app/features/voice/services/engine/notices.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_app/features/voice/services/session/camera_recovery.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/services/session/foreground_gate.dart';
import 'package:fluxer_app/features/voice/services/session/saved_identity.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/features/voice/utils/audio/participant_volume_utils.dart';
import 'package:fluxer_app/features/voice/utils/audio/stream_audio_utils.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_voice_state.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class EngineLink {
  EngineLink(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  late final ForegroundGate _foreground = ForegroundGate(() => ref);
  late final EngineNotices _notices = EngineNotices(ref, _foreground);
  late final CameraRecovery _camera = CameraRecovery(_ctx, _foreground);
  StreamSubscription<EngineEvent>? _captureEvents;
  late final SavedIdentity _savedIdentity = SavedIdentity(ref);

  String? _pendingToken;

  EngineTransport? _awaitingGrant;

  bool get isAwaitingGrant =>
      _awaitingGrant != null && identical(_awaitingGrant, state.transport);

  bool get isConnecting => _pendingToken != null;

  bool holdsGrant(String token) =>
      token == _pendingToken || token == state.engine?.call.grant.token;

  Future<void> connect({
    required VoiceServerFluxerUpdateEvent event,
    required String endpoint,
    required String resolvedChannelId,
    required int attempt,
  }) async {
    _pendingToken = event.token;
    try {
      await _connect(
        event: event,
        endpoint: endpoint,
        resolvedChannelId: resolvedChannelId,
        attempt: attempt,
        isCurrent: _ctx.transports.claim(attempt),
      );
    } finally {
      if (_pendingToken == event.token) {
        _pendingToken = null;
      }
    }
  }

  Future<void> _connect({
    required VoiceServerFluxerUpdateEvent event,
    required String endpoint,
    required String resolvedChannelId,
    required int attempt,
    required bool Function() isCurrent,
  }) async {
    final EngineClient? client = await _openClient();
    if (!isCurrent()) {
      return;
    }
    await ref.read(directConsentProvider.notifier).ready;
    if (!isCurrent()) {
      return;
    }
    final EngineSavedIdentity? identity = await _savedIdentity.load();
    if (!isCurrent()) {
      return;
    }
    final String? userId = ref.read(currentUserIdProvider);
    if (client == null || userId == null) {
      await _fail(
        attempt,
        kVoiceSessionErrorTransportFailed,
        reason: 'engine_unavailable',
        failure: VoiceConnectFailure.engine,
      );
      return;
    }
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    client
      ..screenEncoder = settings.screenShareEncoder
      ..setShareAudioMuted(muted: settings.shareAudioMuted);
    final VoiceTransport? previous = state.transport;
    if (previous != null &&
        previous.isCameraOn &&
        previous.channelId == resolvedChannelId) {
      _ctx.startWithVideoAfterConnect = true;
    }
    final Set<String> watched = switch (previous) {
      final EngineTransport engine => engine.watchedSessionIds,
      _ => const <String>{},
    };
    final bool replaced = await _ctx.transports.replaceCurrent(
      connectionId: event.connectionId,
      channelId: resolvedChannelId,
      isCurrent: isCurrent,
    );
    if (!replaced) {
      return;
    }
    final String? guildId =
        normalizeVoiceGuildId(event.guildId) ?? _ctx.expectedGuildId;
    final _SessionObserver observer = _SessionObserver(
      this,
      attempt,
      arriving: previous?.channelId != resolvedChannelId,
    );
    final EngineTransport transport = EngineTransport(
      client: client,
      grant: _grantFor(
        event,
        endpoint: endpoint,
        guildId: guildId,
        channelId: resolvedChannelId,
        userId: userId,
        identity: identity,
      ),
      observer: observer,
      streamObserver: observer,
      streamGateway: _StreamGateway(
        ref.read(gatewayConnectionProvider),
        guildId: guildId,
        channelId: resolvedChannelId,
      ),
    )..region = event.regionId;
    transport.streams.addListener(applyStreamVolumes);
    transport.streams.addListener(
      () => _notices.followShare(transport.streams),
    );
    _followCaptures(client);
    observer.transport = transport;
    transport.watchStreams(watched);
    final bool attached = await _ctx.transports.attach(
      transport,
      attempt: attempt,
      guildId: guildId,
      endpoint: endpoint,
    );
    if (attached) {
      _applyDirectConsent(transport);
      transport.call.connect(
        speaker:
            ref.read(voiceSettingsProvider).outputRoute ==
            VoiceOutputRoute.speaker,
      );
    }
  }

  void _followCaptures(EngineClient client) {
    if (_captureEvents == null) {
      ref.onDispose(_unfollowCaptures);
    }
    unawaited(_captureEvents?.cancel());
    _captureEvents = client.events.listen(_onCaptureEvent);
  }

  void _unfollowCaptures() {
    unawaited(_captureEvents?.cancel());
    _captureEvents = null;
    _camera.reset();
    _foreground.close();
  }

  void _onCaptureEvent(EngineEvent event) {
    switch (event) {
      case final EngineCaptureStalledEvent event:
        _camera.onStalled(event.connection);
      case final EngineCaptureVisibilityEvent event:
        _notices.onShareVisible(visible: event.visible);
      default:
        break;
    }
  }

  bool renewGrant(
    VoiceServerFluxerUpdateEvent event, {
    required String endpoint,
    required String channelId,
  }) {
    final EngineTransport? engine = state.engine;
    if (isConnecting ||
        engine == null ||
        engine.connectionId != event.connectionId ||
        engine.channelId != channelId ||
        engine.call.state == EngineConnectionState.closed) {
      return false;
    }
    _awaitingGrant = null;
    engine.region = event.regionId ?? engine.region;
    engine.call.renewGrant(endpoint: endpoint, token: event.token);
    state = state.copyWith(voiceServerEndpoint: endpoint);
    return true;
  }

  EngineTransport? _grantRequester;

  Future<void> _askForGrant(EngineTransport transport, int attempt) async {
    if (!_isCurrent(transport, attempt)) {
      return;
    }
    _awaitingGrant = transport;
    if (identical(_grantRequester, transport)) {
      return;
    }
    _grantRequester = transport;
    final bool online = await _ctx.recovery.waitForGateway();
    if (identical(_grantRequester, transport)) {
      _grantRequester = null;
    }
    if (!online || !_isCurrent(transport, attempt) || !isAwaitingGrant) {
      return;
    }
    final VoiceState? self = _ctx.teardown.selfConnectionVoiceState();
    talker.info('[Voice][Engine] Asking for a new grant.');
    ref
        .read(gatewayConnectionProvider)
        .updateVoiceState(
          GatewayVoiceStateUpdate(
            guildId: state.guildId,
            channelId: transport.channelId,
            connectionId: transport.connectionId,
            selfMute: _ctx.pendingSelfMute,
            selfDeaf: _ctx.pendingSelfDeaf,
            selfVideo: self?.selfVideo ?? transport.isCameraOn,
            selfStream: self?.selfStream ?? transport.hasScreenShare,
            isMobile: isFluxerNativeMobileOs,
            renewsGrant: true,
          ),
        );
  }

  void applyShareAudio() => state.engine?.setShareAudioMuted(
    muted: ref.read(voiceSettingsProvider).shareAudioMuted,
  );

  void applyDirectConsent() {
    if (state.engine case final EngineTransport engine) {
      _applyDirectConsent(engine);
    }
  }

  void _applyDirectConsent(EngineTransport engine) {
    final DirectConsentState consent = ref.read(directConsentProvider);
    engine.call.setDirectConsent((
      consent: consent.isAgreed(engine.channelId),
      relayOnly: consent.relayOnly,
      sequence: consent.sequence,
    ));
  }

  Future<EngineClient?> _openClient() async {
    EngineClient? client;
    try {
      client = await ref.read(engineClientProvider.future);
    } on Object catch (error, stackTrace) {
      talker.error('[Voice][Engine] Could not start', error, stackTrace);
    }
    if (client == null && ref.mounted) {
      ref.invalidate(engineClientProvider);
    }
    return client;
  }

  EngineGrant _grantFor(
    VoiceServerFluxerUpdateEvent event, {
    required String endpoint,
    required String? guildId,
    required String channelId,
    required String userId,
    required EngineSavedIdentity? identity,
  }) {
    final String account = readAccountUserId(ref);
    final bool stage = ref
        .read(stageChannelIndexProvider(account))
        .isStage(channelId);
    final VoiceState? own = resolveSelfConnectionVoiceState(
      voiceStates: ref.read(voiceStatesMapProvider(account)),
      activeConnectionId: event.connectionId,
      userId: userId,
      channelId: channelId,
    );
    return EngineGrant(
      kind: EngineConnectionKind.voice,
      endpoint: endpoint,
      token: event.token,
      serverId: guildId ?? channelId,
      channelId: channelId,
      userId: userId,
      sessionId: event.connectionId,
      stage: stage,
      receiveOnly: stage && !isStageSpeakerState(own),
      identity: stage ? null : identity,
    );
  }

  bool _isCurrent(EngineTransport transport, int attempt) =>
      ref.mounted &&
      attempt == _ctx.connectGeneration &&
      identical(state.transport, transport);

  void _onConnected(
    EngineTransport transport,
    int attempt, {
    required bool arriving,
  }) {
    if (!_isCurrent(transport, attempt)) {
      return;
    }
    final bool recovering = _ctx.recovery.transportRecoveryGeneration != null;
    _ctx.transports.onConnected(transport, attempt: attempt);
    if (arriving && !recovering) {
      unawaited(ref.read(soundboardActionsProvider).announceArrival());
    }
  }

  void _onReconnected(EngineTransport transport, int attempt) {
    if (_isCurrent(transport, attempt)) {
      _ctx.transports.onReconnected(attempt: attempt);
    }
  }

  void _onReconnecting(EngineTransport transport, int attempt) {
    if (_isCurrent(transport, attempt)) {
      state = state.copyWith(isReconnecting: true);
    }
  }

  void _onClosed(
    EngineTransport transport,
    int attempt,
    EngineCloseReason reason,
  ) {
    if (!_isCurrent(transport, attempt)) {
      return;
    }
    talker.warning('[Voice][Engine] Connection closed: ${reason.name}');
    switch (reason) {
      case EngineCloseReason.requested:
        return;
      case EngineCloseReason.rejoin:
      case EngineCloseReason.sessionExpired:
      case EngineCloseReason.internal:
      case EngineCloseReason.removed when !_isGatewayConnected:
        final String? channelId = state.channelId;
        if (transport.call.everConnected && channelId != null) {
          _ctx.recovery.recoverTransport(channelId: channelId);
        } else {
          unawaited(
            _fail(
              attempt,
              kVoiceSessionErrorTransportFailed,
              reason: 'engine_${reason.name}',
              failure: VoiceConnectFailure.transport,
            ),
          );
        }
      case EngineCloseReason.removed:
      case EngineCloseReason.callEnded:
        _leave(null);
      case EngineCloseReason.overLimit:
        _leave(kVoiceSessionErrorOverLimit);
      case EngineCloseReason.directUnavailable:
        _leave(kVoiceSessionErrorDirectUnavailable);
      case EngineCloseReason.directRequired:
        _leave(kVoiceSessionErrorP2pNativeRequired);
      case EngineCloseReason.mediaUnreachable:
        unawaited(
          _fail(
            attempt,
            kVoiceSessionErrorUdpBlocked,
            reason: 'engine_${reason.name}',
            failure: VoiceConnectFailure.mediaUnreachable,
          ),
        );
      case EngineCloseReason.encryptionUnsupported:
      case EngineCloseReason.rejected:
      case EngineCloseReason.rateLimited:
      case EngineCloseReason.ingressFull:
      case EngineCloseReason.qosLimit:
        unawaited(
          _fail(
            attempt,
            kVoiceSessionErrorTransportFailed,
            reason: 'engine_${reason.name}',
            failure: switch (reason) {
              EngineCloseReason.encryptionUnsupported ||
              EngineCloseReason.rejected => VoiceConnectFailure.refused,
              _ => VoiceConnectFailure.engineUnavailable,
            },
          ),
        );
    }
  }

  bool get _isGatewayConnected =>
      ref.read(gatewayConnectionProvider).state == GatewayState.connected;

  void _leave(String? errorMessage) {
    _ctx.connection.runVoiceAsync(() async {
      await _ctx.teardown.leaveVoice(endCall: false);
      if (errorMessage != null) {
        state = state.copyWith(errorMessage: errorMessage);
      }
    }, label: 'leave after the voice engine closed');
  }

  Future<void> _fail(
    int attempt,
    String errorMessage, {
    required String reason,
    required VoiceConnectFailure failure,
  }) {
    return _ctx.connection.handleLiveKitConnectFailure(
      generation: attempt,
      errorMessage: errorMessage,
      reason: reason,
      failure: failure,
    );
  }

  void _onShareEnded(EngineTransport transport, EngineShareEnd end) {
    if (!identical(state.transport, transport)) {
      return;
    }
    talker.warning('[Voice][Engine] Screen share ended: ${end.name}');
    _ctx.screenShare.onShareEnded();
    _notices.onShareEnded(end);
  }

  void _onWatchFailed(
    EngineTransport transport,
    String ownerSessionId, {
    required bool secured,
  }) {
    if (!identical(state.transport, transport)) {
      return;
    }
    final VoiceState? stream = ref.read(
      voiceStateForConnectionProvider(ownerSessionId),
    );
    if (stream != null) {
      ref
          .read(voiceScreenShareWatchTileProvider.notifier)
          .unwatch(
            voiceParticipantTileId(
              voice: stream,
              userId: stream.userId,
              source: VoiceParticipantTileSource.screenShare,
            ),
          );
    }
    if (stream?.selfStream ?? false) {
      _notices.onWatchFailed(secured: secured);
    }
  }

  void _onCameraEncodeFailed(EngineTransport transport) {
    if (!identical(state.transport, transport)) {
      return;
    }
    _notices.onCameraEncodeFailed();
    _ctx.connection.runVoiceAsync(() async {
      await transport.setCamera(null);
      await _ctx.media.reportLostCamera();
    }, label: 'turn the camera off after its encoder failed');
  }

  void _onIdentity(EngineTransport transport, EngineIdentity identity) =>
      unawaited(
        _savedIdentity.publish(identity, connectionId: transport.connectionId),
      );

  void _onQualityNotice(EngineTransport transport, EngineQualityNotice notice) {
    if (identical(state.transport, transport)) {
      _notices.onQuality(notice);
    }
  }

  void onCallEnded() {
    _unfollowCaptures();
    _notices.onCallEnded();
  }

  void _onAudioFault(EngineTransport transport, EngineAudioFault fault) {
    if (!identical(state.transport, transport)) {
      return;
    }
    talker.warning('[Voice][Engine] Audio fault: ${fault.name}');
    switch (fault) {
      case EngineAudioFault.microphonePermission:
        state = state.copyWith(errorMessage: kVoiceSessionErrorMicPermission);
      case EngineAudioFault.microphone:
        state = state.copyWith(errorMessage: kVoiceSessionErrorMicPublish);
      case EngineAudioFault.playout:
        break;
    }
  }

  void _onParticipantJoined(
    EngineTransport transport,
    EngineParticipant participant, {
    required bool existing,
  }) {
    if (!identical(state.transport, transport)) {
      return;
    }
    transport.refreshWatched();
    applyParticipantVolumes(transport, <String>[participant.userId]);
    if (!existing && !transport.call.grant.stage) {
      _ctx.transports.playSound(FluxerSfxClip.userJoin);
    }
  }

  void _onParticipantLeft(EngineTransport transport) {
    if (identical(state.transport, transport) && !transport.call.grant.stage) {
      _ctx.transports.playSound(FluxerSfxClip.userLeave);
    }
  }

  void onSelfVoiceState(VoiceState voiceState) {
    final EngineCall? call = state.engine?.call;
    if (call != null && call.grant.stage) {
      call.setReceiveOnly(receiveOnly: !isStageSpeakerState(voiceState));
    }
  }

  void onStreamCreate(StreamCreateEvent event) => state.engine?.streams
      .onCreated(streamKey: event.streamKey, rtcChannelId: event.rtcChannelId);

  void onStreamServerUpdate(StreamServerUpdateEvent event) =>
      state.engine?.streams.onServerUpdate(
        streamKey: event.streamKey,
        token: event.token,
        endpoint: event.endpoint,
      );

  void onStreamDelete(StreamDeleteEvent event) =>
      state.engine?.streams.onDeleted(
        streamKey: event.streamKey,
        reason: event.reason,
        unavailable: event.unavailable,
      );

  void watchStreams(EngineTransport engine, List<String> viewerStreamKeys) =>
      engine.watchStreams(viewerStreamKeys.map(viewerStreamConnectionId));

  void applyParticipantVolumes(
    EngineTransport engine,
    Iterable<String> userIds,
  ) {
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    final Map<String, bool> localMutes = effectiveParticipantLocalMutes(
      participantLocalMutes: settings.participantLocalMutes,
      blockedUserIds: ref.read(blockedUserIdsProvider),
    );
    final Map<String, int> connectionVolumes = ref.read(
      connectionVolumesProvider,
    );
    void apply(String userId, {String? sessionId}) => engine.call.setVolume(
      userId,
      resolveParticipantTrackVolume(
        participantVolumePercent: defaultParticipantVolumeForUser(
          participantVolumes: settings.participantVolumes,
          userId: userId,
        ),
        outputVolumePercent: settings.outputVolume,
        connectionVolumePercent:
            connectionVolumes[sessionId] ?? kDefaultVoiceVolumePercent,
        maxVolumePercent: kMaxEngineVolumePercent,
        locallyMuted: localMutes[userId] ?? false,
      ),
      sessionId: sessionId,
    );
    for (final String userId in userIds) {
      engine.call.setBalance(
        userId,
        (settings.participantBalances[userId] ?? 0) / kMaxBalancePercent,
      );
      apply(userId);
      for (final EngineParticipant participant in engine.call.remote.values) {
        if (participant.userId == userId &&
            connectionVolumes.containsKey(participant.sessionId)) {
          apply(userId, sessionId: participant.sessionId);
        }
      }
    }
  }

  void applyAllVolumes(EngineTransport engine) {
    applyParticipantVolumes(engine, <String>{
      for (final EngineParticipant participant in engine.call.remote.values)
        participant.userId,
    });
    applyStreamVolumes();
  }

  void applyStreamVolumes() {
    final EngineTransport? engine = state.engine;
    if (engine == null) {
      return;
    }
    final VoiceStreamAudioPrefsState preferences = ref.read(
      voiceStreamAudioProvider,
    );
    final int outputVolume = ref.read(voiceSettingsProvider).outputVolume;
    for (final EngineParticipant participant in engine.call.remote.values) {
      if (engine.streams.streamOf(participant.sessionId) != null) {
        final String key = viewerStreamKey(
          guildId: state.guildId,
          channelId: engine.channelId,
          connectionId: participant.sessionId,
        );
        engine.call.setVolume(
          participant.userId,
          preferences.isMuted(key)
              ? 0
              : resolveStreamTrackVolume(
                  streamVolumePercent: preferences.volumeFor(key),
                  outputVolumePercent: outputVolume,
                  maxVolumePercent: kMaxEngineVolumePercent,
                ),
          source: EngineAudioSource.screenAudio,
        );
      }
    }
  }
}

class _SessionObserver implements EngineCallObserver, EngineStreamObserver {
  _SessionObserver(this._link, this._attempt, {required this.arriving});

  final EngineLink _link;
  final int _attempt;
  final bool arriving;
  late final EngineTransport transport;

  @override
  void onConnected() =>
      _link._onConnected(transport, _attempt, arriving: arriving);

  @override
  void onReconnecting() => _link._onReconnecting(transport, _attempt);

  @override
  void onReconnected() => _link._onReconnected(transport, _attempt);

  @override
  void onGrantExpired() => unawaited(_link._askForGrant(transport, _attempt));

  @override
  void onClosed(EngineCloseReason reason) =>
      _link._onClosed(transport, _attempt, reason);

  @override
  void onAudioFault(EngineAudioFault fault) =>
      _link._onAudioFault(transport, fault);

  @override
  void onParticipantJoined(
    EngineParticipant participant, {
    required bool existing,
  }) => _link._onParticipantJoined(transport, participant, existing: existing);

  @override
  void onParticipantLeft(EngineParticipant participant) =>
      _link._onParticipantLeft(transport);

  @override
  void onCameraEncodeFailed() => _link._onCameraEncodeFailed(transport);

  @override
  void onIdentity(EngineIdentity identity) =>
      _link._onIdentity(transport, identity);

  @override
  void onQualityNotice(EngineQualityNotice notice) =>
      _link._onQualityNotice(transport, notice);

  @override
  void onShareEnded(EngineShareEnd end) => _link._onShareEnded(transport, end);

  @override
  void onWatchFailed(String ownerSessionId, {required bool secured}) =>
      _link._onWatchFailed(transport, ownerSessionId, secured: secured);
}

class _StreamGateway implements EngineStreamGateway {
  _StreamGateway(
    this._gateway, {
    required this._guildId,
    required this._channelId,
  });

  final GatewayConnection _gateway;
  final String? _guildId;
  final String _channelId;

  @override
  bool create() =>
      _gateway.createStream(guildId: _guildId, channelId: _channelId);

  @override
  void delete(String streamKey) {
    if (!_gateway.deleteStream(streamKey)) {
      unawaited(_deleteOnceOnline(streamKey));
    }
  }

  Future<void> _deleteOnceOnline(String streamKey) async {
    final GatewayState state = await _gateway.stateChanges.firstWhere(
      (GatewayState state) => state == GatewayState.connected,
      orElse: () => GatewayState.disconnected,
    );
    if (state == GatewayState.connected) {
      delete(streamKey);
    }
  }

  @override
  bool watch(String streamKey) => _gateway.watchStream(streamKey);

  @override
  bool ping(String streamKey) => _gateway.pingStream(streamKey);
}
