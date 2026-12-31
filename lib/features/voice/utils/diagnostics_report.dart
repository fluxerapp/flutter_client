import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart'
    show RTCRtpReceiver, RTCRtpSender, StatsReport;
import 'package:fluxer_app/core/build/app_diagnostic_clipboard_text.dart';
import 'package:fluxer_app/core/providers/app_runtime_info_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/microphone_status_provider.dart';
import 'package:fluxer_app/features/voice/providers/noise_filter_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_peer.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_app/features/voice/utils/audio/processing_profile.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';
import 'package:fluxer_voice/fluxer_voice.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:livekit_client/livekit_client.dart' hide TimeoutException;

const Duration _kCollectTimeout = Duration(seconds: 3);

const Set<String> _kKeptStatsTypes = <String>{
  'candidate-pair',
  'inbound-rtp',
  'outbound-rtp',
  'remote-inbound-rtp',
  'remote-outbound-rtp',
  'codec',
  'transport',
  'local-candidate',
  'remote-candidate',
  'media-source',
};

const Set<String> _kRedactedCandidateKeys = <String>{
  'address',
  'ip',
  'relatedAddress',
  'url',
  'usernameFragment',
};

typedef VoiceDiagnosticsStatsSource = Future<List<StatsReport>> Function();

Future<Map<String, Object?>> collectVoiceDiagnostics({
  required VoiceSessionState session,
  required VoiceConnectionStats connectionStats,
  required VoiceSettingsState settings,
  required Future<AppRuntimeInfo> Function() appInfo,
  Future<List<MediaDevice>> Function()? enumerateDevices,
  Future<Object?> Function()? audioRoute,
  Future<Object?> Function()? noiseFilter,
  Set<NoiseSuppressionBackend> unavailableBackends =
      const <NoiseSuppressionBackend>{},
  bool usesSystemProcessing = false,
  Map<String, VoiceDiagnosticsStatsSource>? statsSources,
  DateTime? now,
  Duration timeout = _kCollectTimeout,
}) async {
  final DateTime createdAt = (now ?? DateTime.now()).toUtc();
  final Future<List<MediaDevice>> Function() devices =
      enumerateDevices ?? Hardware.instance.enumerateDevices;
  final Map<String, VoiceDiagnosticsStatsSource> sources =
      statsSources ?? voiceDiagnosticsStatsSources(session);
  final Future<Object?> Function() route =
      audioRoute ?? readVoiceAudioRouteDiagnostics;
  final Future<Object?> Function() filter =
      noiseFilter ?? readVoiceNoiseFilterDiagnostics;
  final (
    Object? app,
    Object? mediaDevices,
    Object? webrtc,
    Object? audioRouteJson,
    Object? noiseFilterJson,
  ) = await (
    _withTimeout('app info', () async {
      final AppRuntimeInfo info = await appInfo();
      return _appInfoJson(info);
    }, timeout),
    _withTimeout('media devices', () async {
      return _mediaDevicesJson(await devices(), settings);
    }, timeout),
    _collectWebRtc(sources, timeout),
    _withTimeout('audio route', route, timeout),
    _withTimeout('noise filter', filter, timeout),
  ).wait;
  return <String, Object?>{
    'schemaVersion': 1,
    'createdAt': createdAt.toIso8601String(),
    'client': 'flutter',
    'app': app,
    'platform': <String, Object?>{
      'os': Platform.operatingSystem,
      'osVersion': Platform.operatingSystemVersion,
      'processors': Platform.numberOfProcessors,
      'locale': Platform.localeName,
    },
    'voiceSession': _safe(() => _sessionJson(session)),
    'connectionStats': _safe(() => _connectionStatsJson(connectionStats)),
    'voiceSettings': _safe(() => _settingsJson(settings)),
    'mediaDevices': mediaDevices,
    'audioRoute': audioRouteJson,
    'audioProcessing': _safe(
      () => <String, Object?>{
        ..._audioProcessingJson(settings, unavailableBackends),
        'usesSystemProcessing': usesSystemProcessing,
      },
    ),
    'noiseFilter': noiseFilterJson,
    'webrtc': webrtc,
  };
}

Future<Object?> readVoiceAudioRouteDiagnostics() async {
  if (!Platform.isAndroid) {
    return null;
  }
  final FluxerVoiceAudioSession session = FluxerVoiceAudioSession.instance;
  return <String, Object?>{
    'dartOwners': session.owners.toList(),
    'native': await session.diagnostics(),
  };
}

Future<Object?> readVoiceNoiseFilterDiagnostics() async {
  final NativeNoiseFilterStatus? status = await FluxerNoiseFilter.instance
      .status();
  if (status == null) {
    return null;
  }
  return <String, Object?>{
    'attached': status.attached,
    'backend': status.backend.name,
    'sampleRate': status.sampleRate,
    'frames': status.frames,
    'bypassedFrames': status.bypassedFrames,
    'recoveredFrames': status.recoveredFrames,
    'averageMicros': status.averageMicros,
    'maxMicros': status.maxMicros,
  };
}

