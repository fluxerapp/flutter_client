import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceJoinSheetEmptyMark extends StatelessWidget {
  const VoiceJoinSheetEmptyMark({super.key});

  static const double _kSize = 36;
  static const double _kIconSize = 20;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.colors.buttonSecondaryFill,
        ),
        child: SizedBox.square(
          dimension: _kSize,
          child: Center(
            child: PhosphorIcon(
              PhosphorIconsFill.usersThree,
              size: _kIconSize,
              color: context.colors.buttonSecondaryText,
            ),
          ),
        ),
      ),
    );
  }
}
