import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_variant.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/output_route_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/native_route_picker_overlay.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaker_route.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

const Key kAudioOutputButtonKey = Key('audio-output-button');

class AudioOutputButton extends ConsumerWidget {
  const AudioOutputButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool usesNativePicker = showNativeVoiceAudioRoutePicker();
    final Widget button = FluxerButton.circle(
      key: kAudioOutputButtonKey,
      icon: PhosphorIconsFill.speakerHigh,
      variant: FluxerButtonVariant.secondary,
      size: FluxerButtonSize.small,
      iconSize: 20,
      semanticLabel: l10n.voiceChangeAudioOutputLabel,
      onPressed: usesNativePicker
          ? () {}
          : () => unawaited(showVoiceOutputRouteSheet(context)),
    );
    if (!usesNativePicker) {
      return button;
    }
    return VoiceNativeRoutePickerOverlay(
      label: l10n.voiceChangeAudioOutputLabel,
      value: watchVoiceOutputLabel(ref, l10n),
      child: button,
    );
  }
}
