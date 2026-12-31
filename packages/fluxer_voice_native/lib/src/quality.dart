import 'package:flutter/foundation.dart';

enum EngineVideoStatus { playing, paused, frozen, undecodable }

enum EngineQualityNotice {
  entitlement,
  channel,
  community,
  staff,
  nodeBusy,
  overLimit,
  restored,
}

@immutable
class EngineVideoQuality {
  const EngineVideoQuality({
    required this.freezes,
    required this.delayMicros,
    required this.squaredDelay,
  });

  static EngineVideoQuality? parse(Object? json) => switch (json) {
    {
      'freezes': final int freezes,
      'delay_us': final int delayMicros,
      'squared_delay': final num squaredDelay,
    } =>
      EngineVideoQuality(
        freezes: freezes,
        delayMicros: delayMicros,
        squaredDelay: squaredDelay.toDouble(),
      ),
    _ => null,
  };

  static EngineVideoQuality? combine(Iterable<EngineVideoQuality?> qualities) {
    EngineVideoQuality? total;
    for (final EngineVideoQuality quality in qualities.nonNulls) {
      total = EngineVideoQuality(
        freezes: quality.freezes + (total?.freezes ?? 0),
        delayMicros: quality.delayMicros + (total?.delayMicros ?? 0),
        squaredDelay: quality.squaredDelay + (total?.squaredDelay ?? 0),
      );
    }
    return total;
  }

  final int freezes;
  final int delayMicros;
  final double squaredDelay;

  double? get framerate => squaredDelay > 0
      ? delayMicros * Duration.microsecondsPerSecond / squaredDelay
      : null;

  @override
  bool operator ==(Object other) =>
      other is EngineVideoQuality &&
      other.freezes == freezes &&
      other.delayMicros == delayMicros &&
      other.squaredDelay == squaredDelay;

  @override
  int get hashCode => Object.hash(freezes, delayMicros, squaredDelay);
}

@immutable
class EngineCallQuality {
  const EngineCallQuality({
    this.roundTripMs,
    this.packetLoss,
    this.audioDropouts,
    this.audioDelayMs,
    this.jitterMs,
    this.video,
  });

  factory EngineCallQuality.parse(Map<String, Object?> json) =>
      EngineCallQuality(
        roundTripMs: json['rtt_ms'] as int?,
        packetLoss: (json['packet_loss'] as num?)?.toDouble(),
        audioDropouts: (json['audio_dropouts'] as num?)?.toDouble(),
        audioDelayMs: json['audio_delay_ms'] as int?,
        jitterMs: json['jitter_ms'] as int?,
        video: EngineVideoQuality.parse(json['video']),
      );

  final int? roundTripMs;
  final double? packetLoss;
  final double? audioDropouts;
  final int? audioDelayMs;
  final int? jitterMs;
  final EngineVideoQuality? video;

  EngineCallQuality withVideoOf(Iterable<EngineCallQuality?> streams) =>
      EngineCallQuality(
        roundTripMs: roundTripMs,
        packetLoss: packetLoss,
        audioDropouts: audioDropouts,
        audioDelayMs: audioDelayMs,
        jitterMs: jitterMs,
        video: EngineVideoQuality.combine(<EngineVideoQuality?>[
          video,
          for (final EngineCallQuality? stream in streams) stream?.video,
        ]),
      );

  @override
  bool operator ==(Object other) =>
      other is EngineCallQuality &&
      other.roundTripMs == roundTripMs &&
      other.packetLoss == packetLoss &&
      other.audioDropouts == audioDropouts &&
      other.audioDelayMs == audioDelayMs &&
      other.jitterMs == jitterMs &&
      other.video == video;

  @override
  int get hashCode => Object.hash(
    roundTripMs,
    packetLoss,
    audioDropouts,
    audioDelayMs,
    jitterMs,
    video,
  );
}
