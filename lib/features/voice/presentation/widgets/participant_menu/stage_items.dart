import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

List<Widget> buildVoiceStageMenuItems(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required WidgetRef hostRef,
  required VoidCallback close,
  required String guildId,
  required String channelId,
  required String userId,
  required StageRole role,
  required bool isSelf,
}) {
  final bool canManage = ref.watch(
    stagePermissionsProvider(
      channelId,
    ).select((StagePermissions p) => p.canManageSpeakers),
  );
  void run(Future<bool> Function(StageCommands commands) action) {
    close();
    unawaited(action(StageCommands(hostRef)));
  }

  return <Widget>[
    if (!isSelf &&
        canManage &&
        (role == StageRole.audience || role == StageRole.requesting))
      FluxerMenuItem(
        label: l10n.stageInviteToSpeak,
        icon: PhosphorIconsFill.microphone,
        onPressed: () => run(
          (StageCommands c) => c.bringToStage(guildId, channelId, userId),
        ),
      ),
    if (isSelf && canManage && role != StageRole.speaker)
      FluxerMenuItem(
        label: l10n.stageSpeakOnStage,
        icon: PhosphorIconsFill.microphoneStage,
        onPressed: () =>
            run((StageCommands c) => c.speakOnStage(guildId, channelId)),
      ),
    if (!isSelf && canManage && role == StageRole.invited)
      FluxerMenuItem(
        label: l10n.stageCancelInvite,
        icon: PhosphorIconsBold.x,
        onPressed: () => run(
          (StageCommands c) => c.moveToAudience(guildId, channelId, userId),
        ),
      ),
    if (role == StageRole.speaker && (isSelf || canManage))
      FluxerMenuItem(
        label: l10n.stageMoveToAudience,
        icon: PhosphorIconsFill.headphones,
        onPressed: () => run(
          (StageCommands c) => isSelf
              ? c.moveSelfToAudience(
                  guildId,
                  channelId,
                  screenShareNotificationText:
                      l10n.voiceScreenShareNotificationText,
                )
              : c.moveToAudience(guildId, channelId, userId),
        ),
      ),
  ];
}
