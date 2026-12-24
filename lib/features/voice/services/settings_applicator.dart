// ignore_for_file: document_ignores, implementation_imports

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/audio/system_voice_call_guard.dart';
import 'package:fluxer_app/core/generated/limit_defaults.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/domain/output_route.dart';
import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/noise_filter_provider.dart';
import 'package:fluxer_app/features/voice/providers/video_quality_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/device_selection.dart';
import 'package:fluxer_app/features/voice/utils/audio/processing_profile.dart';
import 'package:fluxer_app/features/voice/utils/audio/publish_options.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaker_route.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/p2p_mode.dart';
import 'package:fluxer_app/features/voice/utils/media/camera_platform.dart';
import 'package:fluxer_app/features/voice/utils/media/camera_resolution_presets.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_presets.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_sender.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_target.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:livekit_client/src/managers/broadcast_manager.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_applicator.g.dart';

class VoiceSettingsApplicator {
  const VoiceSettingsApplicator({
    required this.unavailableBackends,
    required this.videoQualityCaps,
    this.deviceCaps = VideoQualityCaps.full,
    this.screenShareBitrateCeilingBps =
        StockLimitDefaults.maxScreenShareBitrate,
    this.canChooseScreenShareBitrate = false,
  });

  final Set<NoiseSuppressionBackend> unavailableBackends;
  final VideoQualityCaps videoQualityCaps;
  final VideoQualityCaps deviceCaps;
  final int screenShareBitrateCeilingBps;
  final bool canChooseScreenShareBitrate;

  VideoQualityCaps get effectiveCaps => videoQualityCaps.limitedTo(deviceCaps);

  VoiceSettingsApplicator forChannelMode(VoiceChannelMode mode) {
    final bool isP2p = mode == VoiceChannelMode.p2p;
    return VoiceSettingsApplicator(
      unavailableBackends: unavailableBackends,
      videoQualityCaps: isP2p ? VideoQualityCaps.full : videoQualityCaps,
      deviceCaps: deviceVideoQualityCaps(
        nativeMobile: isFluxerNativeMobileOs,
        mobile: isFluxerMobileOs,
        p2p: isP2p,
      ),
      screenShareBitrateCeilingBps: screenShareBitrateCeilingBps,
      canChooseScreenShareBitrate: canChooseScreenShareBitrate || isP2p,
    );
  }

  ScreenShareTarget screenShareTarget(
    VoiceSettingsState settings, {
    VideoDimensions? source,
  }) {
    return resolveScreenShareTarget(
      settings: settings,
      caps: effectiveCaps,
      bitrate: screenShareBitrateBudget(
        ceilingBps: screenShareBitrateCeilingBps,
        chosenBps: settings.screenShareBitrate,
        canChoose: canChooseScreenShareBitrate,
      ),
      source: source,
    );
  }

  static Future<void> _cameraRefreshInFlight = Future<void>.value();
  static VoidCallback? _pendingIosBroadcastListener;

  RoomOptions buildRoomOptions(
    VoiceSettingsState settings, {
    required int channelBitrate,
  }) {
    final ResolvedVoiceProcessing processing = resolveProcessing(settings);
    final String? audioDeviceId = _resolveDeviceId(settings.inputDeviceId);
    return RoomOptions(
      dynacast: true,
      defaultAudioCaptureOptions: AudioCaptureOptions(
        deviceId: audioDeviceId,
        echoCancellation: processing.echoCancellation,
        noiseSuppression: processing.noiseSuppression,
        autoGainControl: processing.autoGainControl,
        voiceIsolation: false,
      ),
      defaultAudioPublishOptions: buildMicrophonePublishOptions(
        channelBitrate: channelBitrate,
      ),
      defaultCameraCaptureOptions: buildCameraCaptureOptions(settings),
      defaultScreenShareCaptureOptions: buildScreenShareCaptureOptions(
        settings,
      ),
    );
  }

  ResolvedVoiceProcessing resolveProcessing(VoiceSettingsState settings) {
    return resolveVoiceProcessing(
      settings: settings,
      unavailableBackends: unavailableBackends,
    );
  }

  AudioCaptureOptions buildAudioCaptureOptions(VoiceSettingsState settings) {
    final ResolvedVoiceProcessing processing = resolveProcessing(settings);
    return AudioCaptureOptions(
      deviceId: _resolveDeviceId(settings.inputDeviceId),
      echoCancellation: processing.echoCancellation,
      noiseSuppression: processing.noiseSuppression,
      autoGainControl: processing.autoGainControl,
      voiceIsolation: false,
    );
  }

