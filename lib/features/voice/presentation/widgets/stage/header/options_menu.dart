import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/sheets/channel_notification_settings_sheet.dart';
import 'package:fluxer_app/features/channels/utils/channel_invite_capability.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/hud_tone.dart';
import 'package:fluxer_app/features/voice/domain/stage_menu_placement.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_topic_mode.dart';
import 'package:fluxer_app/features/voice/domain/stage_waiting_music.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_control_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/open_item.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/end_confirm.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/topic.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_waiting_music_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_display_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/stage/invite.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

Rect voiceStageMenuAnchorOf(BuildContext anchor) {
  final RenderObject? object = anchor.findRenderObject();
  if (object is! RenderBox || !object.hasSize) {
    return Rect.zero;
  }
  return object.localToGlobal(Offset.zero) & object.size;
}

Future<void> showVoiceStageMenu(
  BuildContext context,
  WidgetRef ref, {
  required Channel channel,
  required StageMenuPlacement placement,
  required Rect anchor,
  VoidCallback? onOpenChat,
  bool deafenItem = false,
}) {
  final bool bar = placement == StageMenuPlacement.bar;
  return FluxerActionMenu.showReactive(
    context,
    position: bar ? anchor.topLeft : anchor.bottomRight,
    anchorRect: anchor,
    placement: bar
        ? FluxerDesktopPlacement.aboveStart
        : FluxerDesktopPlacement.belowEnd,
    sheetTitle: channel.name,
    builder: (BuildContext menuContext, WidgetRef menuRef, VoidCallback close) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(menuContext);
      final String guildId = channel.guildId;
      final bool live = menuRef.watch(stageLiveProvider(channel.id));
      final StagePermissions permissions = menuRef.watch(
        stagePermissionsProvider(channel.id),
      );
      final ChannelInviteCapability inviteCapability =
          watchStageInviteCapability(menuRef, channel);
      final bool speaker =
          menuRef.watch(stageSelfRoleProvider(guildId, channel.id)) ==
          StageRole.speaker;
      final bool videoAllowed = menuRef.watch(
        stageVideoAllowedProvider(guildId, channel.id),
      );
      final bool connected = menuRef.watch(
        voiceSessionProvider.select(
          (VoiceSessionState s) => s.isInVoice && s.channelId == channel.id,
        ),
      );
      final StageWaitingMusic music = menuRef.watch(
        stageWaitingMusicStateProvider,
      );
      final bool showOwnCamera = menuRef.watch(
        voiceCallDisplayPreferencesProvider.select(
          (VoiceCallDisplayPreferencesState s) => s.showOwnCamera,
        ),
      );
      final bool deafened =
          deafenItem &&
          (menuRef.watch(
                activeSelfVoiceStateProvider.select(
                  (VoiceState? vs) => vs?.selfDeaf,
                ),
              ) ??
              false);
      final bool sheet = !usesDesktopPointerUi(menuContext);

      void run(Future<void> Function() action) {
        close();
        if (context.mounted) {
          unawaited(action());
        }
      }

      void toggle(VoidCallback action) {
        if (sheet) {
          close();
        }
        action();
      }

      return fluxerMenuGroups(<List<Widget>>[
        <Widget>[
          if (onOpenChat != null)
            FluxerMenuItem(
              label: l10n.stageChat,
              icon: PhosphorIconsFill.chatCircle,
              onPressed: () {
                close();
                onOpenChat();
              },
            ),
        ],
        <Widget>[
          if (permissions.canModerate)
            FluxerMenuItem(
              label: live ? l10n.stageEditTopic : l10n.stageStart,
              icon: live
                  ? PhosphorIconsFill.pencilSimple
                  : PhosphorIconsFill.broadcast,
              onPressed: () => run(
                () => showVoiceStageTopic(
                  context,
                  ref,
                  channel: channel,
                  mode: live ? StageTopicMode.edit : StageTopicMode.start,
                ),
              ),
            ),
        ],
        <Widget>[
          if (inviteCapability.canInvite)
            FluxerMenuItem(
              label: l10n.channelDetailsInvitePeople,
              icon: PhosphorIconsFill.userPlus,
              onPressed: () => run(
                () => openVoiceStageInvite(
                  context,
                  ref,
                  channel: channel,
                  capability: inviteCapability,
                ),
              ),
            ),
          FluxerMenuItem(
            label: l10n.notificationSettings,
            icon: PhosphorIconsFill.bell,
            onPressed: () => run(
              () => showChannelNotificationSettingsSheet(
                context,
                channel: channel,
              ),
            ),
          ),
        ],
        <Widget>[
          if (deafenItem && speaker && connected)
            FluxerMenuCheckboxItem(
              label: l10n.voiceControlDeafen,
              isChecked: deafened,
              onPressed: () => toggle(
                () => unawaited(
                  menuRef
                      .read(voiceSessionProvider.notifier)
                      .toggleSelfDeafen(),
                ),
              ),
            ),
          if (speaker && videoAllowed)
            FluxerMenuCheckboxItem(
              label: l10n.stageShowMyOwnCamera,
              isChecked: showOwnCamera,
              onPressed: () => toggle(
                () => menuRef
                    .read(voiceCallDisplayPreferencesProvider.notifier)
                    .setShowOwnCamera(value: !showOwnCamera),
              ),
            ),
          if (connected)
            FluxerMenuCheckboxItem(
              label: l10n.stageMusicMenu,
              isChecked: music.blocked == null && music.on,
              enabled: music.blocked == null,
              onPressed: () => toggle(
                menuRef.read(stageWaitingMusicStateProvider.notifier).toggle,
              ),
            ),
          FluxerMenuItem(
            label: l10n.userSettingsNavAudioAndVideo,
            icon: PhosphorIconsFill.gearSix,
            onPressed: () => run(() => openVoiceVideoSettings(context, ref)),
          ),
        ],
        <Widget>[
          if (permissions.canModerate && live)
            FluxerMenuItem(
              label: l10n.stageEndForEveryone,
              icon: PhosphorIconsFill.xCircle,
              isDanger: true,
              onPressed: () => run(
                () => confirmVoiceStageEnd(context, ref, channelId: channel.id),
              ),
            ),
        ],
      ]);
    },
  );
}

class VoiceStageMenuButton extends ConsumerWidget {
  const VoiceStageMenuButton({
    required this.channel,
    required this.placement,
    this.mobile = false,
    this.onOpenChat,
    super.key,
  });

  final Channel channel;
  final StageMenuPlacement placement;
  final bool mobile;
  final VoidCallback? onOpenChat;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String label = FluxerLocalizations.of(context).stageMoreOptions;
    void open(Rect anchor) => unawaited(
      showVoiceStageMenu(
        context,
        ref,
        channel: channel,
        placement: placement,
        anchor: anchor,
        onOpenChat: onOpenChat,
      ),
    );
    return switch (placement) {
      StageMenuPlacement.header => VoiceStageHeaderButton(
        icon: PhosphorIconsBold.dotsThree,
        label: label,
        mobile: mobile,
        onPressed: null,
        onPressedAt: open,
      ),
      StageMenuPlacement.bar => VoiceHudControlButton(
        icon: PhosphorIconsBold.dotsThree,
        tone: VoiceHudTone.neutral,
        tooltip: label,
        onPressed: (BuildContext anchor) =>
            open(voiceStageMenuAnchorOf(anchor)),
      ),
    };
  }
}
