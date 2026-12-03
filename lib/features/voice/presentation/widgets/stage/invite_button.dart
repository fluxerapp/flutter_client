import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/utils/channel_invite_capability.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/voice/utils/stage/invite.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageInviteButton extends ConsumerWidget {
  const VoiceStageInviteButton({required this.channel, super.key});

  final Channel channel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ChannelInviteCapability capability = watchStageInviteCapability(
      ref,
      channel,
    );
    if (!capability.canInvite) {
      return const SizedBox.shrink();
    }
    return FluxerButton.secondary(
      label: FluxerLocalizations.of(context).stageInvite,
      size: FluxerButtonSize.compact,
      fitContent: true,
      onPressed: () => unawaited(
        openVoiceStageInvite(
          context,
          ref,
          channel: channel,
          capability: capability,
        ),
      ),
    );
  }
}
