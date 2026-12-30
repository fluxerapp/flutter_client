import 'package:flutter/foundation.dart';
import 'package:fluxer_voice_native/src/codec.dart';
import 'package:fluxer_voice_native/src/direct.dart';

enum EngineConnectionState { connecting, connected, reconnecting, closed }

enum EngineCloseReason {
  requested,
  rejoin,
  removed,
  callEnded,
  sessionExpired,
  overLimit,
  mediaUnreachable,
  ingressFull,
  qosLimit,
  directUnavailable,
  directRequired,
  encryptionUnsupported,
  rejected,
  rateLimited,
  internal,
}

enum EngineAudioSource { microphone, screenAudio }

enum EngineAudioFault { microphone, microphonePermission, playout }

final RegExp _wordStart = RegExp('_([a-z])');

@immutable
sealed class EngineEvent {
  const EngineEvent();

  static EngineEvent? parse(Map<String, Object?> json) {
    final int connection = json['connection'] as int? ?? 0;
    final String sessionId = json['session_id'] as String? ?? '';
    final String userId = json['user_id'] as String? ?? '';
    return switch (json['type']) {
      'state' => EngineStateEvent(
        connection: connection,
        state: _enumValue(EngineConnectionState.values, json['state']),
        reason: json['reason'] == null
            ? null
            : _enumValue(EngineCloseReason.values, json['reason']),
      ),
      'grant_expired' => EngineGrantExpiredEvent(connection: connection),
      'participant_joined' => EngineParticipantJoinedEvent(
        connection: connection,
        userId: userId,
        sessionId: sessionId,
        existing: json['existing'] == true,
      ),
      'participant_left' => EngineParticipantLeftEvent(
        connection: connection,
        sessionId: sessionId,
      ),
      'speaking' => EngineSpeakingEvent(
        connection: connection,
        sessionId: sessionId,
        source: _enumValue(EngineAudioSource.values, json['source']),
        speaking: json['speaking'] == true,
      ),
      'local_speaking' => EngineLocalSpeakingEvent(
        speaking: json['speaking'] == true,
      ),
      'muted_speech' => EngineMutedSpeechEvent(
        speaking: json['speaking'] == true,
      ),
      'input_level' => EngineInputLevelEvent(
        level: (json['level']! as num).toDouble(),
      ),
      'system_processing' => EngineSystemProcessingEvent(
        active: json['active'] == true,
      ),
      'system_noise_reduction' => EngineSystemNoiseReductionEvent(
        active: json['active'] == true,
      ),
      'input_channels' => EngineInputChannelsEvent(
        device: json['device'] as String?,
        channels: json['channels'] as int?,
      ),
      'participant_video' => EngineParticipantVideoEvent(
        connection: connection,
        userId: userId,
        sessionId: sessionId,
        active: json['active'] == true,
      ),
      'encrypted' => EngineEncryptedEvent(
        connection: connection,
        code: json['code'] as String?,
      ),
      'video_encoder' => EngineVideoEncoderEvent(
        connection: connection,
        encoder: (
          codec: EngineVideoCodec.of(json['codec']! as int)!,
          hardware: json['hardware']! as bool,
        ),
      ),
      'direct' => EngineDirectEvent(
        connection: connection,
        direct: _direct(json),
      ),
      'sound_ended' => EngineSoundEndedEvent(sound: json['sound']! as int),
      'audio_fault' => EngineAudioFaultEvent(
        fault: _enumValue(EngineAudioFault.values, json['fault']),
      ),
      'view_size' => EngineViewSizeEvent(
        viewId: json['view']! as int,
        width: json['width']! as int,
        height: json['height']! as int,
      ),
      'stats' => EngineStatsEvent(
        connection: connection,
        roundTripMs: json['rtt_ms']! as int,
      ),
      _ => null,
    };
  }
}

EngineDirect _direct(Map<String, Object?> json) => EngineDirect(
  mode: _enumValue(EngineDirectMode.values, json['mode']),
  relayed: json['relayed'] as bool?,
  notice: json['notice'] == null
      ? null
      : _enumValue(EngineDirectNotice.values, json['notice']),
  screenHosted: json['screen_hosted'] == true,
  consent: json['consent'] == true,
  relayOnly: json['relay_only'] == true,
  links: <EngineDirectLink>[
    for (final Map<String, Object?> link
        in (json['links'] as List<Object?>? ?? const <Object?>[])
            .cast<Map<String, Object?>>())
      EngineDirectLink(
        userId: link['user_id']! as String,
        sessionId: link['session_id']! as String,
        state: _enumValue(EngineDirectLinkState.values, link['state']),
        relayed: link['relayed'] == true,
      ),
  ],
);

