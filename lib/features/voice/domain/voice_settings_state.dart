import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/voice/domain/output_route.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_cursor.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

enum VoiceProcessingMode {
  voice,
  studio,
  custom;

  static VoiceProcessingMode fromJson(String? value) {
    return VoiceProcessingMode.values.firstWhere(
      (VoiceProcessingMode mode) => mode.name == value,
      orElse: () => VoiceProcessingMode.voice,
    );
  }
}

enum NoiseSuppressionBackend {
  none,
  standard,
  gate,
  rnnoise,
  apple;

  static const Set<NoiseSuppressionBackend> native = <NoiseSuppressionBackend>{
    gate,
    rnnoise,
  };

  static List<NoiseSuppressionBackend> get available =>
      <NoiseSuppressionBackend>[
        for (final NoiseSuppressionBackend backend in values)
          if (backend != apple || isFluxerAppleOs) backend,
      ];

  static NoiseSuppressionBackend get recommended =>
      isFluxerAppleOs ? apple : rnnoise;

  NoiseSuppressionBackend get inEngine => switch (this) {
    gate || standard => rnnoise,
    none || rnnoise || apple => this,
  };

  NoiseSuppressionBackend get inWebRtc => this == apple ? rnnoise : this;

  bool get isNative => native.contains(this);

  bool get isEnhanced => this == rnnoise || this == apple;

  static NoiseSuppressionBackend? fromJson(String? value) {
    return NoiseSuppressionBackend.values.asNameMap()[value];
  }
}

enum CameraResolution {
  low,
  medium,
  high;

  static CameraResolution fromJson(String? value) {
    return CameraResolution.values.firstWhere(
      (CameraResolution resolution) => resolution.name == value,
      orElse: () => CameraResolution.medium,
    );
  }
}

enum ScreenshareResolution {
  low480p,
  medium,
  high,
  ultra,
  source;

  static ScreenshareResolution fromJson(String? value) {
    if (value == 'low_480p' || value == 'low_240p') {
      return ScreenshareResolution.low480p;
    }
    return ScreenshareResolution.values.firstWhere(
      (ScreenshareResolution resolution) => resolution.name == value,
      orElse: () => ScreenshareResolution.medium,
    );
  }

  String toJson() {
    if (this == ScreenshareResolution.low480p) {
      return 'low_480p';
    }
    return name;
  }
}

enum StreamingMode {
  gaming,
  screenshare,
  custom;

  static StreamingMode? fromJson(String? value) {
    return StreamingMode.values.asNameMap()[value];
  }
}

enum VoiceCameraFacing {
  front,
  back;

  static VoiceCameraFacing fromJson(String? value) {
    return VoiceCameraFacing.values.firstWhere(
      (VoiceCameraFacing facing) => facing.name == value,
      orElse: () => VoiceCameraFacing.front,
    );
  }

  VoiceCameraFacing switched() {
    return this == VoiceCameraFacing.front
        ? VoiceCameraFacing.back
        : VoiceCameraFacing.front;
  }
}

const String kDefaultVoiceDeviceId = 'default';
const String kSameAsVoiceDeviceId = 'same_as_voice';
const int kDefaultVoiceVolumePercent = 100;
const int kMinVoiceVolumePercent = 0;
const int kMaxVoiceVolumePercent = 200;
const int kMaxEngineVolumePercent = 800;
const int kMaxBalancePercent = 100;
const int kDefaultVideoFrameRate = 30;
const int kMinVideoFrameRate = 15;
const int kMaxVideoFrameRate = 120;
const int kDefaultVadThreshold = 50;

enum ScreenShareCodecPreference { auto, av1, h265, vp9, h264, vp8 }

const Set<String> kVoiceAccountSettingFields = <String>{
  'participantVolumes',
  'participantLocalMutes',
  'participantBalances',
  'streamAudioVolumes',
  'streamAudioMuted',
  'entranceSoundVolumes',
  'entranceSoundMutes',
  'showVoiceConnectionAvatarStack',
  'showVoiceConnectionId',
  'showConnectionVolumeControls',
  'prioritizeSpeakingParticipants',
};

