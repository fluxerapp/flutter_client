import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/panel_header.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_channel_chat_surface.dart';
import 'package:fluxer_app/features/voice/providers/stage_panel_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageChatPanel extends ConsumerWidget {
  const VoiceStageChatPanel({
    required this.channel,
    this.targetMessageId,
    super.key,
  });

  final Channel channel;
  final String? targetMessageId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void close() => ref.read(stagePanelsProvider.notifier).close(channel.id);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        VoiceStagePanelHeader(
          title: channel.name,
          icon: PhosphorIconsFill.chatCircle,
          onClose: close,
        ),
        Expanded(
          child: VoiceChannelChatSurface(
            channelId: channel.id,
            targetMessageId: targetMessageId,
            applyWallpaper: false,
            onClose: close,
          ),
        ),
      ],
    );
  }
}