  LocalAudioTrack? _microphoneTrack(LocalParticipant participant) {
    final LocalTrackPublication? publication = participant
        .getTrackPublicationBySource(TrackSource.microphone);
    final LocalTrack? track = publication?.track;
    return track is LocalAudioTrack ? track : null;
  }

  Future<void> applyInputVolumeToMicrophone({
    required LocalParticipant participant,
    required int inputVolumePercent,
  }) async {
    final LocalAudioTrack? track = _microphoneTrack(participant);
    if (track == null) {
      return;
    }
    try {
      await Helper.setVolume(
        inputVoiceVolumePercentToGain(inputVolumePercent),
        track.mediaStreamTrack,
      );
    } on Object {
      return;
    }
  }

  Future<void> applyMicrophonePublishSettings({
    required Room room,
    required int channelBitrate,
  }) async {
    final LocalParticipant? participant = room.localParticipant;
    if (participant == null) {
      return;
    }
    final LocalAudioTrack? track = _microphoneTrack(participant);
    final RTCRtpSender? sender = track?.sender;
    if (sender == null) {
      return;
    }
    final RTCRtpParameters parameters = sender.parameters;
    final List<RTCRtpEncoding> encodings = List<RTCRtpEncoding>.from(
      parameters.encodings ?? const <RTCRtpEncoding>[],
    );
    if (encodings.isEmpty) {
      encodings.add(RTCRtpEncoding(maxBitrate: channelBitrate));
    } else {
      final bool alreadyApplied = encodings.every(
        (RTCRtpEncoding encoding) => encoding.maxBitrate == channelBitrate,
      );
      if (alreadyApplied) {
        return;
      }
      for (final RTCRtpEncoding encoding in encodings) {
        encoding.maxBitrate = channelBitrate;
      }
    }
    parameters.encodings = encodings;
    try {
      await sender.setParameters(parameters);
    } on Object {
      return;
    }
  }

  Future<void> setMicrophoneEnabled({
    required Room room,
    required VoiceSettingsState settings,
    required bool enabled,
    required int channelBitrate,
  }) async {
    final LocalParticipant? participant = room.localParticipant;
    if (participant == null) {
      return;
    }
    final AudioCaptureOptions captureOptions = buildAudioCaptureOptions(
      settings,
    );
    final LocalAudioTrack? track = _microphoneTrack(participant);
    if (enabled && (track == null || track.muted)) {
      await voiceDeviceSelection.applyInput(captureOptions.deviceId);
      track?.currentOptions = captureOptions;
    }
    final AudioPublishOptions? publishOptions = enabled
        ? buildMicrophonePublishOptions(channelBitrate: channelBitrate)
        : null;
    await _withAudioPublishOptions(
      room: room,
      publishOptions: publishOptions,
      action: () => participant.setMicrophoneEnabled(
        enabled,
        audioCaptureOptions: captureOptions,
      ),
    );
    if (!enabled) {
      return;
    }
    await applyInputVolumeToMicrophone(
      participant: participant,
      inputVolumePercent: settings.inputVolume,
    );
    await applyMicrophonePublishSettings(
      room: room,
      channelBitrate: channelBitrate,
    );
  }

  Future<T> _withAudioPublishOptions<T>({
    required Room room,
    required AudioPublishOptions? publishOptions,
    required Future<T> Function() action,
  }) async {
    if (publishOptions == null) {
      return await action();
    }
    final RoomOptions roomOptions = room.roomOptions;
    // setMicrophoneEnabled has no publishOptions param.
    // ignore: invalid_use_of_internal_member
    room.engine.roomOptions = roomOptions.copyWith(
      defaultAudioPublishOptions: publishOptions,
    );
    try {
      return await action();
    } finally {
      // LiveKit internal API.
      // ignore: invalid_use_of_internal_member
      room.engine.roomOptions = roomOptions;
    }
  }

  CameraCaptureOptions buildCameraCaptureOptions(VoiceSettingsState settings) {
    return cameraCaptureOptionsFor(
      resolution: effectiveCaps.effectiveCameraResolution(
        settings.cameraResolution,
      ),
      deviceId: settings.videoDeviceId,
      cameraFacing: settings.cameraFacing,
    );
  }

  ScreenShareCaptureOptions buildScreenShareCaptureOptions(
    VoiceSettingsState settings, {
    String? sourceId,
  }) {
    return screenShareCaptureOptionsFor(
      screenShareTarget(settings),
      sourceId: sourceId,
      captureAudio: settings.shareScreenAudio,
    );
  }