class VoiceSettingsState {
  const VoiceSettingsState({
    this.inputDeviceId = kDefaultVoiceDeviceId,
    this.outputDeviceId = kDefaultVoiceDeviceId,
    this.streamOutputDeviceId = kSameAsVoiceDeviceId,
    this.videoDeviceId = kDefaultVoiceDeviceId,
    this.inputVolume = kDefaultVoiceVolumePercent,
    this.outputVolume = kDefaultVoiceVolumePercent,
    this.voiceProcessingMode = VoiceProcessingMode.voice,
    this.noiseSuppressionBackend,
    this.echoCancellation = true,
    this.autoGainControl = true,
    this.stereoMicrophone = false,
    this.inputChannels = const <String, EngineInputChannels>{},
    this.systemEffects = const <String, bool>{},
    this.warnWhenTalkingMuted = true,
    this.outputRoute = VoiceOutputRoute.speaker,
    this.outputRouteOverride,
    this.outputDeviceOverride,
    this.cameraResolution = CameraResolution.medium,
    this.cameraFacing = VoiceCameraFacing.front,
    this.mirrorCamera = true,
    this.screenshareResolution = ScreenshareResolution.medium,
    this.videoFrameRate = kDefaultVideoFrameRate,
    this.streamingMode = StreamingMode.screenshare,
    this.screenShareBitrate,
    this.participantVolumes = const <String, int>{},
    this.participantLocalMutes = const <String, bool>{},
    this.participantBalances = const <String, int>{},
    this.streamAudioVolumes = const <String, int>{},
    this.streamAudioMuted = const <String, bool>{},
    this.entranceSoundVolumes = const <String, int>{},
    this.entranceSoundMutes = const <String, bool>{},
    this.showVoiceConnectionAvatarStack = true,
    this.showVoiceConnectionId = true,
    this.showConnectionVolumeControls = false,
    this.preferredScreenShareCodec = ScreenShareCodecPreference.auto,
    this.screenShareEncoder = EngineEncoderPreference.automatic,
    this.screenShareCursor = ScreenShareCursor.automatic,
    this.warnAboutSoftwareEncoder = true,
    this.suppressNewDeviceAlerts = false,
    this.pauseOwnScreenSharePreviewOnUnfocus = true,
    this.prioritizeSpeakingParticipants = false,
    this.vadAutoSensitivity = true,
    this.vadThreshold = kDefaultVadThreshold,
    this.screenShareAv1OptIn = false,
    this.screenShareHevcOptIn = false,
    this.disableScreenSharePip = false,
    this.alwaysShowCallControls = false,
    this.shareScreenAudio = true,
    this.shareAudioMuted = false,
  });

  final String inputDeviceId;
  final String outputDeviceId;
  final String streamOutputDeviceId;
  final String videoDeviceId;
  final int inputVolume;
  final int outputVolume;
  final VoiceProcessingMode voiceProcessingMode;
  final NoiseSuppressionBackend? noiseSuppressionBackend;
  final bool echoCancellation;
  final bool autoGainControl;
  final bool stereoMicrophone;
  final Map<String, EngineInputChannels> inputChannels;
  final Map<String, bool> systemEffects;
  final bool warnWhenTalkingMuted;
  final VoiceOutputRoute outputRoute;
  final VoiceOutputRoute? outputRouteOverride;
  final int? outputDeviceOverride;
  final CameraResolution cameraResolution;
  final VoiceCameraFacing cameraFacing;
  final bool mirrorCamera;
  final ScreenshareResolution screenshareResolution;
  final int videoFrameRate;
  final StreamingMode streamingMode;
  final int? screenShareBitrate;
  final Map<String, int> participantVolumes;
  final Map<String, bool> participantLocalMutes;
  final Map<String, int> participantBalances;
  final Map<String, int> streamAudioVolumes;
  final Map<String, bool> streamAudioMuted;
  final Map<String, int> entranceSoundVolumes;
  final Map<String, bool> entranceSoundMutes;
  final bool showVoiceConnectionAvatarStack;
  final bool showVoiceConnectionId;
  final bool showConnectionVolumeControls;
  final ScreenShareCodecPreference preferredScreenShareCodec;
  final EngineEncoderPreference screenShareEncoder;
  final ScreenShareCursor screenShareCursor;
  final bool warnAboutSoftwareEncoder;
  final bool suppressNewDeviceAlerts;
  final bool pauseOwnScreenSharePreviewOnUnfocus;
  final bool prioritizeSpeakingParticipants;
  final bool vadAutoSensitivity;
  final int vadThreshold;
  final bool screenShareAv1OptIn;
  final bool screenShareHevcOptIn;
  final bool disableScreenSharePip;
  final bool alwaysShowCallControls;
  final bool shareScreenAudio;
  final bool shareAudioMuted;

