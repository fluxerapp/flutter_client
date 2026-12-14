import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class QuickSwitcherFooterCode extends StatelessWidget {
  const QuickSwitcherFooterCode({required this.symbol, super.key});

  static const double _kSize = 20;

  final String symbol;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      height: _kSize,
      constraints: const BoxConstraints(minWidth: _kSize),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: colors.backgroundPrimary,
        borderRadius: context.layout.radiusSm,
        border: Border.all(color: colors.backgroundModifierAccent),
      ),
      child: Center(
        widthFactor: 1,
        child: Text(
          symbol,
          style: context.textStyles.timestamp.copyWith(
            fontSize: 11,
            height: 18 / 11,
            fontWeight: FontWeight.w400,
            color: colors.textTertiary,
          ),
        ),
      ),
    );
  }
}
