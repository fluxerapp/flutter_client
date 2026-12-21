import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class SplitFocusOutline extends StatelessWidget {
  const SplitFocusOutline({super.key});

  static const double _kWidth = 2;
  static const double _kAlpha = 0.14;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colors.textPrimary.withValues(alpha: _kAlpha),
          width: _kWidth,
        ),
      ),
    ),
  );
}