  bool get shouldMirrorOwnCamera =>
      mirrorCamera && cameraFacing == VoiceCameraFacing.front;

  EngineInputChannels get activeInputChannels =>
      inputChannels[inputDeviceId] ?? EngineInputChannels.firstTwo;

  bool get usesSystemEffects => systemEffects[inputDeviceId] ?? false;

  VoiceSettingsState copyWith({
    String? inputDeviceId,
    String? outputDeviceId,
    String? streamOutputDeviceId,
    String? videoDeviceId,
    int? inputVolume,
    int? outputVolume,
    VoiceProcessingMode? voiceProcessingMode,
    NoiseSuppressionBackend? noiseSuppressionBackend,
    bool? echoCancellation,
    bool? autoGainControl,
    bool? stereoMicrophone,
    Map<String, EngineInputChannels>? inputChannels,
    Map<String, bool>? systemEffects,
    bool? warnWhenTalkingMuted,
    VoiceOutputRoute? outputRoute,
    VoiceOutputRoute? outputRouteOverride,
    int? outputDeviceOverride,
    bool clearOutputRouteOverride = false,
    CameraResolution? cameraResolution,
    VoiceCameraFacing? cameraFacing,
    bool? mirrorCamera,
    ScreenshareResolution? screenshareResolution,
    int? videoFrameRate,
    StreamingMode? streamingMode,
    int? screenShareBitrate,
    bool clearScreenShareBitrate = false,
    Map<String, int>? participantVolumes,
    Map<String, bool>? participantLocalMutes,
    Map<String, int>? participantBalances,
    Map<String, int>? streamAudioVolumes,
    Map<String, bool>? streamAudioMuted,
    Map<String, int>? entranceSoundVolumes,
    Map<String, bool>? entranceSoundMutes,
    bool? showVoiceConnectionAvatarStack,
    bool? showVoiceConnectionId,
    bool? showConnectionVolumeControls,
    ScreenShareCodecPreference? preferredScreenShareCodec,
    EngineEncoderPreference? screenShareEncoder,
    ScreenShareCursor? screenShareCursor,
    bool? warnAboutSoftwareEncoder,
    bool? suppressNewDeviceAlerts,
    bool? pauseOwnScreenSharePreviewOnUnfocus,
    bool? prioritizeSpeakingParticipants,
    bool? vadAutoSensitivity,
    int? vadThreshold,
    bool? screenShareAv1OptIn,
    bool? screenShareHevcOptIn,
    bool? disableScreenSharePip,
    bool? alwaysShowCallControls,
    bool? shareScreenAudio,
    bool? shareAudioMuted,
  }) {
    return VoiceSettingsState(
      inputDeviceId: inputDeviceId ?? this.inputDeviceId,
      outputDeviceId: outputDeviceId ?? this.outputDeviceId,
      streamOutputDeviceId: streamOutputDeviceId ?? this.streamOutputDeviceId,
      videoDeviceId: videoDeviceId ?? this.videoDeviceId,
      inputVolume: inputVolume ?? this.inputVolume,
      outputVolume: outputVolume ?? this.outputVolume,
      voiceProcessingMode: voiceProcessingMode ?? this.voiceProcessingMode,
      noiseSuppressionBackend:
          noiseSuppressionBackend ?? this.noiseSuppressionBackend,
      echoCancellation: echoCancellation ?? this.echoCancellation,
      autoGainControl: autoGainControl ?? this.autoGainControl,
      stereoMicrophone: stereoMicrophone ?? this.stereoMicrophone,
      inputChannels: inputChannels ?? this.inputChannels,
      systemEffects: systemEffects ?? this.systemEffects,
      warnWhenTalkingMuted: warnWhenTalkingMuted ?? this.warnWhenTalkingMuted,
      outputRoute: outputRoute ?? this.outputRoute,
      outputRouteOverride: clearOutputRouteOverride
          ? null
          : outputRouteOverride ?? this.outputRouteOverride,
      outputDeviceOverride: clearOutputRouteOverride
          ? null
          : outputDeviceOverride ?? this.outputDeviceOverride,
      cameraResolution: cameraResolution ?? this.cameraResolution,
      cameraFacing: cameraFacing ?? this.cameraFacing,
      mirrorCamera: mirrorCamera ?? this.mirrorCamera,
      screenshareResolution:
          screenshareResolution ?? this.screenshareResolution,
      videoFrameRate: videoFrameRate ?? this.videoFrameRate,
      streamingMode: streamingMode ?? this.streamingMode,
      screenShareBitrate: clearScreenShareBitrate
          ? null
          : screenShareBitrate ?? this.screenShareBitrate,
      participantVolumes: participantVolumes ?? this.participantVolumes,
      participantLocalMutes:
          participantLocalMutes ?? this.participantLocalMutes,
      participantBalances: participantBalances ?? this.participantBalances,
      streamAudioVolumes: streamAudioVolumes ?? this.streamAudioVolumes,
      streamAudioMuted: streamAudioMuted ?? this.streamAudioMuted,
      entranceSoundVolumes: entranceSoundVolumes ?? this.entranceSoundVolumes,
      entranceSoundMutes: entranceSoundMutes ?? this.entranceSoundMutes,
      showVoiceConnectionAvatarStack:
          showVoiceConnectionAvatarStack ?? this.showVoiceConnectionAvatarStack,
      showVoiceConnectionId:
          showVoiceConnectionId ?? this.showVoiceConnectionId,
      showConnectionVolumeControls:
          showConnectionVolumeControls ?? this.showConnectionVolumeControls,
      preferredScreenShareCodec:
          preferredScreenShareCodec ?? this.preferredScreenShareCodec,
      screenShareEncoder: screenShareEncoder ?? this.screenShareEncoder,
      screenShareCursor: screenShareCursor ?? this.screenShareCursor,
      warnAboutSoftwareEncoder:
          warnAboutSoftwareEncoder ?? this.warnAboutSoftwareEncoder,
      suppressNewDeviceAlerts:
          suppressNewDeviceAlerts ?? this.suppressNewDeviceAlerts,
      pauseOwnScreenSharePreviewOnUnfocus:
          pauseOwnScreenSharePreviewOnUnfocus ??
          this.pauseOwnScreenSharePreviewOnUnfocus,
      prioritizeSpeakingParticipants:
          prioritizeSpeakingParticipants ?? this.prioritizeSpeakingParticipants,
      vadAutoSensitivity: vadAutoSensitivity ?? this.vadAutoSensitivity,
      vadThreshold: vadThreshold ?? this.vadThreshold,
      screenShareAv1OptIn: screenShareAv1OptIn ?? this.screenShareAv1OptIn,
      screenShareHevcOptIn: screenShareHevcOptIn ?? this.screenShareHevcOptIn,
      disableScreenSharePip:
          disableScreenSharePip ?? this.disableScreenSharePip,
      alwaysShowCallControls:
          alwaysShowCallControls ?? this.alwaysShowCallControls,
      shareScreenAudio: shareScreenAudio ?? this.shareScreenAudio,
      shareAudioMuted: shareAudioMuted ?? this.shareAudioMuted,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'inputDeviceId': inputDeviceId,
      'outputDeviceId': outputDeviceId,
      'streamOutputDeviceId': streamOutputDeviceId,
      'videoDeviceId': videoDeviceId,
      'inputVolume': inputVolume,
      'outputVolume': outputVolume,
      'voiceProcessingMode': voiceProcessingMode.name,
      'noiseSuppressionBackend': noiseSuppressionBackend?.name,
      'echoCancellation': echoCancellation,
      'autoGainControl': autoGainControl,
      'stereoMicrophone': stereoMicrophone,
      'inputChannels': inputChannels.map(
        (String id, EngineInputChannels channels) =>
            MapEntry<String, String>(id, channels.name),
      ),
      'systemEffects': systemEffects,
      'warnWhenTalkingMuted': warnWhenTalkingMuted,
      'outputRoute': outputRoute.name,
      'cameraResolution': cameraResolution.name,
      'cameraFacing': cameraFacing.name,
      'mirrorCamera': mirrorCamera,
      'screenshareResolution': screenshareResolution.toJson(),
      'videoFrameRate': videoFrameRate,
      'streamingMode': streamingMode.name,
      'screenShareBitrate': screenShareBitrate,
      'participantVolumes': participantVolumes,
      'participantLocalMutes': participantLocalMutes,
      'participantBalances': participantBalances,
      'streamAudioVolumes': streamAudioVolumes,
      'streamAudioMuted': streamAudioMuted,
      'entranceSoundVolumes': entranceSoundVolumes,
      'entranceSoundMutes': entranceSoundMutes,
      'showVoiceConnectionAvatarStack': showVoiceConnectionAvatarStack,
      'showVoiceConnectionId': showVoiceConnectionId,
      'showConnectionVolumeControls': showConnectionVolumeControls,
      'preferredScreenShareCodec': preferredScreenShareCodec.name,
      'screenShareEncoder': screenShareEncoder.name,
      'screenShareCursor': screenShareCursor.name,
      'warnAboutSoftwareEncoder': warnAboutSoftwareEncoder,
      'suppressNewDeviceAlerts': suppressNewDeviceAlerts,
      'pauseOwnScreenSharePreviewOnUnfocus':
          pauseOwnScreenSharePreviewOnUnfocus,
      'prioritizeSpeakingParticipants': prioritizeSpeakingParticipants,
      'vadAutoSensitivity': vadAutoSensitivity,
      'vadThreshold': vadThreshold,
      'screenShareAv1OptIn': screenShareAv1OptIn,
      'screenShareHevcOptIn': screenShareHevcOptIn,
      'disableScreenSharePip': disableScreenSharePip,
      'alwaysShowCallControls': alwaysShowCallControls,
      'shareScreenAudio': shareScreenAudio,
      'shareAudioMuted': shareAudioMuted,
    };
  }