Map<String, Object?> _audioProcessingJson(
  VoiceSettingsState settings,
  Set<NoiseSuppressionBackend> unavailableBackends,
) {
  final ResolvedVoiceProcessing processing = resolveVoiceProcessing(
    settings: settings,
    unavailableBackends: unavailableBackends,
  );
  return <String, Object?>{
    'requestedBackend': requestedNoiseSuppressionBackend(settings).name,
    'effectiveBackend': processing.backend.name,
    'echoCancellation': processing.echoCancellation,
    'autoGainControl': processing.autoGainControl,
  };
}

String encodeVoiceDiagnostics(Map<String, Object?> payload) {
  return const JsonEncoder.withIndent('  ').convert(_sanitize(payload));
}

Map<String, VoiceDiagnosticsStatsSource> voiceDiagnosticsStatsSources(
  VoiceSessionState session,
) {
  final Map<String, VoiceDiagnosticsStatsSource> sources =
      <String, VoiceDiagnosticsStatsSource>{};
  final VoiceMeshTransport? mesh = session.mesh;
  if (mesh != null) {
    for (final VoiceMeshPeer peer in mesh.peers.toList()) {
      sources['peer:${peer.remoteUserId}'] = peer.getStats;
    }
    return sources;
  }
  final Room? room = session.liveKitRoom;
  if (room == null) {
    return sources;
  }
  final LocalParticipant? local = room.localParticipant;
  if (local != null) {
    for (final LocalTrackPublication<LocalTrack> publication
        in local.trackPublications.values) {
      final RTCRtpSender? sender = publication.track?.sender;
      if (sender != null) {
        sources['local:${publication.source.name}:${publication.sid}'] =
            sender.getStats;
      }
    }
  }
  for (final RemoteParticipant participant in room.remoteParticipants.values) {
    for (final RemoteTrackPublication<RemoteTrack> publication
        in participant.trackPublications.values) {
      final RTCRtpReceiver? receiver = publication.track?.receiver;
      if (receiver != null) {
        sources['remote:${participant.identity}:${publication.source.name}'] =
            receiver.getStats;
      }
    }
  }
  return sources;
}

Future<String> buildVoiceDiagnosticsJson(ProviderContainer container) async {
  Map<String, Object?> payload;
  try {
    payload = await collectVoiceDiagnostics(
      session: container.read(voiceSessionProvider),
      connectionStats: container.read(voiceConnectionStatsProvider),
      settings: container.read(voiceSettingsProvider),
      unavailableBackends: container.read(voiceNoiseFilterProvider),
      usesSystemProcessing: container
          .read(microphoneStatusProvider)
          .usesSystemProcessing,
      appInfo: () => container.read(appRuntimeInfoProvider.future),
    );
  } on Object catch (error) {
    payload = <String, Object?>{
      'schemaVersion': 1,
      'createdAt': DateTime.now().toUtc().toIso8601String(),
      'client': 'flutter',
      'error': error.toString(),
    };
  }
  return encodeVoiceDiagnostics(payload);
}

Future<void> copyVoiceDiagnostics(BuildContext context) async {
  final BuildContext host = Navigator.of(context, rootNavigator: true).context;
  final String message = FluxerLocalizations.of(host).voiceDiagnosticsCopied;
  final String json = await buildVoiceDiagnosticsJson(
    ProviderScope.containerOf(host, listen: false),
  );
  if (!host.mounted) {
    return;
  }
  await copyToClipboard(context: host, value: json, message: message);
}

Future<Object?> _withTimeout(
  String label,
  Future<Object?> Function() task,
  Duration timeout,
) async {
  try {
    return await task().timeout(timeout);
  } on TimeoutException {
    return <String, Object?>{
      'error': '$label timed out after ${timeout.inMilliseconds}ms',
    };
  } on Object catch (error) {
    return <String, Object?>{'error': '$label failed: $error'};
  }
}

Object? _safe(Object? Function() collect) {
  try {
    return collect();
  } on Object catch (error) {
    return <String, Object?>{'error': error.toString()};
  }
}

Map<String, Object?> _appInfoJson(AppRuntimeInfo info) {
  return <String, Object?>{
    'summary': _safe(() => formatAppDiagnosticClipboardText(info)),
    'packageName': info.packageName,
    'version': info.version,
    'buildNumber': info.buildNumber,
    'environment': info.environment.name,
    'pushProvider': info.pushProvider.name,
    'buildTimestamp': info.buildTimestamp,
    'deviceModel': info.deviceModel,
    'osVersion': info.osVersionLabel,
  };
}

