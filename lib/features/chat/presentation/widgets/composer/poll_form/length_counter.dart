import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:intl/intl.dart';

class PollLengthCounter extends StatelessWidget {
  const PollLengthCounter({
    required this.controller,
    required this.maxLength,
    super.key,
  });

  final TextEditingController controller;
  final int maxLength;

  @override
  Widget build(BuildContext context) {
    final NumberFormat format = NumberFormat.decimalPattern(
      FluxerLocalizations.of(context).localeName,
    );
    return ExcludeSemantics(
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: controller,
        builder: (BuildContext context, TextEditingValue value, _) => Text(
          '${format.format(value.text.length)}/${format.format(maxLength)}',
          style: context.textStyles.codeText.copyWith(
            color: Theme.of(context).brightness == Brightness.light
                ? context.colors.textPrimaryMuted
                : context.colors.textTertiary,
            fontSize: 12,
            height: 16 / 12,
            fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
          ),
        ),
      ),
    );
  }
}