  Map<String, Object?> deviceJson() => toJson()
    ..removeWhere(
      (String field, _) => kVoiceAccountSettingFields.contains(field),
    );

  Map<String, Object?> accountJson() => toJson()
    ..removeWhere(
      (String field, _) => !kVoiceAccountSettingFields.contains(field),
    );

  static VoiceSettingsState? tryFromJson(Map<String, Object?> json) {
    try {
      return VoiceSettingsState.fromJson(json);
    } on Object {
      return null;
    }
  }

  factory VoiceSettingsState.fromJson(Map<String, Object?> json) {
    return VoiceSettingsState(
      inputDeviceId: json['inputDeviceId'] as String? ?? kDefaultVoiceDeviceId,
      outputDeviceId:
          json['outputDeviceId'] as String? ?? kDefaultVoiceDeviceId,
      streamOutputDeviceId:
          json['streamOutputDeviceId'] as String? ?? kSameAsVoiceDeviceId,
      videoDeviceId: json['videoDeviceId'] as String? ?? kDefaultVoiceDeviceId,
      inputVolume: _clampVolume(json['inputVolume']),
      outputVolume: _clampVolume(json['outputVolume']),
      voiceProcessingMode: VoiceProcessingMode.fromJson(
        json['voiceProcessingMode'] as String?,
      ),
      noiseSuppressionBackend: _resolveNoiseSuppressionBackend(json),
      echoCancellation: json['echoCancellation'] as bool? ?? true,
      autoGainControl: json['autoGainControl'] as bool? ?? true,
      stereoMicrophone: json['stereoMicrophone'] as bool? ?? false,
      inputChannels: _parseInputChannels(json['inputChannels']),
      systemEffects: _parseStreamAudioMuted(json['systemEffects']),
      warnWhenTalkingMuted: json['warnWhenTalkingMuted'] as bool? ?? true,
      outputRoute: _outputRouteFromJson(json),
      cameraResolution: CameraResolution.fromJson(
        json['cameraResolution'] as String?,
      ),
      cameraFacing: VoiceCameraFacing.fromJson(json['cameraFacing'] as String?),
      mirrorCamera: json['mirrorCamera'] as bool? ?? true,
      screenshareResolution: ScreenshareResolution.fromJson(
        json['screenshareResolution'] as String?,
      ),
      videoFrameRate: _clampFrameRate(json['videoFrameRate']),
      streamingMode: _streamingModeFromJson(json),
      screenShareBitrate: _screenShareBitrateFromJson(
        json['screenShareBitrate'],
      ),
      participantVolumes: _parseRemoteVolumes(json['participantVolumes']),
      participantLocalMutes: _parseStreamAudioMuted(
        json['participantLocalMutes'],
      ),
      participantBalances: _parsePercents(
        json['participantBalances'],
        clampBalancePercent,
      ),
      streamAudioVolumes: _parseRemoteVolumes(json['streamAudioVolumes']),
      streamAudioMuted: _parseStreamAudioMuted(json['streamAudioMuted']),
      entranceSoundVolumes: _parsePercents(
        json['entranceSoundVolumes'],
        clampVoiceVolumePercent,
      ),
      entranceSoundMutes: _parseStreamAudioMuted(json['entranceSoundMutes']),
      showVoiceConnectionAvatarStack:
          json['showVoiceConnectionAvatarStack'] as bool? ?? true,
      showVoiceConnectionId: json['showVoiceConnectionId'] as bool? ?? true,
      showConnectionVolumeControls:
          json['showConnectionVolumeControls'] as bool? ?? false,
      preferredScreenShareCodec: _screenShareCodecFromJson(
        json['preferredScreenShareCodec'] as String?,
      ),
      screenShareEncoder:
          EngineEncoderPreference.values
              .asNameMap()[json['screenShareEncoder']] ??
          EngineEncoderPreference.automatic,
      screenShareCursor:
          ScreenShareCursor.values.asNameMap()[json['screenShareCursor']] ??
          ScreenShareCursor.automatic,
      warnAboutSoftwareEncoder:
          json['warnAboutSoftwareEncoder'] as bool? ?? true,
      suppressNewDeviceAlerts:
          json['suppressNewDeviceAlerts'] as bool? ?? false,
      pauseOwnScreenSharePreviewOnUnfocus:
          json['pauseOwnScreenSharePreviewOnUnfocus'] as bool? ?? true,
      prioritizeSpeakingParticipants:
          json['prioritizeSpeakingParticipants'] as bool? ?? false,
      vadAutoSensitivity: json['vadAutoSensitivity'] as bool? ?? true,
      vadThreshold:
          ((json['vadThreshold'] as num?)?.round() ?? kDefaultVadThreshold)
              .clamp(0, 100),
      screenShareAv1OptIn: json['screenShareAv1OptIn'] as bool? ?? false,
      screenShareHevcOptIn: json['screenShareHevcOptIn'] as bool? ?? false,
      disableScreenSharePip: json['disableScreenSharePip'] as bool? ?? false,
      alwaysShowCallControls: json['alwaysShowCallControls'] as bool? ?? false,
      shareScreenAudio: json['shareScreenAudio'] as bool? ?? true,
      shareAudioMuted: json['shareAudioMuted'] as bool? ?? false,
    );
  }
}

