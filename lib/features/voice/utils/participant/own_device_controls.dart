import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_dart/gateway.dart';

void updateOwnDeviceVoiceState(
  WidgetRef ref,
  VoiceState device, {
  bool? selfMute,
  bool? selfDeaf,
  bool? selfVideo,
  bool? selfStream,
}) {
  final String? connectionId = device.connectionId;
  if (connectionId == null) {
    return;
  }
  ref
      .read(gatewayConnectionProvider)
      .updateVoiceState(
        GatewayVoiceStateUpdate(
          guildId: device.guildId,
          channelId: device.channelId,
          selfMute: selfMute ?? device.selfMute,
          selfDeaf: selfDeaf ?? device.selfDeaf,
          selfVideo: selfVideo ?? device.selfVideo,
          selfStream: selfStream ?? device.selfStream,
          connectionId: connectionId,
          isMobile: device.isMobile,
        ),
      );
}
