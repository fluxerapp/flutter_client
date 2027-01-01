import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/control_button.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_panel_settings.dart';
import 'package:fluxer_app/features/voice/domain/hud_tone.dart';
import 'package:fluxer_app/features/voice/domain/menu_device_kind.dart';
import 'package:fluxer_app/features/voice/domain/stage_menu_placement.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_channel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/active_share_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_control_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_more_options_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/stream_settings_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/device.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/open_item.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/hand_controls.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/role_controls.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/options_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/last_moderator_confirm.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/media_devices_provider.dart';
import 'package:fluxer_app/features/voice/providers/self_can_stream_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/features/voice/utils/diagnostics_report.dart';
import 'package:fluxer_app/features/voice/utils/media/stream_blocked_reason.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_actions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/fluxer_icons_fill.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/gateway.dart';

class VoiceDesktopControlBar extends ConsumerWidget {
  static const double kHeight =
      VoiceHudControlButton.kSize + (_kPadding * 2) + (_kBorderWidth * 2);
  static const double kMaxWidth =
      (_kMaxButtons * VoiceHudControlButton.kSize) +
      (_kMaxButtons * _kGap) +
      VoiceHudSeparator.kWidth +
      (_kPadding * 2) +
      (_kBorderWidth * 2);
  static const double _kPadding = 6;
  static const double _kBorderWidth = 1;
  static const double _kGap = 4;
  static const double _kTouchGap = 10;
  static const int _kMaxButtons = 7;
  static const int _kStageMaxButtons = 7;
  static const double _kRadius = VoiceHudControlButton.kRadius + _kPadding + 2;

  static double stageMaxWidthOf(BuildContext context) {
    final double gap = usesDesktopPointerUi(context) ? _kGap : _kTouchGap;
    return (_kStageMaxButtons * (VoiceHudControlButton.kSize + gap)) +
        VoiceHudSeparator.kWidth +
        (_kPadding * 2) +
        (_kBorderWidth * 2);
  }

  static const Color _kBorder = Color(0x1AFFFFFF);
  static const List<BoxShadow> _kShadow = <BoxShadow>[
    BoxShadow(color: Color(0x73000000), blurRadius: 24, offset: Offset(0, 8)),
  ];

