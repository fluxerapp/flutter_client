import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/menu_device_kind.dart';
import 'package:fluxer_app/features/voice/domain/settings_menu_target.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/camera_preview/modal.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/device_items.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/input_profile_items.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/microphone_mode_item.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/open_item.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/volume_items.dart';
import 'package:fluxer_app/features/voice/providers/media_devices_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

Future<void> showVoiceDeviceSettingsMenu(
  BuildContext context,
  WidgetRef ref, {
  required VoiceMenuDeviceKind kind,
  required Offset position,
}) {
  unawaited(ref.read(voiceMediaDevicesProvider.notifier).refresh());
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return FluxerActionMenu.showReactive(
    context,
    position: position,
    sheetTitle: switch (kind) {
      VoiceMenuDeviceKind.input => l10n.voiceControlInputSettings,
      VoiceMenuDeviceKind.output => l10n.voiceControlOutputSettings,
      VoiceMenuDeviceKind.camera => l10n.voiceControlCameraSettings,
    },
    builder:
        (BuildContext menuContext, WidgetRef menuRef, VoidCallback close) =>
            buildVoiceDeviceSettingsItems(
              FluxerLocalizations.of(menuContext),
              menuRef,
              kind: kind,
              hostContext: context,
              hostRef: ref,
              close: close,
            ),
  );
}

List<Widget> buildVoiceDeviceSettingsItems(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required VoiceMenuDeviceKind kind,
  required BuildContext hostContext,
  required WidgetRef hostRef,
  required VoidCallback close,
}) {
  final VoiceSettingsMenuTarget target = kind == VoiceMenuDeviceKind.camera
      ? VoiceSettingsMenuTarget.video
      : VoiceSettingsMenuTarget.audio;
  final Widget settings = voiceSettingsMenuItem(
    l10n,
    close: close,
    target: target,
    onOpen: () =>
        unawaited(openVoiceVideoSettings(hostContext, hostRef, target: target)),
  );
  return fluxerMenuGroups(switch (kind) {
    VoiceMenuDeviceKind.input => <List<Widget>>[
      <Widget>[
        voiceDeviceSubmenuItem(l10n, ref, kind),
        voiceInputProfileSubmenuItem(l10n, ref),
        ?microphoneModeItem(l10n, ref, close: close),
      ],
      <Widget>[voiceInputVolumeItem(l10n, ref), voiceInputLevelItem()],
      <Widget>[settings],
    ],
    VoiceMenuDeviceKind.output => <List<Widget>>[
      <Widget>[voiceDeviceSubmenuItem(l10n, ref, kind)],
      <Widget>[voiceOutputVolumeItem(l10n, ref)],
      <Widget>[settings],
    ],
    VoiceMenuDeviceKind.camera => <List<Widget>>[
      <Widget>[
        voiceDeviceSubmenuItem(l10n, ref, kind),
        _mirrorCameraItem(l10n, ref),
      ],
      <Widget>[
        FluxerMenuItem(
          label: l10n.voiceMenuPreviewCamera,
          icon: PhosphorIconsFill.eye,
          onPressed: () {
            close();
            if (hostContext.mounted) {
              unawaited(showCameraPreviewModal(hostContext));
            }
          },
        ),
      ],
      <Widget>[settings],
    ],
  });
}

Widget _mirrorCameraItem(FluxerLocalizations l10n, WidgetRef ref) {
  final bool mirror = ref.watch(
    voiceSettingsProvider.select((VoiceSettingsState s) => s.mirrorCamera),
  );
  return FluxerMenuCheckboxItem(
    label: l10n.audioAndVideoMirrorCameraLabel,
    isChecked: mirror,
    onPressed: () => unawaited(
      ref.read(voiceSettingsProvider.notifier).setMirrorCamera(value: !mirror),
    ),
  );
}

class VoiceDeviceSettingsMenu extends ConsumerWidget {
  const VoiceDeviceSettingsMenu({
    required this.kind,
    required this.hostContext,
    required this.hostRef,
    required this.close,
    super.key,
  });

  final VoiceMenuDeviceKind kind;
  final BuildContext hostContext;
  final WidgetRef hostRef;
  final VoidCallback close;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: buildVoiceDeviceSettingsItems(
        FluxerLocalizations.of(context),
        ref,
        kind: kind,
        hostContext: hostContext,
        hostRef: hostRef,
        close: close,
      ),
    );
  }
}
