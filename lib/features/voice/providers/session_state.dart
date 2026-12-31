import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/connect_failed_target.dart';
import 'package:fluxer_app/features/voice/domain/media_participant.dart';
import 'package:fluxer_app/features/voice/domain/transport.dart';
import 'package:fluxer_app/features/voice/services/engine/transport.dart';
import 'package:fluxer_app/features/voice/services/mesh/mesh_transport.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:livekit_client/livekit_client.dart';

@immutable
class VoiceSessionState {
  const VoiceSessionState({
    this.isConnecting = false,
    this.isConnected = false,
    this.isReconnecting = false,
    this.errorMessage,
    this.guildId,
    this.channelId,
    this.voiceServerEndpoint,
    this.activeConnectionId,
    this.liveKitRoom,
    this.transport,
    this.e2eeKey,
    this.connectFailed = false,
    this.connectFailedTarget,
  });

  final bool isConnecting;
  final bool isConnected;
  final bool isReconnecting;
  final String? errorMessage;
  final String? guildId;
  final String? channelId;
  final String? voiceServerEndpoint;
  final String? activeConnectionId;
  final Room? liveKitRoom;
  final VoiceTransport? transport;
  final String? e2eeKey;
  final bool connectFailed;
  final VoiceConnectFailedTarget? connectFailedTarget;

  VoiceMeshTransport? get mesh => switch (transport) {
    final VoiceMeshTransport mesh => mesh,
    _ => null,
  };

  EngineTransport? get engine => switch (transport) {
    final EngineTransport engine => engine,
    _ => null,
  };

  bool get isInVoice =>
      (isConnecting || isConnected) &&
      channelId != null &&
      channelId!.isNotEmpty;

  bool isInCall({required String channelId, required String? guildId}) {
    if (!isInVoice || this.channelId != channelId) {
      return false;
    }
    if (guildId == null) {
      return this.guildId == null || this.guildId!.isEmpty;
    }
    return this.guildId == guildId;
  }

  bool get showDesktopVoiceConnectionSection => isInVoice || connectFailed;

  VoiceMediaRoom? get media {
    final Room? room = liveKitRoom;
    return transport ?? (room == null ? null : VoiceLiveKitMediaRoom.of(room));
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is VoiceSessionState &&
        other.isConnecting == isConnecting &&
        other.isConnected == isConnected &&
        other.isReconnecting == isReconnecting &&
        other.errorMessage == errorMessage &&
        other.guildId == guildId &&
        other.channelId == channelId &&
        other.voiceServerEndpoint == voiceServerEndpoint &&
        other.activeConnectionId == activeConnectionId &&
        identical(other.liveKitRoom, liveKitRoom) &&
        identical(other.transport, transport) &&
        other.e2eeKey == e2eeKey &&
        other.connectFailed == connectFailed &&
        other.connectFailedTarget?.channelId ==
            connectFailedTarget?.channelId &&
        other.connectFailedTarget?.guildId == connectFailedTarget?.guildId &&
        other.connectFailedTarget?.failure == connectFailedTarget?.failure;
  }

  @override
  int get hashCode => Object.hash(
    isConnecting,
    isConnected,
    isReconnecting,
    errorMessage,
    guildId,
    channelId,
    voiceServerEndpoint,
    activeConnectionId,
    identityHashCode(liveKitRoom),
    identityHashCode(transport),
    e2eeKey,
    connectFailed,
    connectFailedTarget?.channelId,
    connectFailedTarget?.guildId,
    connectFailedTarget?.failure,
  );

  VoiceSessionState copyWith({
    bool? isConnecting,
    bool? isConnected,
    bool? isReconnecting,
    String? errorMessage,
    String? guildId,
    String? channelId,
    String? voiceServerEndpoint,
    String? activeConnectionId,
    Room? liveKitRoom,
    VoiceTransport? transport,
    String? e2eeKey,
    bool? connectFailed,
    VoiceConnectFailedTarget? connectFailedTarget,
    bool clearError = false,
    bool clearRoom = false,
    bool clearE2eeKey = false,
    bool clearChannel = false,
    bool clearActiveConnectionId = false,
    bool clearConnectFailed = false,
    bool clearConnectFailedTarget = false,
  }) {
    return VoiceSessionState(
      isConnecting: isConnecting ?? this.isConnecting,
      isConnected: isConnected ?? this.isConnected,
      isReconnecting: isReconnecting ?? this.isReconnecting,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      guildId: clearChannel ? null : (guildId ?? this.guildId),
      channelId: clearChannel ? null : (channelId ?? this.channelId),
      voiceServerEndpoint: clearActiveConnectionId
          ? null
          : (voiceServerEndpoint ?? this.voiceServerEndpoint),
      activeConnectionId: clearActiveConnectionId
          ? null
          : (activeConnectionId ?? this.activeConnectionId),
      liveKitRoom: clearRoom ? null : (liveKitRoom ?? this.liveKitRoom),
      transport: clearRoom ? null : (transport ?? this.transport),
      e2eeKey: (clearRoom || clearE2eeKey) ? null : (e2eeKey ?? this.e2eeKey),
      connectFailed:
          !clearConnectFailed && (connectFailed ?? this.connectFailed),
      connectFailedTarget: clearConnectFailedTarget
          ? null
          : (connectFailedTarget ?? this.connectFailedTarget),
    );
  }
}
