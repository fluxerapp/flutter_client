import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pending_action.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

typedef VoiceStageButtonsBuilder =
    Widget Function(BuildContext context, List<Widget> buttons);

class VoiceStageRoleActions extends ConsumerStatefulWidget {
  const VoiceStageRoleActions({
    required this.guildId,
    required this.channelId,
    required this.role,
    this.builder,
    this.size = FluxerButtonSize.compact,
    super.key,
  });

  final String guildId;
  final String channelId;
  final StageRole role;
  final VoiceStageButtonsBuilder? builder;
  final FluxerButtonSize size;

  @override
  ConsumerState<VoiceStageRoleActions> createState() =>
      _VoiceStageRoleActionsState();
}

class _VoiceStageRoleActionsState extends ConsumerState<VoiceStageRoleActions>
    with VoiceStagePendingAction<VoiceStageRoleActions> {
  VoidCallback? _action(Future<void> Function() action) =>
      stageActionPending ? null : () => runStageAction(action);

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StagePermissions permissions = ref.watch(
      stagePermissionsProvider(widget.channelId),
    );
    final bool live = ref.watch(stageLiveProvider(widget.channelId));
    final StageCommands commands = StageCommands(ref);
    final String guildId = widget.guildId;
    final String channelId = widget.channelId;
    final StageRole role = widget.role;
    final FluxerButtonSize size = widget.size;
    final List<Widget> buttons = <Widget>[
      if (role == StageRole.speaker)
        FluxerButton.secondary(
          label: l10n.stageMoveToAudience,
          size: size,
          fitContent: true,
          onPressed: _action(
            () => commands.moveSelfToAudience(guildId, channelId),
          ),
        ),
      if (role != StageRole.speaker &&
          role != StageRole.invited &&
          permissions.canManageSpeakers)
        FluxerButton.primary(
          label: l10n.stageBecomeSpeaker,
          icon: PhosphorIconsFill.microphone,
          size: size,
          fitContent: true,
          onPressed: _action(() => commands.becomeSpeaker(guildId, channelId)),
        ),
      if (role == StageRole.audience && permissions.canRaiseHand && live)
        FluxerButton.primary(
          label: l10n.stageRequestToSpeak,
          icon: PhosphorIconsFill.handPalm,
          size: size,
          fitContent: true,
          onPressed: _action(() => commands.requestToSpeak(guildId, channelId)),
        ),
      if (role == StageRole.requesting)
        FluxerButton.secondary(
          label: l10n.stageCancelRequest,
          size: size,
          fitContent: true,
          onPressed: _action(
            () => commands.cancelRequestToSpeak(guildId, channelId),
          ),
        ),
      if (role != StageRole.speaker)
        FluxerButton.secondary(
          label: l10n.stageLeaveQuietly,
          size: size,
          fitContent: true,
          onPressed: () =>
              unawaited(leaveVoiceFromCallView(context: context, ref: ref)),
        ),
    ];
    final VoiceStageButtonsBuilder? builder = widget.builder;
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