Map<String, Object?> _sessionJson(VoiceSessionState session) {
  final Room? room = session.liveKitRoom;
  final VoiceMeshTransport? mesh = session.mesh;
  final EngineTransport? engine = session.engine;
  return <String, Object?>{
    'isConnecting': session.isConnecting,
    'isConnected': session.isConnected,
    'isReconnecting': session.isReconnecting,
    'isInVoice': session.isInVoice,
    'connectFailed': session.connectFailed,
    'errorMessage': session.errorMessage,
    'guildId': session.guildId,
    'channelId': session.channelId,
    'voiceServerEndpoint': session.voiceServerEndpoint,
    'connectionId': session.activeConnectionId,
    'transport': mesh != null
        ? 'p2p'
        : engine != null
        ? 'fluxer_voice'
        : room != null
        ? 'livekit'
        : null,
    'e2ee':
        session.e2eeKey != null ||
        engine != null &&
            (engine.call.privacyCode != null ||
                engine.call.isAlone && !engine.call.grant.stage),
    if (room != null) 'room': _safe(() => _roomJson(room)),
    if (mesh != null) 'mesh': _safe(() => _meshJson(mesh)),
    if (engine != null) 'engine': _safe(() => _engineJson(engine)),
  };
}

Map<String, Object?> _roomJson(Room room) {
  final LocalParticipant? local = room.localParticipant;
  return <String, Object?>{
    'connectionState': room.connectionState.name,
    'name': room.name,
    'serverVersion': room.serverVersion,
    'serverRegion': room.serverRegion,
    'localParticipant': local == null ? null : _participantJson(local),
    'remoteParticipantCount': room.remoteParticipants.length,
    'remoteParticipants': <Object?>[
      for (final RemoteParticipant participant
          in room.remoteParticipants.values)
        _participantJson(participant),
    ],
  };
}

Map<String, Object?> _participantJson(Participant participant) {
  return <String, Object?>{
    'identity': participant.identity,
    'sid': participant.sid,
    'connectionQuality': participant.connectionQuality.name,
    'isSpeaking': participant.isSpeaking,
    'audioLevel': participant.audioLevel,
    'tracks': <Object?>[
      for (final TrackPublication publication
          in participant.trackPublications.values)
        <String, Object?>{
          'sid': publication.sid,
          'kind': publication.kind.name,
          'source': publication.source.name,
          'muted': publication.muted,
          'subscribed': publication.subscribed,
          'mimeType': publication.mimeType,
          'simulcasted': publication.simulcasted,
          if (publication.dimensions case final VideoDimensions size)
            'dimensions': '${size.width}x${size.height}',
        },
    ],
  };
}

Map<String, Object?> _meshJson(VoiceMeshTransport mesh) {
  return <String, Object?>{
    'peerCount': mesh.peers.length,
    'peers': <Object?>[
      for (final VoiceMeshPeer peer in mesh.peers)
        <String, Object?>{
          'userId': peer.remoteUserId,
          'connectionId': peer.identity,
          'status': peer.status.name,
          'directConnectionFailed': peer.directConnectionFailed,
          'hasCamera': peer.hasCamera,
          'hasScreenShare': peer.hasScreenShare,
          'hasScreenShareAudio': peer.hasScreenShareAudio,
        },
    ],
  };
}

Map<String, Object?> _engineJson(EngineTransport engine) {
  return <String, Object?>{
    'connectionState': engine.call.state.name,
    'stage': engine.call.grant.stage,
    'region': engine.region,
    'roundTripMs': engine.quality.roundTripMs,
    'packetLossPercent': engine.quality.packetLoss,
    'audioDropoutsPercent': engine.quality.audioDropouts,
    'audioDelayMs': engine.quality.audioDelayMs,
    'videoFreezes': engine.quality.video?.freezes,
    'videoFramerate': engine.quality.video?.framerate?.round(),
    'participantCount': engine.participantCount,
    'isCameraOn': engine.isCameraOn,
    'hasScreenShare': engine.hasScreenShare,
    'directMode': engine.call.direct?.mode.name,
    'directRelayed': engine.call.direct?.relayed,
    'directNotice': engine.call.direct?.notice?.name,
  };
}

Map<String, Object?> _connectionStatsJson(VoiceConnectionStats stats) {
  return <String, Object?>{
    'currentLatencyMs': stats.currentLatencyMs,
    'averageLatencyMs': stats.averageLatencyMs,
    'latencyHistory': stats.latencyHistory,
    'sessionDurationSeconds': stats.sessionDuration?.inSeconds,
    'participantCount': stats.participantCount,
    'jitterMs': stats.jitterMs ?? stats.quality?.jitterMs,
    'packetLossPercent': stats.quality?.packetLoss,
    'audioDropoutsPercent': stats.quality?.audioDropouts,
    'audioDelayMs': stats.quality?.audioDelayMs,
    'videoFreezes': stats.quality?.video?.freezes,
    'videoFramerate': stats.quality?.video?.framerate,
    'sendBandwidthBps': stats.sendBandwidthBps,
    'receiveBandwidthBps': stats.receiveBandwidthBps,
    'cameraEncoder': _encoderJson(stats.encoders.camera),
    'screenEncoder': _encoderJson(stats.encoders.screen),
  };
}