Map<String, Object?> changedVoiceFields(
  Map<String, Object?> previous,
  Map<String, Object?> next,
) => <String, Object?>{
  for (final MapEntry<String, Object?> entry in next.entries)
    if (!_isSameSetting(entry.value, previous[entry.key]))
      entry.key: entry.value,
};

bool _isSameSetting(Object? first, Object? second) => switch ((first, second)) {
  (final Map<String, Object?> first, final Map<String, Object?> second) =>
    mapEquals(first, second),
  _ => first == second,
};

ScreenShareCodecPreference _screenShareCodecFromJson(String? value) {
  return ScreenShareCodecPreference.values.firstWhere(
    (ScreenShareCodecPreference codec) => codec.name == value,
    orElse: () => ScreenShareCodecPreference.auto,
  );
}

Map<String, bool> _parseStreamAudioMuted(Object? value) {
  if (value is! Map<Object?, Object?>) {
    return const <String, bool>{};
  }
  final Map<String, bool> parsed = <String, bool>{};
  for (final MapEntry<Object?, Object?> entry in value.entries) {
    final String? streamKey = entry.key?.toString();
    if (streamKey == null || streamKey.isEmpty) {
      continue;
    }
    if (entry.value is! bool) {
      continue;
    }
    parsed[streamKey] = entry.value! as bool;
  }
  return parsed;
}