  const VoiceDesktopControlBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final (bool isInVoice, bool isConnected) = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => (s.isInVoice, s.isConnected),
      ),
    );
    if (!isInVoice) {
      return const SizedBox.shrink();
    }
    final VoiceState? selfState = ref.watch(activeSelfVoiceStateProvider);
    final bool isMuted = selfState?.selfMute ?? false;
    final bool isDeafened = selfState?.selfDeaf ?? false;
    final bool isVideoOn = selfState?.selfVideo ?? false;
    final bool isScreenSharing = selfState?.selfStream ?? false;
    final bool canScreenShare = ref
        .watch(screenShareCapabilityProvider)
        .maybeWhen(data: (bool value) => value, orElse: () => false);
    final VoiceSession session = ref.read(voiceSessionProvider.notifier);
    final bool canStream = ref.watch(selfCanStreamProvider);
    final StageSessionChannel? stage = ref.watch(stageSessionChannelProvider);
    final String? videoBlocked = streamBlockedReason(
      isConnected: isConnected,
      active: isVideoOn,
      canStream: canStream,
      isStage: stage != null,
      noPermission: l10n.voiceControlVideoNoPermission,
      stageBlocked: l10n.voiceA11yStageMediaBlocked,
    );
    final String? screenShareBlocked = streamBlockedReason(
      isConnected: isConnected,
      active: isScreenSharing,
      canStream: canStream,
      isStage: stage != null,
      noPermission: l10n.voiceControlScreenShareNoPermission,
      stageBlocked: l10n.voiceA11yStageMediaBlocked,
    );
    final bool canToggleVideo = isConnected && videoBlocked == null;
    final bool canToggleShare = isConnected && screenShareBlocked == null;
    final Channel? stageChannel = stage == null
        ? null
        : ref.watch(channelByIdProvider(stage.channelId)).value;
    final bool stageSpeaker =
        stage != null &&
        ref.watch(stageSelfRoleProvider(stage.guildId, stage.channelId)) ==
            StageRole.speaker;

    void openSettings() => unawaited(openVoiceVideoSettings(context, ref));

    void toggleScreenShare() => unawaited(startOrStopScreenShare(context, ref));

    void openMenu(BuildContext anchor, VoiceHudMenuBuilder builder) =>
        unawaited(showVoiceHudMenu(anchor, ref, builder: builder));

    void openDeviceMenu(BuildContext anchor, VoiceMenuDeviceKind kind) {
      unawaited(ref.read(voiceMediaDevicesProvider.notifier).refresh());
      openMenu(
        anchor,
        (VoidCallback close) => VoiceDeviceSettingsMenu(
          kind: kind,
          hostContext: context,
          hostRef: ref,
          close: close,
        ),
      );
    }

    void openInputMenu(BuildContext anchor) =>
        openDeviceMenu(anchor, VoiceMenuDeviceKind.input);
    void openOutputMenu(BuildContext anchor) =>
        openDeviceMenu(anchor, VoiceMenuDeviceKind.output);
    void openCameraMenu(BuildContext anchor) =>
        openDeviceMenu(anchor, VoiceMenuDeviceKind.camera);

    void openScreenShareMenu(BuildContext anchor) => openMenu(
      anchor,
      (VoidCallback close) => isScreenSharing
          ? VoiceActiveShareMenu(
              onClose: close,
              onStop: () => unawaited(stopScreenShare(context, ref)),
              onChangeSource: () =>
                  unawaited(changeScreenShareSource(context, ref)),
              onOpenSettings: openSettings,
            )
          : VoiceStreamSettingsMenu(
              onClose: close,
              onOpenSettings: openSettings,
            ),
    );

    void openMoreOptionsMenu(BuildContext anchor) => openMenu(
      anchor,
      (VoidCallback close) => VoiceHudMoreOptionsMenu(
        onClose: close,
        onSwitchToStandard: () =>
            unawaited(confirmSwitchToStandardVoiceCall(context, ref)),
        onCopyDiagnostics: () => unawaited(copyVoiceDiagnostics(context)),
        onOpenSettings: openSettings,
      ),
    );

    final Widget mic = VoiceHudControlButton(
      icon: isMuted
          ? PhosphorIconsFill.microphoneSlash
          : PhosphorIconsFill.microphone,
      tone: isMuted ? VoiceHudTone.danger : VoiceHudTone.neutral,
      tooltip: isMuted ? l10n.voiceControlUnmute : l10n.voiceControlMute,
      semanticLabel: l10n.voiceControlMute,
      toggled: isMuted,
      onPressed: (_) => unawaited(session.toggleSelfMute()),
      onSecondaryPressed: openInputMenu,
      settingsTooltip: l10n.voiceControlInputSettings,
      onSettingsPressed: openInputMenu,
    );
    final Widget deafen = VoiceHudControlButton(
      icon: isDeafened
          ? FluxerIconsFill.headphonesSlash
          : PhosphorIconsFill.headphones,
      tone: isDeafened ? VoiceHudTone.danger : VoiceHudTone.neutral,
      tooltip: isDeafened ? l10n.voiceControlUndeafen : l10n.voiceControlDeafen,
      semanticLabel: l10n.voiceControlDeafen,
      toggled: isDeafened,
      onPressed: (_) => unawaited(session.toggleSelfDeafen()),
      onSecondaryPressed: openOutputMenu,
      settingsTooltip: l10n.voiceControlOutputSettings,
      onSettingsPressed: openOutputMenu,
    );
    final Widget camera = VoiceHudControlButton(
      icon: isVideoOn
          ? PhosphorIconsFill.camera
          : PhosphorIconsFill.cameraSlash,
      tone: isVideoOn ? VoiceHudTone.success : VoiceHudTone.neutral,
      tooltip: videoBlocked ?? l10n.voiceControlVideo,
      semanticLabel: l10n.voiceControlVideo,
      semanticHint: videoBlocked,
      toggled: isVideoOn,
      onPressed: canToggleVideo
          ? (_) => unawaited(session.toggleSelfVideo())
          : null,
      onSecondaryPressed: isConnected ? openCameraMenu : null,
      settingsTooltip: l10n.voiceControlCameraSettings,
      onSettingsPressed: openCameraMenu,
    );
    final Widget screen = VoiceHudControlButton(
      icon: PhosphorIconsFill.monitorPlay,
      tone: isScreenSharing ? VoiceHudTone.success : VoiceHudTone.neutral,
      tooltip: isScreenSharing
          ? l10n.voiceScreenShareEndTooltip
          : screenShareBlocked ?? l10n.voiceControlStartScreenShare,
      semanticLabel: l10n.voiceControlScreenShare,
      semanticHint: screenShareBlocked,
      toggled: isScreenSharing,
      onPressed: canToggleShare ? (_) => toggleScreenShare() : null,
      onSecondaryPressed: isConnected ? openScreenShareMenu : null,
      settingsTooltip: l10n.voiceControlScreenShareSettings,
      onSettingsPressed: isConnected ? openScreenShareMenu : null,
    );
    final bool hasSoundboard = ref.watch(soundboardCallProvider) != null;
    final double gapWidth = stage != null && !usesDesktopPointerUi(context)
        ? _kTouchGap
        : _kGap;
    final SizedBox gap = SizedBox(width: gapWidth);
    final List<Widget> children = stage == null
        ? <Widget>[
            mic,
            gap,
            deafen,
            gap,
            camera,
            if (canScreenShare) ...<Widget>[gap, screen],
            if (hasSoundboard) ...<Widget>[
              gap,
              const SoundboardControlButton(),
            ],
            gap,
            VoiceHudControlButton(
              icon: PhosphorIconsBold.dotsThree,
              tone: VoiceHudTone.neutral,
              tooltip: l10n.voiceControlMoreOptions,
              onPressed: openMoreOptionsMenu,
            ),
            gap,
            const VoiceHudSeparator(),
            gap,
            VoiceHudControlButton(
              icon: PhosphorIconsFill.phoneX,
              tone: VoiceHudTone.disconnect,
              tooltip: l10n.voiceControlDisconnect,
              onPressed: (_) =>
                  unawaited(endPhoneVoiceCall(context: context, ref: ref)),
            ),
          ]
        : <Widget>[
            VoiceStageControlSlot(
              shown: stageSpeaker,
              trailingGap: gapWidth,
              child: mic,
            ),
            deafen,
            VoiceStageControlSlot(
              shown: stageSpeaker,
              leadingGap: gapWidth,
              child: camera,
            ),
            if (canScreenShare)
              VoiceStageControlSlot(
                shown: stageSpeaker,
                leadingGap: gapWidth,
                child: screen,
              ),
            gap,
            VoiceStageRoleControls(stage: stage),
            VoiceStageHandControls(stage: stage, leadingGap: gapWidth),
            gap,
            if (stageChannel == null)
              const SizedBox.square(dimension: VoiceHudControlButton.kSize)
            else
              VoiceStageMenuButton(
                channel: stageChannel,
                placement: StageMenuPlacement.bar,
              ),
            gap,
            const VoiceHudSeparator(),
            gap,
            VoiceHudControlButton(
              icon: PhosphorIconsFill.phoneX,
              tone: VoiceHudTone.disconnect,
              tooltip: l10n.voiceControlDisconnect,
              onPressed: (_) =>
                  unawaited(leaveVoiceStageOrConfirm(context, ref)),
            ),
          ];

    return DecoratedBox(
      decoration: BoxDecoration(
        color: VoiceDesktopStage.kSurface,
        borderRadius: BorderRadius.circular(_kRadius),
        border: Border.all(color: _kBorder),
        boxShadow: _kShadow,
      ),
      child: Padding(
        padding: const EdgeInsets.all(_kPadding),
        child: Row(mainAxisSize: MainAxisSize.min, children: children),
      ),
    );
  }
}
