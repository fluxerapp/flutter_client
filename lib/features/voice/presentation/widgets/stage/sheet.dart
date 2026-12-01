import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/audience.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/invite_prompt.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/moderator_actions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/role_actions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/role_status.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/summary.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

Future<void> showVoiceStageSheet(
  BuildContext context, {
  required Channel channel,
}) {
  return FluxerBottomSheet.show<void>(
    context,
    title: channel.name,
    builder: (BuildContext sheetContext, VoidCallback close) =>
        VoiceStageSheetBody(channel: channel, hostContext: context),
  );
}

Widget _stackButtons(BuildContext context, List<Widget> buttons) {
  if (buttons.isEmpty) {
    return const SizedBox.shrink();
  }
  return Padding(
    padding: EdgeInsets.only(top: context.layout.s2),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.layout.s2,
      children: buttons,
    ),
  );
}

class VoiceStageSheetBody extends ConsumerWidget {
  const VoiceStageSheetBody({
    required this.channel,
    required this.hostContext,
    super.key,
  });

  final Channel channel;
  final BuildContext hostContext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StageRole role = ref.watch(
      stageSelfRoleProvider(channel.guildId, channel.id),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        SizedBox(height: context.layout.s3),
        const Divider(),
        SizedBox(height: context.layout.s4),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.layout.s4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colors.backgroundTertiary,
                  borderRadius: context.layout.radiusXl,
                ),
                child: Padding(
                  padding: EdgeInsets.all(context.layout.s4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: context.layout.s2,
                    children: <Widget>[
                      VoiceStageSummary(channelId: channel.id),
                      VoiceStageRoleStatus(
                        guildId: channel.guildId,
                        channelId: channel.id,
                        role: role,
                      ),
                    ],
                  ),
                ),
              ),
              if (role == StageRole.invited) ...<Widget>[
                SizedBox(height: context.layout.s3),
                VoiceStageInvitePrompt(
                  guildId: channel.guildId,
                  channelId: channel.id,
                  stretchButtons: true,
                ),
              ],
              SizedBox(height: context.layout.s2),
              VoiceStageRoleActions(
                guildId: channel.guildId,
                channelId: channel.id,
                role: role,
                size: FluxerButtonSize.regular,
                builder: _stackButtons,
              ),
              VoiceStageModeratorActions(
                channel: channel,
                showAudience: false,
                size: FluxerButtonSize.regular,
                builder: _stackButtons,
              ),
              SizedBox(height: context.layout.s2),
              FluxerButton.secondary(
                label: l10n.stageAudienceHeading,
                icon: PhosphorIconsFill.users,
                onPressed: () => unawaited(
                  showVoiceStageAudience(
                    hostContext,
                    guildId: channel.guildId,
                    channelId: channel.id,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
