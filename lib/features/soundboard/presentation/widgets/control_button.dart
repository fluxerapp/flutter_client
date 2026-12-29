import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/soundboard/presentation/sheets/picker_sheet.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/call_scope.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/picker/picker.dart';
import 'package:fluxer_app/features/soundboard/providers/open_provider.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/voice/domain/hud_tone.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_control_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_menu.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class SoundboardControlButton extends ConsumerWidget {
  const SoundboardControlButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => VoiceHudControlButton(
    icon: PhosphorIconsBold.waveform,
    tone: ref.watch(openSoundboardProvider) == null
        ? VoiceHudTone.neutral
        : VoiceHudTone.success,
    tooltip: FluxerLocalizations.of(context).soundboardTitle,
    onPressed: (BuildContext anchor) => unawaited(
      usesDesktopPointerUi(context)
          ? showVoiceHudPopout(
              anchor,
              ref,
              placement: FluxerDesktopPlacement.aboveCenter,
              builder: (VoidCallback close) => SoundboardCallScope(
                close: close,
                child: const SoundboardPicker(),
              ),
            )
          : showSoundboardSheet(context),
    ),
  );
}
