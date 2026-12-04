import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/stage_listener_action.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/move_icon.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/role_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pending_command.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageRoleControls extends ConsumerStatefulWidget {
  const VoiceStageRoleControls({required this.iconOnly, super.key});

  final bool iconOnly;

  @override
  ConsumerState<VoiceStageRoleControls> createState() =>
      _VoiceStageRoleControlsState();
}

class _VoiceStageRoleControlsState extends ConsumerState<VoiceStageRoleControls>
    with VoiceStagePendingCommand<VoiceStageRoleControls> {
  static const double _kGap = 12;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
    if (stage == null) {
      return const SizedBox.shrink();
    }
    final String guildId = stage.guildId;
    final String channelId = stage.channelId;
    final StageListenerAction? action = ref.watch(
      stageSessionListenerActionProvider,
    );
    final bool canSpeak = ref.watch(stageSessionCanSpeakOnStageProvider);
    if (action == null) {
      return VoiceStageRoleButton(
        icon: const VoiceStageMoveIcon(up: false),
        label: l10n.stageLeaveTheStage,
        showLabel: !widget.iconOnly,
        pending: pending,
        onPressed: () => runCommand(
          (StageCommands c) => c.moveSelfToAudience(
            guildId,
            channelId,
            screenShareNotificationText: l10n.voiceScreenShareNotificationText,
          ),
        ),
      );
    }
    const Icon hand = Icon(PhosphorIconsFill.handPalm);
    final Widget? handButton = switch (action) {
      StageListenerAction.none => null,
      StageListenerAction.declineInvite => VoiceStageRoleButton(
        icon: hand,
        label: l10n.stageDeclineInviteToSpeak,
        active: true,
        pending: pending,
        onPressed: () => runCommand(
          (StageCommands c) => c.declineSpeakerInvite(guildId, channelId),
        ),
      ),
      StageListenerAction.lowerHand => VoiceStageRoleButton(
        icon: hand,
        label: l10n.stageCancelRequest,
        active: true,
        pending: pending,
        onPressed: () =>
            runCommand((StageCommands c) => c.lowerHand(guildId, channelId)),
      ),
      StageListenerAction.raiseHand => VoiceStageRoleButton(
        icon: hand,
        label: l10n.stageRequestToSpeak,
        pending: pending,
        onPressed: () =>
            runCommand((StageCommands c) => c.raiseHand(guildId, channelId)),
      ),
      StageListenerAction.raiseHandDisabled => VoiceStageRoleButton(
        icon: hand,
        label: l10n.stageRaiseHandDisabled,
        pending: pending,
        onPressed: null,
      ),
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: _kGap,
      children: <Widget>[
        ?handButton,
        if (canSpeak)
          VoiceStageRoleButton(
            icon: const VoiceStageMoveIcon(up: true),
            label: l10n.stageSpeakOnStage,
            pending: pending,
            onPressed: () => runCommand(
              (StageCommands c) => c.speakOnStage(guildId, channelId),
            ),
          ),
      ],
    );
  }
}
