import 'dart:async';
import 'dart:math' as math;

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
  int maxValue = kMaxVoiceVolumePercent,
}) {
  return FluxerMenuSliderItem(
    label: label,
    value: math.min(value, maxValue).toDouble(),
    minValue: kMinVoiceVolumePercent.toDouble(),
    maxValue: maxValue.toDouble(),
    factoryDefaultValue: kDefaultVoiceVolumePercent.toDouble(),
    enabled: enabled,
    onChanged: commitOnEnd ? null : (double next) => onChanged(next.round()),
    onChangeEnd: commitOnEnd ? (double next) => onChanged(next.round()) : null,
  );
}

Widget voiceBalanceSliderItem(
  FluxerLocalizations l10n, {
  required int value,
  required ValueChanged<int> onChanged,
}) {
  return FluxerMenuSliderItem(
    label: l10n.voiceParticipantMenuUserBalance,
    value: value.toDouble(),
    minValue: -kMaxBalancePercent.toDouble(),
    maxValue: kMaxBalancePercent.toDouble(),
    factoryDefaultValue: 0,
    formatValue: (double next) => voiceBalanceLabel(l10n, next.round()),
    onChangeEnd: (double next) => onChanged(next.round()),
  );
}

String voiceBalanceLabel(FluxerLocalizations l10n, int percent) {
  if (percent == 0) {
    return l10n.voiceBalanceCenter;
  }
  final String amount = l10n.settingsA11yPercent(percent.abs());
  return percent < 0
      ? l10n.voiceBalanceLeft(amount)
      : l10n.voiceBalanceRight(amount);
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
