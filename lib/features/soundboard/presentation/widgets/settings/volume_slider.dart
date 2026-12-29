import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/soundboard/providers/listener_prefs_provider.dart';
import 'package:fluxer_app/features/ui/slider/fluxer_slider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/widgets/adjustable_semantics.dart';

class SoundboardVolumeSlider extends ConsumerWidget {
  const SoundboardVolumeSlider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final double volume = ref.watch(
      soundboardListenerPrefsProvider.select(
        (SoundboardListenerPrefs prefs) => prefs.volume.toDouble(),
      ),
    );
    String percent(double value) => spokenPercent(l10n, value / 100);
    return FluxerSlider(
      semanticLabel: l10n.soundboardVolume,
      semanticValue: percent,
      value: volume,
      defaultValue: volume,
      factoryDefaultValue: kSoundboardVolumeDefault.toDouble(),
      step: 1,
      onValueRender: (double value) => Text(percent(value)),
      onValueChange: (double value) => unawaited(
        ref
            .read(soundboardListenerPrefsProvider.notifier)
            .setVolume(value.round()),
      ),
    );
  }
}
