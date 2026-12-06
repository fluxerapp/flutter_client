import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_role_control.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/role_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pending_command.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageRoleControls extends ConsumerStatefulWidget {
  const VoiceStageRoleControls({required this.stage, this.builder, super.key});

  final StageSessionChannel stage;
  final Widget Function(BuildContext context, StageRoleControl control)?
  builder;

  @override
  ConsumerState<VoiceStageRoleControls> createState() =>
      _VoiceStageRoleControlsState();
}

class _VoiceStageRoleControlsState extends ConsumerState<VoiceStageRoleControls>
    with VoiceStagePendingCommand<VoiceStageRoleControls> {
  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String guildId = widget.stage.guildId;
    final String channelId = widget.stage.channelId;
    final StageRole role = ref.watch(stageSelfRoleProvider(guildId, channelId));
    final StagePermissions permissions = ref.watch(
      stagePermissionsProvider(channelId),
    );
    final bool live = ref.watch(stageShownInstanceProvider(channelId)) != null;
    final StageRoleControl control = switch (role) {
      StageRole.speaker => (
        moveUp: false,
        label: l10n.stageLeaveTheStage,
        active: false,
        disabled: false,
        pending: pending,
        onPressed: () => runCommand(
          (StageCommands c) => c.moveSelfToAudience(
            guildId,
            channelId,
            screenShareNotificationText: l10n.voiceScreenShareNotificationText,
          ),
        ),
      ),
      StageRole.invited => (
        moveUp: true,
        label: l10n.stageAcceptInvite,
        active: true,
        disabled: false,
        pending: pending,
        onPressed: () => runCommand(
          (StageCommands c) => c.acceptSpeakerInvite(guildId, channelId),
        ),
      ),
      StageRole.requesting => (
        moveUp: null,
        label: l10n.stageCancelRequest,
        active: true,
        disabled: false,
        pending: pending,
        onPressed: () =>
            runCommand((StageCommands c) => c.lowerHand(guildId, channelId)),
      ),
      StageRole.audience when permissions.canManageSpeakers => (
        moveUp: true,
        label: l10n.stageSpeakOnStage,
        active: false,
        disabled: false,
        pending: pending,
        onPressed: () =>
            runCommand((StageCommands c) => c.speakOnStage(guildId, channelId)),
      ),
      StageRole.audience => (
        moveUp: null,
        label: live && !permissions.canRequestToSpeak
            ? l10n.stageRaiseHandDisabled
            : l10n.stageRequestToSpeak,
        active: false,
        disabled: !live || !permissions.canRequestToSpeak,
        pending: pending,
        onPressed: () {
          if (ref.read(stageLiveProvider(channelId))) {
            runCommand((StageCommands c) => c.raiseHand(guildId, channelId));
          }
        },
      ),
    };
    final Widget Function(BuildContext, StageRoleControl)? builder =
        widget.builder;
    return builder == null
        ? VoiceStageRoleButton(control: control)
        : builder(context, control);
  }
}
