import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/voice/domain/stage_topic_mode.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/audience.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/end_confirm.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/role_actions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/topic.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageModeratorActions extends ConsumerWidget {
  const VoiceStageModeratorActions({
    required this.channel,
    this.showAudience = true,
    this.size = FluxerButtonSize.compact,
    this.builder,
    super.key,
  });

  final Channel channel;
  final bool showAudience;
  final FluxerButtonSize size;
  final VoiceStageButtonsBuilder? builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool live = ref.watch(stageLiveProvider(channel.id));
    final bool moderator = ref.watch(
      stagePermissionsProvider(channel.id).select((p) => p.canModerate),
    );
    final List<Widget> buttons = <Widget>[
      if (showAudience)
        FluxerButton.secondary(
          label: l10n.stageAudienceHeading,
          size: size,
          fitContent: true,
          onPressed: () => unawaited(
            showVoiceStageAudience(
              context,
              guildId: channel.guildId,
              channelId: channel.id,
            ),
          ),
        ),
      if (moderator && !live)
        FluxerButton.primary(
          label: l10n.stageStart,
          size: size,
          fitContent: true,
          onPressed: () => unawaited(
            showVoiceStageTopic(
              context,
              ref,
              channel: channel,
              mode: StageTopicMode.start,
            ),
          ),
        ),
      if (moderator && live)
        FluxerButton.secondary(
          label: l10n.stageEditTopic,
          size: size,
          fitContent: true,
          onPressed: () => unawaited(
            showVoiceStageTopic(
              context,
              ref,
              channel: channel,
              mode: StageTopicMode.edit,
            ),
          ),
        ),
      if (moderator && live)
        FluxerButton.dangerPrimary(
          label: l10n.stageEnd,
          size: size,
          fitContent: true,
          onPressed: () => unawaited(
            confirmVoiceStageEnd(context, ref, channelId: channel.id),
          ),
        ),
    ];
    final VoiceStageButtonsBuilder? builder = this.builder;
    if (builder != null) {
      return builder(context, buttons);
    }
    return Wrap(
      spacing: context.layout.s2,
      runSpacing: context.layout.s2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: buttons,
    );
  }
}
