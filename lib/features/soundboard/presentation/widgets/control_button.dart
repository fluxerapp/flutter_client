import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/soundboard/providers/open_provider.dart';
import 'package:fluxer_app/features/soundboard/utils/open_soundboard.dart';
import 'package:fluxer_app/features/voice/domain/hud_tone.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_control_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class SoundboardControlButton extends ConsumerWidget {
  const SoundboardControlButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => VoiceHudControlButton(
    icon: PhosphorIconsBold.waveform,
    tone: ref.watch(openSoundboardProvider) == null
        ? VoiceHudTone.neutral
        : VoiceHudTone.success,
    tooltip: FluxerLocalizations.of(context).soundboardTitle,
    onPressed: (BuildContext anchor) => unawaited(openSoundboard(anchor, ref)),
  );
}
