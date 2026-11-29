import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/menu_device_kind.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_media_devices_provider.dart';
import 'package:fluxer_app/features/voice/utils/media/voice_media_device_label.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

const List<VoiceMediaDeviceOption> _kDefaultDeviceOnly =
    <VoiceMediaDeviceOption>[
      VoiceMediaDeviceOption(deviceId: kDefaultVoiceDeviceId, label: ''),
    ];

typedef VoiceMenuDeviceSelection = ({
  List<VoiceMediaDeviceOption> options,
  VoiceMediaDeviceOption selected,
});

VoiceMenuDeviceSelection watchVoiceMenuDevices(
  WidgetRef ref,
  VoiceMenuDeviceKind kind,
) {
  final VoiceMediaDevicesState devices = ref.watch(voiceMediaDevicesProvider);
  final VoiceSettingsState settings = ref.watch(voiceSettingsProvider);
  final (List<VoiceMediaDeviceOption> raw, String storedId) = switch (kind) {
    VoiceMenuDeviceKind.input => (devices.audioInputs, settings.inputDeviceId),
    VoiceMenuDeviceKind.output => (
      devices.audioOutputs,
      settings.outputDeviceId,
    ),
    VoiceMenuDeviceKind.camera => (devices.videoInputs, settings.videoDeviceId),
  };
  final List<VoiceMediaDeviceOption> options = raw.isEmpty
      ? _kDefaultDeviceOnly
      : raw;
  VoiceMediaDeviceOption? find(String id) => options
      .where((VoiceMediaDeviceOption option) => option.deviceId == id)
      .firstOrNull;
  return (
    options: options,
    selected: find(storedId) ?? find(kDefaultVoiceDeviceId) ?? options.first,
  );
}

Future<void> selectVoiceMenuDevice(
  WidgetRef ref,
  VoiceMenuDeviceKind kind,
  String deviceId,
) {
  final VoiceSettings notifier = ref.read(voiceSettingsProvider.notifier);
  return switch (kind) {
    VoiceMenuDeviceKind.input => notifier.setInputDeviceId(deviceId),
    VoiceMenuDeviceKind.output => notifier.setOutputDeviceId(deviceId),
    VoiceMenuDeviceKind.camera => notifier.setVideoDeviceId(deviceId),
  };
}

Widget voiceDeviceSubmenuItem(
  FluxerLocalizations l10n,
  WidgetRef ref,
  VoiceMenuDeviceKind kind,
) {
  final VoiceMenuDeviceSelection selection = watchVoiceMenuDevices(ref, kind);
  return FluxerMenuSubmenuItem(
    label: switch (kind) {
      VoiceMenuDeviceKind.input => l10n.audioAndVideoInputDeviceLabel,
      VoiceMenuDeviceKind.output => l10n.audioAndVideoOutputDeviceLabel,
      VoiceMenuDeviceKind.camera => l10n.audioAndVideoCameraLabel,
    },
    hint: voiceMediaDeviceLabel(l10n, selection.selected),
    submenuBuilder: (BuildContext _) => <Widget>[
      for (final VoiceMediaDeviceOption device in selection.options)
        FluxerMenuRadioItem(
          label: voiceMediaDeviceLabel(l10n, device),
          icon: kind == VoiceMenuDeviceKind.camera
              ? PhosphorIconsFill.camera
              : null,
          isSelected: device.deviceId == selection.selected.deviceId,
          onPressed: () =>
              unawaited(selectVoiceMenuDevice(ref, kind, device.deviceId)),
        ),
    ],
  );
}
