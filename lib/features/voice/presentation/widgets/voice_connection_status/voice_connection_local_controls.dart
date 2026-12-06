import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/voice/domain/menu_device_kind.dart';
import 'package:fluxer_app/features/voice/domain/stage_media_access.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/active_share_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/stream_settings_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/device.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/open_item.dart';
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
  const VoiceConnectionLocalControls({this.stage, super.key});

  final StageMediaAccess? stage;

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
    final StageMediaAccess? stage = this.stage;
    final bool audienceLocked = stage != null && !stage.speaker;
    final bool canStream = stage == null
        ? _canUseVideo(ref, voice.channelId)
        : stage.speaker && stage.canStream;
    final bool canVideo = hasCamera && canStream;
    final bool canToggleCamera = isConnected && canVideo;
    final bool canToggleScreen = isConnected && (stage == null || canStream);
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
            label: stage == null ? null : l10n.stagePanelVideo,
            tooltip: cameraSpeakersOnly
                ? l10n.stageCameraSpeakersOnly
                : l10n.voiceControlVideo,
            semanticLabel: cameraSpeakersOnly
                ? l10n.stageCameraSpeakersOnly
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
              label: stage == null ? null : l10n.stagePanelScreen,
              tooltip: cameraSpeakersOnly
                  ? l10n.stageScreenSpeakersOnly
                  : isScreenSharing
                  ? (desktop
                        ? l10n.voiceScreenShareConfigureTooltip
                        : l10n.voiceScreenShareEndTooltip)
                  : l10n.voiceControlStartScreenShare,
              semanticLabel: cameraSpeakersOnly
                  ? l10n.stageScreenSpeakersOnly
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

  bool _canUseVideo(WidgetRef ref, String? channelId) {
    if (channelId == null || channelId.isEmpty) {
      return true;
    }
    final int? permissionBits = ref
        .read(channelPermissionCacheProvider(readAccountUserId(ref)).notifier)
        .getChannelBits(channelId);
    if (permissionBits == null) {
      return true;
    }
    return hasPermission(permissionBits, Permission.stream);
  }
}
