import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/input_level_meter.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Widget voiceVolumeSliderItem({
  required String label,
  required int value,
  required ValueChanged<int> onChanged,
  bool commitOnEnd = false,
  bool enabled = true,
}) {
  return FluxerMenuSliderItem(
    label: label,
    value: value.toDouble(),
    minValue: kMinVoiceVolumePercent.toDouble(),
    maxValue: kMaxVoiceVolumePercent.toDouble(),
    factoryDefaultValue: kDefaultVoiceVolumePercent.toDouble(),
    enabled: enabled,
    onChanged: commitOnEnd ? null : (double next) => onChanged(next.round()),
    onChangeEnd: commitOnEnd ? (double next) => onChanged(next.round()) : null,
  );
}

Widget voiceInputVolumeItem(FluxerLocalizations l10n, WidgetRef ref) {
  return voiceVolumeSliderItem(
    label: l10n.audioAndVideoInputVolumeLabel,
    value: ref.watch(
      voiceSettingsProvider.select((VoiceSettingsState s) => s.inputVolume),
    ),
    onChanged: (int next) => unawaited(
      ref.read(voiceSettingsProvider.notifier).setInputVolume(next),
    ),
  );
}

Widget voiceOutputVolumeItem(FluxerLocalizations l10n, WidgetRef ref) {
  return voiceVolumeSliderItem(
    label: l10n.audioAndVideoOutputVolumeLabel,
    value: ref.watch(
      voiceSettingsProvider.select((VoiceSettingsState s) => s.outputVolume),
    ),
    onChanged: (int next) => unawaited(
      ref.read(voiceSettingsProvider.notifier).setOutputVolume(next),
    ),
  );
}

Widget voiceInputLevelItem() =>
    const FluxerMenuCustomItem(child: VoiceInputLevelMeter());
