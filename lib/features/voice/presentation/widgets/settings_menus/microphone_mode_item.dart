import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/microphone_mode_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/microphone_mode_label.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

Widget? microphoneModeItem(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required VoidCallback close,
}) {
  final MicrophoneMode? mode = ref.watch(microphoneModeProvider).value;
  if (mode == null) {
    return null;
  }
  return FluxerMenuItem(
    label: l10n.voiceMicrophoneMode,
    hint: microphoneModeLabel(l10n, mode),
    icon: PhosphorIconsBold.arrowSquareOut,
    onPressed: () {
      close();
      unawaited(showMicrophoneModePicker());
    },
  );
}