  VideoPublishOptions buildScreenSharePublishOptions(
    VoiceSettingsState settings,
  ) {
    final ScreenShareTarget target = screenShareTarget(settings);
    return VideoPublishOptions(
      videoCodec: preferredScreenShareVideoCodec(
        settings.preferredScreenShareCodec,
        av1OptIn: settings.screenShareAv1OptIn,
        hevcOptIn: settings.screenShareHevcOptIn,
      ),
      screenShareEncoding: VideoEncoding(
        maxBitrate: target.maxBitrate,
        maxFramerate: target.frameRate,
      ),
      simulcast: false,
      degradationPreference: target.degradationPreference,
    );
  }

  Future<void> enableCamera({
    required LocalParticipant participant,
    required CameraCaptureOptions options,
  }) async {
    final LocalTrackPublication? publication = participant
        .getTrackPublicationBySource(TrackSource.camera);
    if (publication != null) {
      final LocalTrack? track = publication.track;
      if (track is LocalVideoTrack && track.muted) {
        track.currentOptions = options;
      }
      await participant.setCameraEnabled(true, cameraCaptureOptions: options);
      return;
    }
    final LocalVideoTrack track = await LocalVideoTrack.createCameraTrack(
      options,
    );
    try {
      await participant.publishVideoTrack(track);
    } on Object {
      await _discardTrack(track);
      rethrow;
    }
  }

  Future<void> _discardTrack(LocalTrack track) async {
    try {
      await track.stop();
      await track.dispose();
    } on Object catch (error) {
      talker.warning('[Voice] Failed to discard capture track: $error');
    }
  }

  Future<bool> setScreenShareEnabled({
    required LocalParticipant participant,
    required Room room,
    required VoiceSettingsState settings,
    required bool enabled,
    bool captureScreenAudio = false,
    String? sourceId,
    void Function(Object? error)? onBroadcastSettled,
  }) async {
    if (!enabled) {
      _clearPendingIosBroadcast();
      await participant.setScreenShareEnabled(false);
      return false;
    }

    final ScreenShareCaptureOptions captureOptions =
        buildScreenShareCaptureOptions(settings, sourceId: sourceId);
    final VideoPublishOptions publishOptions = buildScreenSharePublishOptions(
      settings,
    );

    if (Platform.isIOS && !BroadcastManager().isBroadcasting) {
      await _requestIosBroadcast(
        participant: participant,
        room: room,
        captureOptions: captureOptions,
        publishOptions: publishOptions,
        settings: settings,
        onSettled: onBroadcastSettled,
      );
      return true;
    }

    if (participant.getTrackPublicationBySource(TrackSource.screenShareVideo) !=
        null) {
      await participant.setScreenShareEnabled(true);
      return false;
    }
    final List<LocalTrack> tracks = captureScreenAudio
        ? await LocalVideoTrack.createScreenShareTracksWithAudio(captureOptions)
        : <LocalTrack>[
            await LocalVideoTrack.createScreenShareTrack(captureOptions),
          ];
    try {
      for (final LocalTrack track in tracks) {
        if (track is LocalVideoTrack) {
          await participant.publishVideoTrack(
            track,
            publishOptions: publishOptions,
          );
        } else if (track is LocalAudioTrack) {
          await participant.publishAudioTrack(
            track,
            publishOptions: kScreenShareAudioPublishOptions,
          );
        }
      }
    } on Object {
      await participant.setScreenShareEnabled(false);
      for (final LocalTrack track in tracks) {
        await _discardTrack(track);
      }
      rethrow;
    }
    unawaited(
      applyScreenShareSender(participant: participant, settings: settings),
    );
    return false;
  }

  Future<void> applyScreenShareSender({
    required LocalParticipant participant,
    required VoiceSettingsState settings,
  }) async {
    final Track? track = participant
        .getTrackPublicationBySource(TrackSource.screenShareVideo)
        ?.track;
    final RTCRtpSender? sender = track?.sender;
    if (track == null || sender == null) {
      return;
    }
    final VideoDimensions? source =
        nativeMobileScreenCaptureDimensions() ??
        await readScreenShareSourceDimensions(
          sender.getStats,
          trackId: track.mediaStreamTrack.id,
        );
    await applyScreenShareSenderTarget(
      sender: sender,
      target: screenShareTarget(settings, source: source),
      source: source,
    );
  }

  Future<void> applyLiveScreenShareSettings({
    required Room room,
    required VoiceSettingsState settings,
  }) async {
    final LocalParticipant? participant = room.localParticipant;
    final Track? track = participant
        ?.getTrackPublicationBySource(TrackSource.screenShareVideo)
        ?.track;
    if (participant == null || track is! LocalVideoTrack) {
      return;
    }
    final VideoCaptureOptions current = track.currentOptions;
    final double frameRate = screenShareTarget(settings).frameRate.toDouble();
    if (canRestartScreenCaptureSilently &&
        current is ScreenShareCaptureOptions &&
        current.maxFrameRate != frameRate) {
      await refreshScreenShare(room: room, settings: settings);
      return;
    }
    await applyScreenShareSender(participant: participant, settings: settings);
  }

