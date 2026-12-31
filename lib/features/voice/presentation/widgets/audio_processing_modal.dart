import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/audio_processing_options.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

Future<void> showVoiceAudioProcessingModal(BuildContext context) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  if (!usesDesktopPointerUi(context)) {
    return FluxerBottomSheet.show<void>(
      context,
      title: l10n.voiceAudioProcessing,
      useRootNavigator: true,
      builder: (BuildContext context, _) => SingleChildScrollView(
        padding: FluxerBottomSheet.scrollViewPadding(
          context,
          padding: EdgeInsets.all(context.layout.s4),
        ),
        child: const VoiceAudioProcessingOptions(),
      ),
    );
  }
  return FluxerModal.show<void>(
    context,
    title: l10n.voiceAudioProcessing,
    builder: (BuildContext context, VoidCallback close) {
      return const VoiceAudioProcessingOptions();
    },
  );
}
