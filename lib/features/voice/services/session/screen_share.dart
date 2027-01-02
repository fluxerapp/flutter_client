import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/desktop/permissions/mac_permission_gate.dart';
import 'package:fluxer_app/core/desktop/permissions/mac_permissions_controller.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sfx_playback.dart';
import 'package:fluxer_app/features/ui/system_permissions/media_permission_blocked_modal.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/session/context.dart';
import 'package:fluxer_app/features/voice/services/settings_applicator.dart';
import 'package:fluxer_app/features/voice/session_errors.dart';
import 'package:fluxer_app/features/voice/utils/media/track_snapshot.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/android_screen_share_background.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/cursor_visibility.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_presets.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_macos/fluxer_macos.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class ScreenShare {
  ScreenShare(this._ctx);

  final SessionContext _ctx;

  VoiceSessionState get state => _ctx.state;

  set state(VoiceSessionState value) => _ctx.state = value;

  Ref get ref => _ctx.ref;

  bool togglingScreenShare = false;

  bool refreshingScreenShare = false;

  bool reconcilingSelfStream = false;

  bool selfStreamReconcileDirty = false;

  bool? lastReportedSelfStream;

  Completer<void>? _endedBySystem;

  Future<void> toggleSelfStream({
    required String screenShareNotificationText,
    ScreenShareSource? source,
  }) async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null || !s.isConnected) {
      return;
    }
    if (togglingScreenShare || refreshingScreenShare) {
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
    final VoiceTransport? transport = s.transport;
    if (s.mesh != null && Platform.isIOS) {
      state = state.copyWith(
        errorMessage: kVoiceSessionErrorP2pScreenShareUnavailable,
      );
      return;
    }
    final bool nextSelfStream = !hasPublishedLocalScreenShareVideo(
      requireTrack: false,
    );
    if (nextSelfStream && !_ctx.permissions.canStreamInChannel()) {
      talker.warning(
        '[Voice] toggleSelfStream blocked: no stream permission in channel.',
      );
      return;
    }
    final Room? room = s.liveKitRoom;
    final LocalParticipant? lp = room?.localParticipant;
    if (transport == null && (room == null || lp == null)) {
      return;
    }
    talker.debug('[Voice] toggleSelfStream requested: enable=$nextSelfStream');
    _clearScreenShareError();
    togglingScreenShare = true;
    final Completer<void> endedBySystem = _endedBySystem = Completer<void>();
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
        if (!ref.mounted ||
            !state.isConnected ||
            !identical(state.transport, transport) ||
            !identical(state.liveKitRoom, room)) {
          await disableAndroidScreenShareBackground();
          return;
        }
      }
      var awaitingBroadcast = false;
      try {
        final VoiceSettingsApplicator applicator = _ctx.hotSwap
            .voiceSettingsApplicator();
        final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
        if (nextSelfStream) {
          await applyScreenShareCursor(
            settings.screenShareCursor,
            source?.kind,
          );
        }
        if (transport != null) {
          awaitingBroadcast = await transport.setScreenShare(
            nextSelfStream
                ? applicator.buildScreenShareCaptureOptions(
                    settings,
                    sourceId: source?.id,
                  )
                : null,
            target: (VideoDimensions? source) =>
                applicator.screenShareTarget(settings, source: source),
            shareAudio: sharesScreenAudio(settings),
            onBroadcastSettled: _onIosBroadcastSettled,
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
          if (await _ctx.teardown.handleCaptureFailure(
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
      await reconcileSelfStreamState(
        reason: nextSelfStream ? 'toggle_enable' : 'toggle_disable',
        waitForPublication: nextSelfStream,
      );
      final bool published = hasPublishedLocalScreenShareVideo(
        requireTrack: true,
      );
      if (nextSelfStream && endedBySystem.isCompleted) {
        return;
      }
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
      togglingScreenShare = false;
    }
  }

  void resetForReplacedTransport() {
    lastReportedSelfStream = null;
    ref.read(activeScreenShareSourceProvider.notifier).set(null);
    unawaited(disableAndroidScreenShareBackground());
  }

  Future<void> changeSelfStreamSource({
    required String screenShareNotificationText,
    required ScreenShareSource source,
  }) async {
    if (!hasPublishedLocalScreenShareVideo(requireTrack: false)) {
      await toggleSelfStream(
        screenShareNotificationText: screenShareNotificationText,
        source: source,
      );
      return;
    }
    final VoiceSessionState s = state;
    if (!s.isConnected || togglingScreenShare || refreshingScreenShare) {
      return;
    }
    final VoiceTransport? transport = s.transport;
    final Room? room = s.liveKitRoom;
    if (transport == null && room == null) {
      return;
    }
    talker.debug('[Voice] changeSelfStreamSource requested: ${source.kind}');
    _clearScreenShareError();
    togglingScreenShare = true;
    try {
      final VoiceSettingsApplicator applicator = _ctx.hotSwap
          .voiceSettingsApplicator();
      final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
      await applyScreenShareCursor(settings.screenShareCursor, source.kind);
      if (transport != null) {
        await transport.setScreenShare(
          applicator.buildScreenShareCaptureOptions(
            settings,
            sourceId: source.id,
          ),
          target: (VideoDimensions? dimensions) =>
              applicator.screenShareTarget(settings, source: dimensions),
          shareAudio: sharesScreenAudio(settings),
        );
      } else if (room != null) {
        await applicator.refreshScreenShare(
          room: room,
          settings: settings,
          sourceId: source.id,
        );
      }
      ref.read(activeScreenShareSourceProvider.notifier).set(source);
      await reconcileSelfStreamState(
        reason: 'change_source',
        waitForPublication: true,
      );
    } on Object catch (e, st) {
      talker.error('[Voice] changeSelfStreamSource failed: $e', e, st);
      state = state.copyWith(errorMessage: _classifyScreenShareException(e));
      await reconcileSelfStreamState(reason: 'change_source_failed');
    } finally {
      togglingScreenShare = false;
    }
  }

  void onShareEnded() {
    if (_endedBySystem case final Completer<void> ended
        when !ended.isCompleted) {
      ended.complete();
    }
    unawaited(disableAndroidScreenShareBackground());
    ref.read(activeScreenShareSourceProvider.notifier).set(null);
    _playScreenShareSound(FluxerSfxClip.streamStop);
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
    final VoiceTransport? transport = state.transport;
    final bool asksFirst =
        Platform.isAndroid || (Platform.isIOS && transport != null);
    if (!asksFirst) {
      return true;
    }
    final bool hasCapturePermission =
        await (transport?.requestScreenCapture() ??
            Helper.requestCapturePermission());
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
    unawaited(reconcileSelfStreamState(reason: 'ios_broadcast_published'));
    _playScreenShareSound(FluxerSfxClip.streamStart);
  }

  Future<void> _cancelTimedOutAndroidScreenShare({
    required Room? room,
    required LocalParticipant? participant,
  }) async {
    if (!Platform.isAndroid) {
      return;
    }
    await disableLocalScreenShare(room: room, participant: participant);
  }

  Future<void> disableLocalScreenShare({
    required Room? room,
    required LocalParticipant? participant,
  }) async {
    try {
      final VoiceTransport? transport = state.transport;
      if (transport != null) {
        await transport.setScreenShare(null);
      } else if (room != null && participant != null) {
        await _ctx.hotSwap.voiceSettingsApplicator().setScreenShareEnabled(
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

  Future<void> _applySelfStreamState({required bool selfStream}) async {
    final VoiceSessionState s = state;
    if (!s.isInVoice || s.channelId == null) {
      return;
    }
    final VoiceState? current = _ctx.teardown.selfConnectionVoiceState();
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

  bool hasPublishedLocalScreenShareVideo({required bool requireTrack}) {
    final VoiceTransport? transport = state.transport;
    if (transport != null) {
      return transport.hasScreenShare;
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

  Future<VideoSnapshot?> snapshotScreenShare({required int maxLongEdge}) async {
    if (state.transport case final VoiceTransport transport) {
      return await transport.snapshotScreenShare(maxLongEdge: maxLongEdge);
    }
    final LocalVideoTrack? track = state
        .liveKitRoom
        ?.localParticipant
        ?.videoTrackPublications
        .where(
          (LocalTrackPublication<LocalVideoTrack> publication) =>
              publication.isScreenShare && !publication.muted,
        )
        .firstOrNull
        ?.track;
    return await snapshotTrack(track, maxLongEdge: maxLongEdge);
  }

  Future<void> _waitForScreenSharePublication() async {
    if (hasPublishedLocalScreenShareVideo(requireTrack: true)) {
      return;
    }
    final VoiceTransport? transport = state.transport;
    final Listenable? participant = transport != null
        ? transport.local
        : state.liveKitRoom?.localParticipant;
    if (participant == null) {
      return;
    }
    final Completer<void> published = Completer<void>();
    void onChanged() {
      if (published.isCompleted) {
        return;
      }
      if (hasPublishedLocalScreenShareVideo(requireTrack: true)) {
        published.complete();
      }
    }

    participant.addListener(onChanged);
    onChanged();
    try {
      await Future.any(<Future<void>>[
        published.future,
        ?_endedBySystem?.future,
      ]).timeout(kScreenSharePublicationTimeout, onTimeout: () {});
    } finally {
      participant.removeListener(onChanged);
    }
  }

  Future<void> reconcileSelfStreamState({
    required String reason,
    bool waitForPublication = false,
  }) async {
    if (reconcilingSelfStream) {
      selfStreamReconcileDirty = true;
      return;
    }
    reconcilingSelfStream = true;
    try {
      if (waitForPublication) {
        await _waitForScreenSharePublication();
      }
      final bool actualSelfStream = hasPublishedLocalScreenShareVideo(
        requireTrack: false,
      );
      final bool currentSelfStream =
          _ctx.teardown.selfConnectionVoiceState()?.selfStream ?? false;
      if (actualSelfStream &&
          hasPublishedLocalScreenShareVideo(requireTrack: true)) {
        _clearScreenShareError();
      }
      final bool announcedByServer =
          state.transport?.serverAnnouncesScreenShare ?? false;
      if (!announcedByServer && actualSelfStream == currentSelfStream) {
        return;
      }
      if (lastReportedSelfStream == actualSelfStream) {
        return;
      }
      talker.debug(
        '[Voice] selfStream reconcile ($reason): '
        '$currentSelfStream -> $actualSelfStream',
      );
      lastReportedSelfStream = actualSelfStream;
      if (!actualSelfStream &&
          !togglingScreenShare &&
          !refreshingScreenShare &&
          !state.isReconnecting) {
        unawaited(disableAndroidScreenShareBackground());
      }
      if (!announcedByServer) {
        await _applySelfStreamState(selfStream: actualSelfStream);
      }
    } finally {
      reconcilingSelfStream = false;
      if (selfStreamReconcileDirty) {
        selfStreamReconcileDirty = false;
        unawaited(reconcileSelfStreamState(reason: reason));
      }
    }
  }
}
