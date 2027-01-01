import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_fade_switcher.dart';
import 'package:fluxer_app/features/voice/domain/local_streams.dart';
import 'package:fluxer_app/features/voice/domain/menu_device_kind.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/action_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_status/share_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/device.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_actions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

typedef PanelMediaAccess = ({
  bool connected,
  bool canStream,
  bool hasCamera,
  bool canShare,
});

class ConnectionMediaButtons extends ConsumerWidget {
  const ConnectionMediaButtons({
    required this.streams,
    required this.access,
    required this.extra,
    super.key,
  });

  static const double _kIconScale = 0.7;

  final LocalStreams streams;
  final PanelMediaAccess access;
  final Widget? extra;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Row(
    spacing: context.layout.s2,
    children: <Widget>[
      if (access.hasCamera) Expanded(child: _camera(context, ref)),
      if (access.canShare) Expanded(child: _share(context, ref)),
      if (extra case final Widget extra) Expanded(child: extra),
    ],
  );

  Widget _camera(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool isOn = streams.camera;
    final bool enabled = access.connected && (isOn || access.canStream);
    void openMenu(Offset position) => unawaited(
      showVoiceDeviceSettingsMenu(
        context,
        ref,
        kind: VoiceMenuDeviceKind.camera,
        position: position,
      ),
    );
    return ConnectionPanelActionButton(
      icon: FluxerFadeSwitcher(
        value: isOn,
        alignment: Alignment.center,
        minScale: _kIconScale,
        child: PhosphorIcon(
          isOn ? PhosphorIconsFill.camera : PhosphorIconsFill.cameraSlash,
        ),
      ),
      label: access.connected && !enabled
          ? l10n.voiceControlVideoNoPermission
          : isOn
          ? l10n.voicePanelTurnOffCamera
          : l10n.voicePanelTurnOnCamera,
      tone: isOn ? PanelActionTone.positive : PanelActionTone.neutral,
      toggled: isOn,
      isDisabled: !enabled,
      onPressed: enabled
          ? (_) => unawaited(
              ref.read(voiceSessionProvider.notifier).toggleSelfVideo(),
            )
          : null,
      onContextMenu: access.connected
          ? (_, Offset position) => openMenu(position)
          : null,
      onLongPress: access.connected && !usesDesktopPointerUi(context)
          ? (BuildContext anchor) =>
                openMenu(contextMenuPositionAtCenter(anchor))
          : null,
    );
  }

  Widget _share(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool isOn = streams.screen;
    final bool enabled = access.connected && (isOn || access.canStream);
    final bool desktop = usesDesktopPointerUi(context);
    return ConnectionPanelActionButton(
      icon: const PhosphorIcon(PhosphorIconsFill.monitorArrowUp),
      label: access.connected && !enabled
          ? l10n.voiceControlScreenShareNoPermission
          : !isOn
          ? l10n.voiceControlStartScreenShare
          : desktop
          ? l10n.voiceScreenShareConfigureTooltip
          : l10n.voiceScreenShareEndTooltip,
      tone: isOn ? PanelActionTone.positive : PanelActionTone.neutral,
      toggled: isOn,
      isDisabled: !enabled,
      onPressed: !enabled
          ? null
          : (BuildContext anchor) => isOn && desktop
                ? showConnectionShareMenu(anchor, ref, isSharing: true)
                : unawaited(startOrStopScreenShare(anchor, ref)),
      onContextMenu: enabled && desktop
          ? (BuildContext anchor, _) =>
                showConnectionShareMenu(anchor, ref, isSharing: isOn)
          : null,
    );
  }
}