T _enumValue<T extends Enum>(List<T> values, Object? name) {
  final String camel = (name! as String).replaceAllMapped(
    _wordStart,
    (Match match) => match.group(1)!.toUpperCase(),
  );
  return values.byName(camel);
}

sealed class EngineConnectionEvent extends EngineEvent {
  const EngineConnectionEvent({required this.connection});

  final int connection;
}

class EngineStateEvent extends EngineConnectionEvent {
  const EngineStateEvent({
    required super.connection,
    required this.state,
    this.reason,
  });

  final EngineConnectionState state;
  final EngineCloseReason? reason;
}

class EngineGrantExpiredEvent extends EngineConnectionEvent {
  const EngineGrantExpiredEvent({required super.connection});
}

class EngineParticipantJoinedEvent extends EngineConnectionEvent {
  const EngineParticipantJoinedEvent({
    required super.connection,
    required this.userId,
    required this.sessionId,
    required this.existing,
  });

  final String userId;
  final String sessionId;
  final bool existing;
}

class EngineParticipantLeftEvent extends EngineConnectionEvent {
  const EngineParticipantLeftEvent({
    required super.connection,
    required this.sessionId,
  });

  final String sessionId;
}

class EngineSpeakingEvent extends EngineConnectionEvent {
  const EngineSpeakingEvent({
    required super.connection,
    required this.sessionId,
    required this.source,
    required this.speaking,
  });

  final String sessionId;
  final EngineAudioSource source;
  final bool speaking;
}

class EngineParticipantVideoEvent extends EngineConnectionEvent {
  const EngineParticipantVideoEvent({
    required super.connection,
    required this.userId,
    required this.sessionId,
    required this.active,
  });

  final String userId;
  final String sessionId;
  final bool active;
}

class EngineEncryptedEvent extends EngineConnectionEvent {
  const EngineEncryptedEvent({required super.connection, required this.code});

  final String? code;
}

class EngineVideoEncoderEvent extends EngineConnectionEvent {
  const EngineVideoEncoderEvent({
    required super.connection,
    required this.encoder,
  });

  final EngineVideoEncoder encoder;
}

class EngineDirectEvent extends EngineConnectionEvent {
  const EngineDirectEvent({required super.connection, required this.direct});

  final EngineDirect direct;
}

class EngineStatsEvent extends EngineConnectionEvent {
  const EngineStatsEvent({
    required super.connection,
    required this.roundTripMs,
  });

  final int roundTripMs;
}

class EngineCaptureEndedEvent extends EngineConnectionEvent {
  const EngineCaptureEndedEvent({required super.connection});
}

class EngineViewSizeEvent extends EngineEvent {
  const EngineViewSizeEvent({
    required this.viewId,
    required this.width,
    required this.height,
  });

  final int viewId;
  final int width;
  final int height;
}

class EngineLocalSpeakingEvent extends EngineEvent {
  const EngineLocalSpeakingEvent({required this.speaking});

  final bool speaking;
}

class EngineMutedSpeechEvent extends EngineEvent {
  const EngineMutedSpeechEvent({required this.speaking});

  final bool speaking;
}

class EngineInputLevelEvent extends EngineEvent {
  const EngineInputLevelEvent({required this.level});

  final double level;
}

class EngineSystemProcessingEvent extends EngineEvent {
  const EngineSystemProcessingEvent({required this.active});

  final bool active;
}

class EngineSystemNoiseReductionEvent extends EngineEvent {
  const EngineSystemNoiseReductionEvent({required this.active});

  final bool active;
}

class EngineInputChannelsEvent extends EngineEvent {
  const EngineInputChannelsEvent({
    required this.device,
    required this.channels,
  });

  final String? device;
  final int? channels;
}

class EngineSoundEndedEvent extends EngineEvent {
  const EngineSoundEndedEvent({required this.sound});

  final int sound;
}

class EngineAudioFaultEvent extends EngineEvent {
  const EngineAudioFaultEvent({required this.fault});

  final EngineAudioFault fault;
}
