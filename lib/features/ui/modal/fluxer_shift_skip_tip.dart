import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FluxerShiftSkipTip extends StatelessWidget {
  const FluxerShiftSkipTip({super.key});

  static const double _kFontSize = 13;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final TextStyle base = context.textStyles.bodySmall.copyWith(
      fontSize: _kFontSize,
      height: 1.4,
      color: context.colors.textPrimaryMuted,
    );
    return Text.rich(
      TextSpan(
        style: base,
        children: <InlineSpan>[
          TextSpan(
            text: l10n.confirmShiftSkipTipLabel,
            style: base.copyWith(
              color: context.colors.accentSuccess,
              fontWeight: FontWeight.w700,
            ),
          ),
          const TextSpan(text: ' '),
          TextSpan(
            text: l10n.confirmShiftSkipTipBody(l10n.confirmShiftKeyLabel),
          ),
        ],
      ),
    );
  }
}
