import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/expected_engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/input_channel_count_provider.dart';
import 'package:fluxer_app/features/voice/providers/media_devices_provider.dart';
import 'package:fluxer_app/features/voice/utils/media/device_label.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

class VoiceInputAndOutputSettings extends ConsumerWidget {
  const VoiceInputAndOutputSettings({super.key});

  static const double _kDeviceMenuMinWidth = 280;
  static const int _kChannelPickerMinChannels = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoiceSettingsState settings = ref.watch(voiceSettingsProvider);
    final VoiceSettings notifier = ref.read(voiceSettingsProvider.notifier);
    final VoiceMediaDevicesState devices = ref.watch(voiceMediaDevicesProvider);
    final bool usesEngine = ref.watch(expectsEngineProvider);
    final bool isWindows = defaultTargetPlatform == TargetPlatform.windows;
    final bool splitsStreams =
        usesEngine &&
        (isWindows || defaultTargetPlatform == TargetPlatform.linux);
    final int channels = ref.watch(inputChannelCountProvider).value ?? 0;
    return FluxerSettingsSubsection(
      title: l10n.audioAndVideoInputAndOutputTitle,
      children: <Widget>[
        _deviceRow(
          l10n,
          label: l10n.audioAndVideoInputDeviceLabel,
          value: settings.inputDeviceId,
          devices: devices.audioInputs,
          onChanged: notifier.setInputDeviceId,
        ),
        if (channels >= _kChannelPickerMinChannels)
          FluxerSettingsCompactSelectRow<EngineInputChannels>(
            label: l10n.audioAndVideoInputChannelsLabel,
            description: l10n.audioAndVideoInputChannelsDescription,
            value: settings.activeInputChannels,
            items: <FluxerSelectItem<EngineInputChannels>>[
              for (final EngineInputChannels value
                  in EngineInputChannels.values)
                FluxerSelectItem<EngineInputChannels>(
                  value: value,
                  label: switch (value) {
                    EngineInputChannels.first =>
                      l10n.audioAndVideoInputChannelFirst,
                    EngineInputChannels.second =>
                      l10n.audioAndVideoInputChannelSecond,
                    EngineInputChannels.firstTwo =>
                      l10n.audioAndVideoInputChannelFirstTwo,
                  },
                ),
            ],
            onChanged: (EngineInputChannels value) =>
                unawaited(notifier.setActiveInputChannels(value)),
          ),
        if (usesEngine && isWindows)
          FluxerSettingsSwitchItem(
            label: l10n.audioAndVideoWindowsEffectsLabel,
            description: l10n.audioAndVideoWindowsEffectsDescription,
            value: settings.usesSystemEffects,
            onChanged: (bool value) =>
                unawaited(notifier.setUsesSystemEffects(value: value)),
          ),
        _deviceRow(
          l10n,
          label: l10n.audioAndVideoOutputDeviceLabel,
          value: settings.outputDeviceId,
          devices: devices.audioOutputs,
          onChanged: notifier.setOutputDeviceId,
        ),
        if (splitsStreams)
          _deviceRow(
            l10n,
            label: l10n.audioAndVideoStreamOutputLabel,
            description: l10n.audioAndVideoStreamOutputDescription,
            value: settings.streamOutputDeviceId,
            devices: devices.audioOutputs,
            first: FluxerSelectItem<String>(
              value: kSameAsVoiceDeviceId,
              label: l10n.audioAndVideoStreamOutputSameAsVoice,
            ),
            onChanged: notifier.setStreamOutputDeviceId,
          ),
      ],
    );
  }

  Widget _deviceRow(
    FluxerLocalizations l10n, {
    required String label,
    required String value,
    required List<VoiceMediaDeviceOption> devices,
    required Future<void> Function(String deviceId) onChanged,
    String? description,
    FluxerSelectItem<String>? first,
  }) {
    final List<FluxerSelectItem<String>> items = <FluxerSelectItem<String>>[
      ?first,
      for (final VoiceMediaDeviceOption device in withDefaultVoiceMediaDevice(
        devices,
      ))
        FluxerSelectItem<String>(
          value: device.deviceId,
          label: voiceMediaDeviceLabel(l10n, device),
        ),
    ];
    final bool isAvailable = items.any(
      (FluxerSelectItem<String> item) => item.value == value,
    );
    return FluxerSettingsCompactSelectRow<String>(
      label: label,
      description: description,
      value: isAvailable ? value : kDefaultVoiceDeviceId,
      items: items,
      controlWidth: FluxerSettingsSelectWidth.wide,
      menuMinWidth: _kDeviceMenuMinWidth,
      wrapMenuText: true,
      onChanged: (String deviceId) => unawaited(onChanged(deviceId)),
    );
  }
}
