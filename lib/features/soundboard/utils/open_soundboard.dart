import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/soundboard/presentation/sheets/picker_sheet.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/call_scope.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/picker/picker.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_menu.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

Future<void> openSoundboard(BuildContext anchor, WidgetRef ref) =>
    usesDesktopPointerUi(anchor)
    ? showVoiceHudPopout(
        anchor,
        ref,
        placement: FluxerDesktopPlacement.aboveCenter,
        builder: (VoidCallback close) =>
            SoundboardCallScope(close: close, child: const SoundboardPicker()),
      )
    : showSoundboardSheet(anchor);
