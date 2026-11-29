import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/move_to_items.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/features/voice/utils/participant/own_device_controls.dart';
import 'package:fluxer_app/features/voice/utils/participant/participant_moderation.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';
import 'package:fluxer_dart/gateway.dart';

String voiceDeviceLabel(
  FluxerLocalizations l10n,
  VoiceState device, {
  required bool showConnectionId,
}) {
  final String? connectionId = device.connectionId;
  if (showConnectionId && connectionId != null) {
    return connectionId;
  }
  return device.isMobile
      ? l10n.voiceMenuMobileDevice
      : l10n.voiceMenuDesktopDevice;
}

Widget voiceCopyDeviceIdItem(
  FluxerLocalizations l10n, {
  required BuildContext hostContext,
  required VoidCallback close,
  required String connectionId,
}) {
  return FluxerMenuItem(
    label: l10n.voiceMenuCopyDeviceId,
    icon: PhosphorIconsBold.snowflake,
    onPressed: () {
      close();
      if (hostContext.mounted) {
        unawaited(copyToClipboard(context: hostContext, value: connectionId));
      }
    },
  );
}

Widget voiceDevicesSubmenuItem(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required BuildContext hostContext,
  required WidgetRef hostRef,
  required VoidCallback close,
  required List<VoiceState> devices,
  required bool isCurrentUser,
  required bool canModerate,
  required List<Channel> moveTargets,
  String? guildId,
}) {
  final bool showConnectionId = ref.watch(
    voiceSettingsProvider.select(
      (VoiceSettingsState s) => s.showVoiceConnectionId,
    ),
  );
  final String? localConnectionId = ref.watch(
    voiceSessionProvider.select((s) => s.activeConnectionId),
  );
  return FluxerMenuSubmenuItem(
    label: l10n.voiceMenuDevices(devices.length),
    submenuBuilder: (BuildContext _) => <Widget>[
      for (final VoiceState device in devices)
        FluxerMenuSubmenuItem(
          label: voiceDeviceLabel(
            l10n,
            device,
            showConnectionId: showConnectionId,
          ),
          hint: device.connectionId == localConnectionId
              ? l10n.voiceMenuThisDevice
              : null,
          submenuBuilder: (BuildContext _) => _deviceItems(
            l10n,
            ref,
            hostContext: hostContext,
            hostRef: hostRef,
            close: close,
            device: device,
            isLocal: device.connectionId == localConnectionId,
            isCurrentUser: isCurrentUser,
            canModerate: canModerate,
            moveTargets: moveTargets,
            guildId: guildId,
          ),
        ),
    ],
  );
}

List<Widget> _deviceItems(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required BuildContext hostContext,
  required WidgetRef hostRef,
  required VoidCallback close,
  required VoiceState device,
  required bool isLocal,
  required bool isCurrentUser,
  required bool canModerate,
  required List<Channel> moveTargets,
  required String? guildId,
}) {
  final String? connectionId = device.connectionId;
  final VoiceSession session = ref.read(voiceSessionProvider.notifier);
  final bool canManage = isCurrentUser || canModerate;
  return fluxerMenuGroups(<List<Widget>>[
    if (isCurrentUser)
      <Widget>[
        FluxerMenuCheckboxItem(
          label: l10n.voiceMenuMuteDevice,
          isChecked: device.selfMute,
          onPressed: () => isLocal
              ? unawaited(session.toggleSelfMute())
              : updateOwnDeviceVoiceState(
                  ref,
                  device,
                  selfMute: !device.selfMute,
                ),
        ),
        FluxerMenuCheckboxItem(
          label: l10n.voiceMenuDeafenDevice,
          isChecked: device.selfDeaf,
          onPressed: () => isLocal
              ? unawaited(session.toggleSelfDeafen())
              : updateOwnDeviceVoiceState(
                  ref,
                  device,
                  selfDeaf: !device.selfDeaf,
                ),
        ),
        if (device.selfVideo && !isLocal)
          FluxerMenuItem(
            label: l10n.voiceMenuTurnOffDeviceCamera,
            icon: PhosphorIconsFill.videoCameraSlash,
            onPressed: () {
              close();
              updateOwnDeviceVoiceState(ref, device, selfVideo: false);
            },
          ),
        if (device.selfStream && !isLocal)
          FluxerMenuItem(
            label: l10n.voiceMenuTurnOffDeviceStream,
            icon: PhosphorIconsFill.monitor,
            onPressed: () {
              close();
              updateOwnDeviceVoiceState(ref, device, selfStream: false);
            },
          ),
      ],
    <Widget>[
      if (guildId != null && moveTargets.isNotEmpty && canManage)
        voiceMoveToSubmenuItem(
          l10n,
          hostRef,
          hostContext: hostContext,
          close: close,
          guildId: guildId,
          userId: device.userId,
          connectionId: connectionId,
          channels: moveTargets,
        ),
      if (isLocal || (guildId != null && canManage))
        FluxerMenuItem(
          label: l10n.voiceMenuDisconnectDevice,
          icon: PhosphorIconsFill.phoneDisconnect,
          isDanger: true,
          onPressed: () {
            close();
            if (!hostContext.mounted) {
              return;
            }
            if (isLocal) {
              unawaited(
                leaveVoiceFromCallView(context: hostContext, ref: hostRef),
              );
              return;
            }
            unawaited(
              disconnectVoiceParticipant(
                ref: hostRef,
                guildId: guildId!,
                userId: device.userId,
                connectionId: connectionId,
                actionLabel: l10n.voiceMenuDisconnectDevice,
              ),
            );
          },
        ),
    ],
    if (connectionId != null)
      <Widget>[
        voiceCopyDeviceIdItem(
          l10n,
          hostContext: hostContext,
          close: close,
          connectionId: connectionId,
        ),
      ],
  ]);
}
