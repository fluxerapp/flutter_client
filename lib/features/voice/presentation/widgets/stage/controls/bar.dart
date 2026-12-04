import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/menu_device_kind.dart';
import 'package:fluxer_app/features/voice/domain/stage_control_tone.dart';
import 'package:fluxer_app/features/voice/domain/stage_listener_action.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/device.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/control_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/role_controls.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/end_confirm.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/last_moderator_confirm.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_counts_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_media_devices_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_actions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageControlBar extends ConsumerWidget {
  const VoiceStageControlBar({required this.mobile, super.key});

  final bool mobile;

  static const double _kGap = 12;
  static const double _kMobileGap = 10;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
    final bool isConnected = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.isConnected),
    );
    if (stage == null) {
      return const SizedBox.shrink();
    }
    final VoiceState? self = ref.watch(activeSelfVoiceStateProvider);
    final bool muted = self?.selfMute ?? false;
    final bool deafened = self?.selfDeaf ?? false;
    final bool videoOn = self?.selfVideo ?? false;
    final bool sharing = self?.selfStream ?? false;
    final StageListenerAction? action = ref.watch(
      stageSessionListenerActionProvider,
    );
    final bool speaker = action == null;
    final bool videoAllowed = !ref.watch(stageSessionMediaBlockedProvider);
    final bool canScreenShare = ref
        .watch(screenShareCapabilityProvider)
        .maybeWhen(data: (bool value) => value, orElse: () => false);
    final VoiceSession session = ref.read(voiceSessionProvider.notifier);

    void openDeviceMenu(BuildContext anchor, VoiceMenuDeviceKind kind) {
      unawaited(ref.read(voiceMediaDevicesProvider.notifier).refresh());
      unawaited(
        showVoiceHudMenu(
          anchor,
          ref,
          builder: (VoidCallback close) => VoiceDeviceSettingsMenu(
            kind: kind,
            hostContext: context,
            hostRef: ref,
            close: close,
          ),
        ),
      );
    }

    void openEndMenu(Offset position) {
      unawaited(
        FluxerActionMenu.show(
          context,
          position: position,
          builder: (BuildContext menuContext, VoidCallback close) => <Widget>[
            FluxerMenuItem(
              label: l10n.stageEndForEveryone,
              icon: PhosphorIconsBold.stopCircle,
              isDanger: true,
              onPressed: () {
                close();
                unawaited(
                  confirmVoiceStageEnd(
                    context,
                    ref,
                    channelId: stage.channelId,
                  ),
                );
              },
            ),
          ],
        ),
      );
    }

    final bool canEnd =
        ref.watch(stageLiveProvider(stage.channelId)) &&
        ref.watch(
          stagePermissionsProvider(
            stage.channelId,
          ).select((StagePermissions p) => p.canModerate),
        );
    final Widget disconnect = VoiceStageControlButton(
      icon: PhosphorIconsFill.phoneX,
      tooltip: l10n.voiceControlDisconnect,
      tone: StageControlTone.disconnect,
      onPressed: () => unawaited(leaveVoiceStageOrConfirm(context, ref)),
      onSecondaryPressed: canEnd ? openEndMenu : null,
    );
    final List<Widget> children = speaker
        ? <Widget>[
            if (videoAllowed) ...<Widget>[
              VoiceStageControlButton(
                icon: videoOn
                    ? PhosphorIconsFill.videoCamera
                    : PhosphorIconsFill.videoCameraSlash,
                tooltip: l10n.voiceControlVideo,
                tone: videoOn
                    ? StageControlTone.success
                    : StageControlTone.neutral,
                toggled: videoOn,
                onPressed: isConnected
                    ? () => unawaited(session.toggleSelfVideo())
                    : null,
                settingsTooltip: l10n.voiceControlCameraSettings,
                onSettingsPressed: (BuildContext anchor) =>
                    openDeviceMenu(anchor, VoiceMenuDeviceKind.camera),
              ),
              if (canScreenShare)
                VoiceStageControlButton(
                  icon: PhosphorIconsFill.monitorPlay,
                  tooltip: sharing
                      ? l10n.voiceScreenShareEndTooltip
                      : l10n.voiceControlStartScreenShare,
                  semanticLabel: l10n.voiceControlScreenShare,
                  tone: sharing
                      ? StageControlTone.success
                      : StageControlTone.neutral,
                  toggled: sharing,
                  onPressed: isConnected
                      ? () => unawaited(startOrStopScreenShare(context, ref))
                      : null,
                ),
            ],
            VoiceStageControlButton(
              icon: muted
                  ? PhosphorIconsFill.microphoneSlash
                  : PhosphorIconsFill.microphone,
              tooltip: muted ? l10n.voiceControlUnmute : l10n.voiceControlMute,
              semanticLabel: l10n.voiceControlMute,
              toggled: muted,
              onPressed: () => unawaited(session.toggleSelfMute()),
              settingsTooltip: l10n.voiceControlInputSettings,
              onSettingsPressed: (BuildContext anchor) =>
                  openDeviceMenu(anchor, VoiceMenuDeviceKind.input),
            ),
            VoiceStageRoleControls(iconOnly: mobile && videoAllowed),
            disconnect,
          ]
        : <Widget>[
            const VoiceStageRoleControls(iconOnly: true),
            VoiceStageControlButton(
              icon: deafened
                  ? PhosphorIconsFill.speakerSlash
                  : PhosphorIconsFill.speakerHigh,
              tooltip: deafened ? l10n.stageUnmute : l10n.stageMute,
              semanticLabel: l10n.stageMute,
              toggled: deafened,
              onPressed: () => unawaited(session.toggleSelfDeafen()),
              settingsTooltip: l10n.voiceControlOutputSettings,
              onSettingsPressed: (BuildContext anchor) =>
                  openDeviceMenu(anchor, VoiceMenuDeviceKind.output),
            ),
            disconnect,
          ];
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: mobile ? _kMobileGap : _kGap,
      children: children,
    );
  }
}
