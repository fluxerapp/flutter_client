import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_role_control.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/role_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pending_command.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/features/voice/utils/stage/permissions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

StageRoleControl voiceStageHandControl({
  required WidgetRef ref,
  required FluxerLocalizations l10n,
  required StageSessionChannel stage,
  required StageRole role,
  required StagePermissions permissions,
  required bool pending,
  required void Function(Future<bool> Function(StageCommands commands) action)
  runCommand,
}) {
  final String guildId = stage.guildId;
  final String channelId = stage.channelId;
  if (role == StageRole.requesting) {
    return (
      moveUp: null,
      label: l10n.stageCancelRequest,
      active: true,
      disabled: false,
      pending: pending,
      onPressed: () =>
          runCommand((StageCommands c) => c.lowerHand(guildId, channelId)),
    );
  }
  final bool live = ref.watch(stageShownInstanceProvider(channelId)) != null;
  return (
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
  );
}

class VoiceStageHandControls extends ConsumerStatefulWidget {
  const VoiceStageHandControls({
    required this.stage,
    this.leadingGap = 0,
    this.builder,
    super.key,
  });

  final StageSessionChannel stage;
  final double leadingGap;
  final Widget Function(BuildContext context, StageRoleControl control)?
  builder;

  @override
  ConsumerState<VoiceStageHandControls> createState() =>
      _VoiceStageHandControlsState();
}

class _VoiceStageHandControlsState extends ConsumerState<VoiceStageHandControls>
    with VoiceStagePendingCommand<VoiceStageHandControls> {
  @override
  Widget build(BuildContext context) {
    final StagePermissions permissions = ref.watch(
      stagePermissionsProvider(widget.stage.channelId),
    );
    if (!permissions.canManageSpeakers) {
      return const SizedBox.shrink();
    }
    final StageRole role = ref.watch(
      stageSelfRoleProvider(widget.stage.guildId, widget.stage.channelId),
    );
    final StageRoleControl control = voiceStageHandControl(
      ref: ref,
      l10n: FluxerLocalizations.of(context),
      stage: widget.stage,
      role: role,
      permissions: permissions,
      pending: pending,
      runCommand: runCommand,
    );
    final Widget Function(BuildContext, StageRoleControl)? builder =
        widget.builder;
    return VoiceStageControlSlot(
      shown: showsStageHandControl(
        role: role,
        canManageSpeakers: permissions.canManageSpeakers,
      ),
      leadingGap: widget.leadingGap,
      child: builder == null
          ? VoiceStageRoleButton(control: control)
          : builder(context, control),
    );
  }
}