VoiceOutputRoute _outputRouteFromJson(Map<String, Object?> json) {
  final Object? storedRoute = json['outputRoute'];
  if (storedRoute is String) {
    return voiceOutputRouteFromName(storedRoute);
  }
  final Object? storedSpeaker = json['preferSpeakerOutput'];
  return voiceOutputRouteFromSpeakerPreference(
    preferSpeaker: storedSpeaker is bool ? storedSpeaker : null,
  );
}

Map<String, EngineInputChannels> _parseInputChannels(Object? value) {
  final Map<String, EngineInputChannels> known = EngineInputChannels.values
      .asNameMap();
  return value is Map<Object?, Object?>
      ? <String, EngineInputChannels>{
          for (final MapEntry<Object?, Object?> entry in value.entries)
            '${entry.key}': ?known[entry.value],
        }
      : const <String, EngineInputChannels>{};
}

Map<String, int> _parseRemoteVolumes(Object? value) =>
    _parsePercents(value, clampRemoteVolumePercent);

Map<String, int> _parsePercents(Object? value, int Function(int) clamp) {
  if (value is! Map<Object?, Object?>) {
    return const <String, int>{};
  }
  final Map<String, int> parsed = <String, int>{};
  for (final MapEntry<Object?, Object?> entry in value.entries) {
    final String? userId = entry.key?.toString();
    if (userId == null || userId.isEmpty) {
      continue;
    }
    if (entry.value is! num) {
      continue;
    }
    parsed[userId] = clamp((entry.value! as num).round());
  }
  return parsed;
}

