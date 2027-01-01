import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/output_route_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/native_route_picker_overlay.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaker_route.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

const Key kVoiceChangeAudioOutputKey = Key('voice-change-audio-output');

class VoiceChangeAudioOutputSettingsRow extends ConsumerWidget {
  const VoiceChangeAudioOutputSettingsRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool usesNativePicker = showNativeVoiceAudioRoutePicker();
    final String routeLabel = watchVoiceOutputLabel(ref, l10n);
    final Widget row = FluxerSettingsConfigureRow(
      key: kVoiceChangeAudioOutputKey,
      title: l10n.voiceChangeAudioOutputLabel,
      description: routeLabel,
      onConfigure: usesNativePicker
          ? () {}
          : () => unawaited(showVoiceOutputRouteSheet(context)),
      trailing: PhosphorIcon(
        PhosphorIconsBold.caretRight,
        size: 16,
        color: context.colors.textSecondary,
      ),
    );
    if (!usesNativePicker) {
      return row;
    }
    return VoiceNativeRoutePickerOverlay(
      label: l10n.voiceChangeAudioOutputLabel,
      value: routeLabel,
      child: row,
    );
  }
}

class VoiceChangeAudioOutputPanelRow extends ConsumerWidget {
  const VoiceChangeAudioOutputPanelRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final bool usesNativePicker = showNativeVoiceAudioRoutePicker();
    final String routeLabel = watchVoiceOutputLabel(ref, l10n);
    final Widget row = FluxerListRow(
      key: kVoiceChangeAudioOutputKey,
      leading: SizedBox(
        width: 40,
        height: 40,
        child: Center(
          child: PhosphorIcon(
            PhosphorIconsFill.speakerHigh,
            size: 20,
            color: colors.textPrimary,
          ),
        ),
      ),
      title: l10n.voiceChangeAudioOutputLabel,
      subtitle: routeLabel,
      trailing: PhosphorIcon(
        PhosphorIconsBold.caretRight,
        size: 18,
        color: colors.textPrimaryMuted,
      ),
      onTap: usesNativePicker
          ? null
          : () => unawaited(showVoiceOutputRouteSheet(context)),
    );
    if (!usesNativePicker) {
      return row;
    }
    return VoiceNativeRoutePickerOverlay(
      label: l10n.voiceChangeAudioOutputLabel,
      value: routeLabel,
      child: row,
    );
  }
}
