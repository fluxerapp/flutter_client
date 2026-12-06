import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/voice/domain/menu_device_kind.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/active_share_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/stream_settings_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/device.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/open_item.dart';
import 'package:fluxer_app/features/voice/providers/self_can_stream_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_actions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/gateway.dart';

class VoiceConnectionLocalControls extends ConsumerWidget {
  const VoiceConnectionLocalControls({this.stageSpeaker, super.key});

  final bool? stageSpeaker;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoiceSessionState voice = ref.watch(voiceSessionProvider);
    final String? connectionId = voice.activeConnectionId;
    final VoiceState? selfVs = connectionId == null
        ? null
        : ref.watch(voiceStateForConnectionProvider(connectionId));
    final bool isConnected = voice.isConnected;
    final bool isCameraOn = selfVs?.selfVideo ?? false;
    final bool isScreenSharing = selfVs?.selfStream ?? false;
    final bool canScreenShare = ref
        .watch(screenShareCapabilityProvider)
        .maybeWhen(data: (bool value) => value, orElse: () => false);
    final bool hasCamera = ref
        .watch(videoCameraCapabilityProvider)
        .maybeWhen(data: (bool value) => value, orElse: () => false);
    final bool isStage = stageSpeaker != null;
    final bool audienceLocked = stageSpeaker == false;
    final bool canStream = ref.watch(selfCanStreamProvider);
    final bool canToggleCamera =
        isConnected && hasCamera && (isCameraOn || canStream);
    final bool canToggleScreen = isConnected && (isScreenSharing || canStream);
    final bool streamPermissionLocked = !isStage && isConnected && !canStream;
    final bool cameraSpeakersOnly = audienceLocked && isConnected;
    final bool desktop = usesDesktopPointerUi(context);

    void openCameraMenu(Offset position) => unawaited(
      showVoiceDeviceSettingsMenu(
        context,
        ref,
        kind: VoiceMenuDeviceKind.camera,
        position: position,
      ),
    );
    final List<Widget> controls = <Widget>[];
    if (hasCamera) {
      controls.add(
        Expanded(
          child: UserPanelMediaButton(
            icon: PhosphorIcon(
              desktop
                  ? (isCameraOn
                        ? PhosphorIconsFill.camera
                        : PhosphorIconsFill.cameraSlash)
                  : (isCameraOn
                        ? PhosphorIconsFill.videoCamera
                        : PhosphorIconsFill.videoCameraSlash),
            ),
            isActive: isCameraOn,
            enabled: canToggleCamera,
            ariaDisabled: cameraSpeakersOnly,
            label: !isStage ? null : l10n.stagePanelVideo,
            tooltip: cameraSpeakersOnly
                ? l10n.stageCameraSpeakersOnly
                : streamPermissionLocked && !isCameraOn
                ? l10n.voiceControlVideoNoPermission
                : l10n.voiceControlVideo,
            semanticLabel: cameraSpeakersOnly
                ? l10n.stageCameraSpeakersOnly
                : streamPermissionLocked && !isCameraOn
                ? l10n.voiceControlVideoNoPermission
                : null,
            onPressed: canToggleCamera
                ? () {
                    unawaited(
                      ref.read(voiceSessionProvider.notifier).toggleSelfVideo(),
                    );
                  }
                : null,
            onContextMenu: (TapDownDetails details) =>
                openCameraMenu(details.globalPosition),
            onLongPress: desktop
                ? null
                : () => openCameraMenu(contextMenuPositionAtCenter(context)),
          ),
        ),
      );
    }
    if (canScreenShare) {
      if (controls.isNotEmpty) {
        controls.add(SizedBox(width: context.layout.s1));
      }
      controls.add(
        Expanded(
          child: Builder(
            builder: (BuildContext anchor) => UserPanelMediaButton(
              icon: const PhosphorIcon(PhosphorIconsFill.monitorPlay),
              isActive: isScreenSharing,
              enabled: canToggleScreen,
              ariaDisabled: cameraSpeakersOnly,
              label: !isStage ? null : l10n.stagePanelScreen,
              tooltip: cameraSpeakersOnly
                  ? l10n.stageScreenSpeakersOnly
                  : streamPermissionLocked && !isScreenSharing
                  ? l10n.voiceControlScreenShareNoPermission
                  : isScreenSharing
                  ? (desktop
                        ? l10n.voiceScreenShareConfigureTooltip
                        : l10n.voiceScreenShareEndTooltip)
                  : l10n.voiceControlStartScreenShare,
              semanticLabel: cameraSpeakersOnly
                  ? l10n.stageScreenSpeakersOnly
                  : streamPermissionLocked && !isScreenSharing
                  ? l10n.voiceControlScreenShareNoPermission
                  : l10n.voiceControlScreenShare,
              onPressed: canToggleScreen
                  ? () => _onScreenSharePressed(
                      anchor,
                      ref,
                      isScreenSharing: isScreenSharing,
                      desktop: desktop,
                    )
                  : null,
              onContextMenu: desktop && canToggleScreen
                  ? (TapDownDetails _) => _showScreenShareMenu(
                      anchor,
                      ref,
                      isScreenSharing: isScreenSharing,
                    )
                  : null,
            ),
          ),
        ),
      );
    }
    if (controls.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(top: context.layout.s3),
      child: Row(children: controls),
    );
  }

  void _onScreenSharePressed(
    BuildContext anchor,
    WidgetRef ref, {
    required bool isScreenSharing,
    required bool desktop,
  }) {
    if (!isScreenSharing || !desktop) {
      unawaited(startOrStopScreenShare(anchor, ref));
      return;
    }
    _showScreenShareMenu(anchor, ref, isScreenSharing: true);
  }

  void _showScreenShareMenu(
    BuildContext anchor,
    WidgetRef ref, {
    required bool isScreenSharing,
  }) {
    void openSettings() => unawaited(openVoiceVideoSettings(anchor, ref));
    unawaited(
      showVoiceHudMenu(
        anchor,
        ref,
        builder: (VoidCallback close) => isScreenSharing
            ? VoiceActiveShareMenu(
                onClose: close,
                onStop: () => unawaited(stopScreenShare(anchor, ref)),
                onChangeSource: () =>
                    unawaited(changeScreenShareSource(anchor, ref)),
                onOpenSettings: openSettings,
              )
            : VoiceStreamSettingsMenu(
                onClose: close,
                onOpenSettings: openSettings,
              ),
      ),
    );
  }
}