NoiseSuppressionBackend? _resolveNoiseSuppressionBackend(
  Map<String, Object?> json,
) {
  if (json.containsKey('noiseSuppressionBackend')) {
    return NoiseSuppressionBackend.fromJson(
      json['noiseSuppressionBackend'] as String?,
    );
  }
  final String? tier = json['noiseSuppressionTier'] as String?;
  if (tier != null) {
    return tier == 'enhanced' ? null : NoiseSuppressionBackend.fromJson(tier);
  }
  final bool deepFilter =
      json['deepFilterNoiseSuppression'] as bool? ??
      json['deepFilterNoiseSuppressionPrefV2'] as bool? ??
      true;
  if (deepFilter) {
    return null;
  }
  final bool standard = json['noiseSuppression'] as bool? ?? true;
  return standard
      ? NoiseSuppressionBackend.standard
      : NoiseSuppressionBackend.none;
}

int _clampVolume(Object? value) {
  if (value is! num) {
    return kDefaultVoiceVolumePercent;
  }
  return value.round().clamp(kMinVoiceVolumePercent, kMaxVoiceVolumePercent);
}

int _clampFrameRate(Object? value) {
  if (value is! num) {
    return kDefaultVideoFrameRate;
  }
  return value.round().clamp(kMinVideoFrameRate, kMaxVideoFrameRate);
}

StreamingMode _streamingModeFromJson(Map<String, Object?> json) {
  final StreamingMode? stored = StreamingMode.fromJson(
    json['streamingMode'] as String?,
  );
  if (stored != null) {
    return stored;
  }
  final bool hasCustomQuality =
      json['screenshareResolution'] != null || json['videoFrameRate'] != null;
  return hasCustomQuality ? StreamingMode.custom : StreamingMode.screenshare;
}

int? _screenShareBitrateFromJson(Object? value) {
  if (value is! num || !value.isFinite || value <= 0) {
    return null;
  }
  return value.round();
}

int clampVoiceVolumePercent(int value) {
  return value.clamp(kMinVoiceVolumePercent, kMaxVoiceVolumePercent);
}

int clampRemoteVolumePercent(int value) {
  return value.clamp(kMinVoiceVolumePercent, kMaxEngineVolumePercent);
}

int clampBalancePercent(int value) {
  return value.clamp(-kMaxBalancePercent, kMaxBalancePercent);
}
