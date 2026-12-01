import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_visibility.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/invite_prompt.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/summary.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageMobileCard extends ConsumerWidget {
  const VoiceStageMobileCard({required this.channel, super.key});

  static const double _kCaretSize = 16;

  final Channel channel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final StageRole role = ref.watch(
      stageSelfRoleProvider(channel.guildId, channel.id),
    );
    final Widget card = FluxerTappable(
      onTap: () => unawaited(showVoiceStageSheet(context, channel: channel)),
      semanticLabel: channel.name,
      container: true,
      builder: (BuildContext context, Set<WidgetState> states) => DecoratedBox(
        decoration: BoxDecoration(
          color: states.contains(WidgetState.pressed)
              ? context.colors.backgroundTertiary
              : context.colors.backgroundSecondary,
          borderRadius: context.layout.radiusXxl,
          border: Border.all(color: context.colors.backgroundModifierAccent),
        ),
        child: Padding(
          padding: EdgeInsets.all(context.layout.s3),
          child: Row(
            spacing: context.layout.s3,
            children: <Widget>[
              Expanded(child: VoiceStageSummary(channelId: channel.id)),
              Icon(
                PhosphorIconsBold.caretDown,
                size: _kCaretSize,
                color: context.colors.textTertiary,
              ),
            ],
          ),
        ),
      ),
    );
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.layout.s3),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.layout.s2,
        children: <Widget>[
          VoiceHudVisibility(child: card),
          if (role == StageRole.invited)
            VoiceStageInvitePrompt(
              guildId: channel.guildId,
              channelId: channel.id,
              stretchButtons: true,
            ),
        ],
      ),
    );
  }
}
