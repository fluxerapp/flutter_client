import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/providers/picker_model_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class SoundHoldHint extends ConsumerWidget {
  const SoundHoldHint({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool usable = ref.watch(
      soundPickerModelProvider.select(
        (SoundPickerModel model) =>
            model.sendBlock == null && model.sections.isNotEmpty,
      ),
    );
    if (!usable) {
      return const SizedBox.shrink();
    }
    return Text(
      FluxerLocalizations.of(context).soundboardHoldHint,
      textAlign: TextAlign.center,
      style: context.textStyles.bodySmall.copyWith(
        fontSize: 13,
        height: 18 / 13,
        color: context.colors.textTertiary,
      ),
    );
  }
}
