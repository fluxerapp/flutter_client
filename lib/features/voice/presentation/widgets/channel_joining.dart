import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';

mixin VoiceChannelJoining<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  String? _joiningChannelId;

  bool isJoining(String channelId) => _joiningChannelId == channelId;

  Future<void> joinChannel({
    required String? guildId,
    required String channelId,
    Channel? channel,
  }) async {
    setState(() => _joiningChannelId = channelId);
    try {
      await joinVoiceChannelWithConfirmation(
        ref: ref,
        context: context,
        guildId: guildId,
        channelId: channelId,
        channel: channel,
      );
    } finally {
      if (mounted && isJoining(channelId)) {
        setState(() => _joiningChannelId = null);
      }
    }
  }
}