Map<String, Object?>? _encoderJson(EngineVideoEncoder? encoder) =>
    encoder == null
    ? null
    : <String, Object?>{
        'codec': encoder.codec.name,
        'hardware': encoder.hardware,
      };

Map<String, Object?> _settingsJson(VoiceSettingsState settings) {
  final Map<String, Object?> json = Map<String, Object?>.of(settings.toJson());
  for (final String key in <String>[
    'inputDeviceId',
    'outputDeviceId',
    'videoDeviceId',
  ]) {
    final Object? value = json[key];
    json[key] = value == kDefaultVoiceDeviceId ? value : 'custom';
  }
  json['streamOutputDeviceId'] = switch (settings.streamOutputDeviceId) {
    final String id
        when id == kSameAsVoiceDeviceId || id == kDefaultVoiceDeviceId =>
      id,
    _ => 'custom',
  };
  json['inputChannels'] = settings.activeInputChannels.name;
  json['systemEffects'] = settings.usesSystemEffects;
  json['participantVolumes'] = settings.participantVolumes.length;
  json['participantBalances'] = settings.participantBalances.length;
  json['entranceSoundVolumes'] = settings.entranceSoundVolumes.length;
  json['entranceSoundMutes'] = settings.entranceSoundMutes.length;
  json['participantLocalMutes'] = settings.participantLocalMutes.length;
  json['streamAudioVolumes'] = settings.streamAudioVolumes.length;
  json['streamAudioMuted'] = settings.streamAudioMuted.length;
  json['outputRouteOverride'] = settings.outputRouteOverride?.name;
  json['outputDeviceOverride'] = settings.outputDeviceOverride;
  return json;
}

Map<String, Object?> _mediaDevicesJson(
  List<MediaDevice> devices,
  VoiceSettingsState settings,
) {
  String? selectedFor(String kind) => switch (kind) {
    'audioinput' => settings.inputDeviceId,
    'audiooutput' => settings.outputDeviceId,
    'videoinput' => settings.videoDeviceId,
    _ => null,
  };
  return <String, Object?>{
    'count': devices.length,
    'devices': <Object?>[
      for (final MediaDevice device in devices)
        <String, Object?>{
          'kind': device.kind,
          'label': device.label,
          'isDefaultDeviceId': device.deviceId == kDefaultVoiceDeviceId,
          'selected': device.deviceId == selectedFor(device.kind),
        },
    ],
  };
}

Future<Object?> _collectWebRtc(
  Map<String, VoiceDiagnosticsStatsSource> sources,
  Duration timeout,
) async {
  if (sources.isEmpty) {
    return null;
  }
  final List<MapEntry<String, VoiceDiagnosticsStatsSource>> entries = sources
      .entries
      .toList();
  final List<Object?> results = await Future.wait(<Future<Object?>>[
    for (final MapEntry<String, VoiceDiagnosticsStatsSource> entry in entries)
      _withTimeout('${entry.key} stats', () async {
        return _statsJson(await entry.value());
      }, timeout),
  ]);
  return <String, Object?>{
    for (int index = 0; index < entries.length; index++)
      entries[index].key: results[index],
  };
}

List<Object?> _statsJson(List<StatsReport> reports) {
  return <Object?>[
    for (final StatsReport report in reports)
      if (_kKeptStatsTypes.contains(report.type))
        <String, Object?>{
          'id': report.id,
          'type': report.type,
          'timestamp': report.timestamp,
          'values': <String, Object?>{
            for (final MapEntry<dynamic, dynamic> entry
                in report.values.entries)
              if (!(report.type.endsWith('candidate') &&
                  _kRedactedCandidateKeys.contains(entry.key)))
                entry.key.toString(): entry.value,
          },
        },
  ];
}

Object? _sanitize(Object? value) {
  if (value == null || value is String || value is bool) {
    return value;
  }
  if (value is num) {
    return value.isFinite ? value : value.toString();
  }
  if (value is Map) {
    return <String, Object?>{
      for (final MapEntry<dynamic, dynamic> entry in value.entries)
        entry.key.toString(): _sanitize(entry.value),
    };
  }
  if (value is Iterable) {
    return <Object?>[for (final Object? item in value) _sanitize(item)];
  }
  return value.toString();
}