  Future<void> _requestIosBroadcast({
    required LocalParticipant participant,
    required Room room,
    required ScreenShareCaptureOptions captureOptions,
    required VideoPublishOptions publishOptions,
    required VoiceSettingsState settings,
    required void Function(Object? error)? onSettled,
  }) async {
    _clearPendingIosBroadcast();
    final BroadcastManager broadcast = BroadcastManager();
    void onBroadcastChanged() {
      if (!broadcast.isBroadcasting) {
        return;
      }
      _clearPendingIosBroadcast();
      if (!identical(room.localParticipant, participant) ||
          room.connectionState != ConnectionState.connected) {
        return;
      }
      unawaited(
        _publishIosBroadcast(
          participant: participant,
          captureOptions: captureOptions,
          publishOptions: publishOptions,
          settings: settings,
          onSettled: onSettled,
        ),
      );
    }

    _pendingIosBroadcastListener = onBroadcastChanged;
    broadcast
      ..shouldPublishTrack = false
      ..addListener(onBroadcastChanged);
    try {
      await broadcast.requestActivation();
    } on Object {
      _clearPendingIosBroadcast();
      rethrow;
    }
  }

  Future<void> _publishIosBroadcast({
    required LocalParticipant participant,
    required ScreenShareCaptureOptions captureOptions,
    required VideoPublishOptions publishOptions,
    required VoiceSettingsState settings,
    required void Function(Object? error)? onSettled,
  }) async {
    LocalVideoTrack? track;
    try {
      track = await LocalVideoTrack.createScreenShareTrack(captureOptions);
      await participant.publishVideoTrack(
        track,
        publishOptions: publishOptions,
      );
      await applyScreenShareSender(
        participant: participant,
        settings: settings,
      );
      onSettled?.call(null);
    } on Object catch (error) {
      await track?.dispose();
      unawaited(BroadcastManager().requestStop());
      onSettled?.call(error);
    }
  }

  static void clearPendingIosBroadcast() => _clearPendingIosBroadcast();

  static void _clearPendingIosBroadcast() {
    final VoidCallback? listener = _pendingIosBroadcastListener;
    if (listener == null) {
      return;
    }
    _pendingIosBroadcastListener = null;
    BroadcastManager()
      ..removeListener(listener)
      ..shouldPublishTrack = true;
  }

  Future<void> refreshScreenShare({
    required Room room,
    required VoiceSettingsState settings,
    String? sourceId,
  }) async {
    final LocalParticipant? participant = room.localParticipant;
    if (participant == null) {
      return;
    }
    final TrackPublication? publication = participant
        .getTrackPublicationBySource(TrackSource.screenShareVideo);
    if (publication == null) {
      return;
    }
    final Track? current = publication.track;
    final String? currentSourceId =
        current is LocalVideoTrack &&
            current.currentOptions is ScreenShareCaptureOptions
        ? current.currentOptions.deviceId
        : null;
    final bool captureScreenAudio =
        participant.getTrackPublicationBySource(TrackSource.screenShareAudio) !=
        null;
    await setScreenShareEnabled(
      participant: participant,
      room: room,
      settings: settings,
      enabled: false,
    );
    await setScreenShareEnabled(
      participant: participant,
      room: room,
      settings: settings,
      enabled: true,
      captureScreenAudio: captureScreenAudio,
      sourceId: sourceId ?? currentSourceId,
    );
  }

  Future<void> refreshMicrophone({
    required Room room,
    required VoiceSettingsState settings,
    required int channelBitrate,
  }) async {
    final LocalParticipant? participant = room.localParticipant;
    if (participant == null) {
      return;
    }
    final LocalAudioTrack? track = _microphoneTrack(participant);
    if (track == null || track.muted) {
      await setMicrophoneEnabled(
        room: room,
        settings: settings,
        enabled: true,
        channelBitrate: channelBitrate,
      );
      return;
    }
    final AudioCaptureOptions options = buildAudioCaptureOptions(settings);
    await voiceDeviceSelection.applyInput(options.deviceId);
    try {
      await track.restartTrack(options);
    } on Object {
      await participant.setMicrophoneEnabled(false);
      rethrow;
    }
    if (track.muted) {
      await track.stop();
      return;
    }
    await applyInputVolumeToMicrophone(
      participant: participant,
      inputVolumePercent: settings.inputVolume,
    );
    await applyMicrophonePublishSettings(
      room: room,
      channelBitrate: channelBitrate,
    );
  }

