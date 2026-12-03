import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_confirm_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/features/voice/domain/stage_leave_choice.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_moderators_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

Future<void> leaveVoiceStageOrConfirm(
  BuildContext context,
  WidgetRef ref,
) async {
  final StageSessionChannel? stage = ref.read(stageSessionChannelProvider);
  if (stage == null || !await _isLastModeratorOnStage(ref, stage)) {
    if (context.mounted) {
      await leaveVoiceFromCallView(context: context, ref: ref);
    }
    return;
  }
  if (!context.mounted) {
    return;
  }
  final StageLeaveChoice? choice = await _askLeaveChoice(context);
  if (choice == null || !context.mounted) {
    return;
  }
  if (choice == StageLeaveChoice.disconnectAndEnd) {
    await StageCommands(ref).endStage(
      stage.channelId,
      disconnectAll: ref
          .read(stagePermissionsProvider(stage.channelId))
          .canEndForEveryone,
    );
  }
  if (context.mounted) {
    await leaveVoiceFromCallView(context: context, ref: ref);
  }
}

Future<bool> _isLastModeratorOnStage(
  WidgetRef ref,
  StageSessionChannel stage,
) async {
  if (!ref.read(stageLiveProvider(stage.channelId)) ||
      ref.read(stageSelfRoleProvider(stage.guildId, stage.channelId)) !=
          StageRole.speaker ||
      !ref.read(stagePermissionsProvider(stage.channelId)).canModerate) {
    return false;
  }
  final String? selfId = ref.read(currentUserIdProvider);
  final List<StageSpeaker> speakers = ref.read(
    stageSpeakersProvider(stage.guildId, stage.channelId),
  );
  final Set<String> speakerIds = <String>{
    for (final StageSpeaker s in speakers) s.userId,
  };
  final Map<String, bool> moderators = await ref.read(
    stageModeratorsProvider(
      stage.guildId,
      stage.channelId,
      voiceParticipantUserIdsKey(speakerIds),
    ).future,
  );
  return speakerIds.every(
    (String userId) =>
        userId == selfId ||
        (moderators.containsKey(userId) && !moderators[userId]!),
  );
}

Future<StageLeaveChoice?> _askLeaveChoice(BuildContext context) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  if (usesDesktopPointerUi(context) && !isMobileLayout(context)) {
    return await FluxerModal.show<StageLeaveChoice>(
      context,
      title: l10n.stageEndTooTitle,
      centered: true,
      builder: (BuildContext _, VoidCallback _) => Text(l10n.stageEndTooBody),
      actionsBuilder: (void Function([StageLeaveChoice? result]) pop) =>
          <Widget>[
            FluxerButton.secondary(
              label: l10n.stageJustDisconnect,
              onPressed: () => pop(StageLeaveChoice.disconnect),
            ),
            FluxerButton.dangerPrimary(
              label: l10n.stageDisconnectAndEnd,
              onPressed: () => pop(StageLeaveChoice.disconnectAndEnd),
            ),
          ],
    );
  }
  StageLeaveChoice? choice;
  final bool? confirmed = await FluxerConfirmSheet.show(
    context,
    title: l10n.stageEndTooTitle,
    description: l10n.stageEndTooBody,
    confirmLabel: l10n.stageDisconnectAndEnd,
    cancelLabel: l10n.stageJustDisconnect,
    isDanger: true,
    onConfirm: () => choice = StageLeaveChoice.disconnectAndEnd,
  );
  if (confirmed == null) {
    return null;
  }
  return choice ?? StageLeaveChoice.disconnect;
}
