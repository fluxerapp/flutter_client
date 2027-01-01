import 'package:fluxer_app/features/voice/domain/connect_failure.dart';

class VoiceConnectFailedTarget {
  const VoiceConnectFailedTarget({
    required this.channelId,
    this.guildId,
    this.failure,
  });

  final String channelId;
  final String? guildId;
  final VoiceConnectFailure? failure;
}