  Future<void> refreshCamera({
    required Room room,
    required VoiceSettingsState settings,
    required bool cameraEnabled,
  }) async {
    final Completer<void> done = Completer<void>();
    final Future<void> previous = _cameraRefreshInFlight;
    _cameraRefreshInFlight = done.future;
    try {
      await previous;
      await _applyCameraRefresh(
        room: room,
        settings: settings,
        cameraEnabled: cameraEnabled,
      );
    } finally {
      if (!done.isCompleted) {
        done.complete();
      }
    }
  }

  Future<void> _applyCameraRefresh({
    required Room room,
    required VoiceSettingsState settings,
    required bool cameraEnabled,
  }) async {
    final LocalParticipant? participant = room.localParticipant;
    if (participant == null) {
      return;
    }
    final CameraCaptureOptions options = buildCameraCaptureOptions(settings);
    if (!cameraEnabled) {
      await participant.setCameraEnabled(false, cameraCaptureOptions: options);
      return;
    }
    final LocalTrackPublication? publication = participant
        .getTrackPublicationBySource(TrackSource.camera);
    final LocalVideoTrack? track = publication?.track is LocalVideoTrack
        ? publication!.track! as LocalVideoTrack
        : null;
    if (track != null) {
      await _applyCameraOptionsToTrack(track: track, options: options);
      return;
    }
    await enableCamera(participant: participant, options: options);
  }

  Future<void> _applyCameraOptionsToTrack({
    required LocalVideoTrack track,
    required CameraCaptureOptions options,
  }) async {
    final VideoCaptureOptions current = track.currentOptions;
    if (current is CameraCaptureOptions) {
      if (cameraCaptureOptionsMatch(current, options)) {
        return;
      }
      if (isNativeMobileVoiceCameraPlatform() &&
          isCameraFacingOnlyChange(current: current, next: options)) {
        try {
          await Helper.switchCamera(track.mediaStreamTrack);
          track.currentOptions = current.copyWith(
            cameraPosition: options.cameraPosition,
          );
          return;
        } on Object catch (_) {}
      }
    }
    if (isMobileVoiceCameraPlatform()) {
      await track.setCameraPosition(options.cameraPosition);
      return;
    }
    await track.restartTrack(options);
  }

  Future<void> _applyLiveKitOutputRoutePreference(
    VoiceOutputRoute route,
  ) async {
    try {
      await AudioManager.instance.setSpeakerOutputPreferred(
        liveKitPrefersSpeaker(route),
      );
    } on Object catch (_) {}
  }

  Future<void> applySpeakerOutput({
    required VoiceSettingsState settings,
  }) async {
    if (await isExternalSystemVoiceCallActive()) {
      return;
    }
    if (!AudioManager.instance.canSwitchSpeakerphone) {
      return;
    }
    if (defaultTargetPlatform != TargetPlatform.android) {
      await _applyLiveKitOutputRoutePreference(settings.outputRoute);
      return;
    }
    final Set<VoiceOutputRoute> available =
        await readAvailableVoiceOutputRoutes();
    final VoiceOutputRoute route = resolveVoiceCallOutputRoute(
      preference: settings.outputRoute,
      override: settings.outputRouteOverride,
      available: available,
    );
    await applyNativeVoiceOutputRoute(
      route,
      deviceId: settings.outputRouteOverride == route
          ? settings.outputDeviceOverride
          : null,
      explicit: isExplicitVoiceOutputRoute(
        route: route,
        preference: settings.outputRoute,
        override: settings.outputRouteOverride,
      ),
    );
  }

  String? _resolveDeviceId(String deviceId) {
    if (deviceId == kDefaultVoiceDeviceId || deviceId.isEmpty) {
      return null;
    }
    return deviceId;
  }
}

@Riverpod(keepAlive: true)
VoiceSettingsApplicator voiceSettingsApplicator(Ref ref) {
  return VoiceSettingsApplicator(
    unavailableBackends: ref.watch(voiceNoiseFilterProvider),
    videoQualityCaps: ref.watch(instanceVideoQualityCapsProvider),
    deviceCaps: deviceVideoQualityCaps(
      nativeMobile: isFluxerNativeMobileOs,
      mobile: isFluxerMobileOs,
      p2p: false,
    ),
    screenShareBitrateCeilingBps: ref.watch(
      instanceScreenShareBitrateCeilingProvider,
    ),
    canChooseScreenShareBitrate: ref.watch(instanceHigherVideoQualityProvider),
  );
}
