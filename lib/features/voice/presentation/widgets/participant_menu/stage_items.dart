import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_announcer_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

enum _VoiceStageMemberAction { invite, speakSelf, cancelInvite, moveToAudience }

List<_VoiceStageMemberAction> _voiceStageMemberActions({
  required bool canManage,
  required StageRole role,
  required bool isSelf,
}) {
  return <_VoiceStageMemberAction>[
    if (!isSelf &&
        canManage &&
        (role == StageRole.audience || role == StageRole.requesting))
      _VoiceStageMemberAction.invite,
    if (isSelf && canManage && role != StageRole.speaker)
      _VoiceStageMemberAction.speakSelf,
    if (!isSelf && canManage && role == StageRole.invited)
      _VoiceStageMemberAction.cancelInvite,
    if (role == StageRole.speaker && (isSelf || canManage))
      _VoiceStageMemberAction.moveToAudience,
  ];
}

void _runVoiceStageMemberAction(
  WidgetRef hostRef,
  FluxerLocalizations l10n,
  _VoiceStageMemberAction action, {
  required String guildId,
  required String channelId,
  required String userId,
  required bool isSelf,
  String? name,
}) {
  final StageCommands commands = StageCommands(hostRef);
  final VoiceCallAnnouncer announcer = hostRef.read(
    voiceCallAnnouncerProvider.notifier,
  );
  final String? success = name == null || name.isEmpty || isSelf
      ? null
      : switch (action) {
          _VoiceStageMemberAction.invite => l10n.stageA11yInviteSentTo(name),
          _VoiceStageMemberAction.cancelInvite ||
          _VoiceStageMemberAction.moveToAudience =>
            l10n.stageA11yMovedToAudienceName(name),
          _VoiceStageMemberAction.speakSelf => null,
        };
  unawaited(() async {
    final bool done = await switch (action) {
      _VoiceStageMemberAction.invite => commands.bringToStage(
        guildId,
        channelId,
        userId,
      ),
      _VoiceStageMemberAction.speakSelf => commands.speakOnStage(
        guildId,
        channelId,
      ),
      _VoiceStageMemberAction.cancelInvite => commands.moveToAudience(
        guildId,
        channelId,
        userId,
      ),
      _VoiceStageMemberAction.moveToAudience =>
        isSelf
            ? commands.moveSelfToAudience(
                guildId,
                channelId,
                screenShareNotificationText:
                    l10n.voiceScreenShareNotificationText,
              )
            : commands.moveToAudience(guildId, channelId, userId),
    };
    if (done && success != null) {
      announcer.announce(success);
    }
  }());
}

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
  String? name,
}) {
  final bool canManage = ref.watch(
    stagePermissionsProvider(
      channelId,
    ).select((StagePermissions p) => p.canManageSpeakers),
  );
  void run(_VoiceStageMemberAction action) {
    close();
    _runVoiceStageMemberAction(
      hostRef,
      l10n,
      action,
      guildId: guildId,
      channelId: channelId,
      userId: userId,
      isSelf: isSelf,
      name: name,
    );
  }

  return <Widget>[
    for (final _VoiceStageMemberAction action in _voiceStageMemberActions(
      canManage: canManage,
      role: role,
      isSelf: isSelf,
    ))
      switch (action) {
        _VoiceStageMemberAction.invite => FluxerMenuItem(
          label: l10n.stageInviteToSpeak,
          icon: PhosphorIconsFill.microphone,
          onPressed: () => run(action),
        ),
        _VoiceStageMemberAction.speakSelf => FluxerMenuItem(
          label: l10n.stageSpeakOnStage,
          icon: PhosphorIconsFill.microphoneStage,
          onPressed: () => run(action),
        ),
        _VoiceStageMemberAction.cancelInvite => FluxerMenuItem(
          label: l10n.stageCancelInvite,
          icon: PhosphorIconsBold.x,
          onPressed: () => run(action),
        ),
        _VoiceStageMemberAction.moveToAudience => FluxerMenuItem(
          label: l10n.stageMoveToAudience,
          icon: PhosphorIconsFill.headphones,
          onPressed: () => run(action),
        ),
      },
  ];
}

Map<CustomSemanticsAction, VoidCallback> voiceStageSemanticActions(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required String guildId,
  required String channelId,
  required String userId,
  required String name,
  required StageRole role,
  required bool isSelf,
}) {
  final bool canManage = ref.watch(
    stagePermissionsProvider(
      channelId,
    ).select((StagePermissions p) => p.canManageSpeakers),
  );
  return <CustomSemanticsAction, VoidCallback>{
    for (final _VoiceStageMemberAction action in _voiceStageMemberActions(
      canManage: canManage,
      role: role,
      isSelf: isSelf,
    ))
      CustomSemanticsAction(
        label: switch (action) {
          _VoiceStageMemberAction.invite => l10n.stageA11yInviteToSpeak(name),
          _VoiceStageMemberAction.speakSelf => l10n.stageSpeakOnStage,
          _VoiceStageMemberAction.cancelInvite => l10n.stageA11yCancelInvite(
            name,
          ),
          _VoiceStageMemberAction.moveToAudience =>
            isSelf
                ? l10n.stageMoveToAudience
                : l10n.stageA11yMoveToAudience(name),
        },
      ): () => _runVoiceStageMemberAction(
        ref,
        l10n,
        action,
        guildId: guildId,
        channelId: channelId,
        userId: userId,
        isSelf: isSelf,
        name: name,
      ),
  };
}
