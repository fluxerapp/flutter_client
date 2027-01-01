import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/connect_failure.dart';
import 'package:fluxer_app/features/voice/domain/connection_quality.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';

enum ConnectionStatus { connecting, securing, connected, reconnecting, failed }

enum ConnectionTone { pending, good, fair, weak, poor, failed }

@immutable
class ConnectionDisplay {
  const ConnectionDisplay({
    required this.status,
    this.failure,
    this.quality,
    this.stageRole,
  });

  final ConnectionStatus status;
  final VoiceConnectFailure? failure;
  final ConnectionQuality? quality;
  final StageRole? stageRole;

  bool get isFailed => status == ConnectionStatus.failed;

  bool get isConnected => status == ConnectionStatus.connected;

  bool get isLive => isConnected || status == ConnectionStatus.securing;

  bool get isStale => status == ConnectionStatus.reconnecting;

  ConnectionTone get tone => switch (status) {
    ConnectionStatus.failed => ConnectionTone.failed,
    ConnectionStatus.connected => switch (quality?.level) {
      3 => ConnectionTone.fair,
      2 => ConnectionTone.weak,
      1 => ConnectionTone.poor,
      _ => ConnectionTone.good,
    },
    ConnectionStatus.connecting ||
    ConnectionStatus.securing ||
    ConnectionStatus.reconnecting => ConnectionTone.pending,
  };

  bool looksLike(ConnectionDisplay other) =>
      other.status == status &&
      other.failure == failure &&
      other.tone == tone &&
      other.quality?.cause == quality?.cause &&
      other.stageRole == stageRole;

  @override
  bool operator ==(Object other) =>
      other is ConnectionDisplay &&
      other.status == status &&
      other.failure == failure &&
      other.quality == quality &&
      other.stageRole == stageRole;

  @override
  int get hashCode => Object.hash(status, failure, quality, stageRole);
}
