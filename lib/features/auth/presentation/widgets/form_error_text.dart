import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class AuthFormErrorText extends StatelessWidget {
  const AuthFormErrorText(this.errorText, {this.liveRegion = true, super.key});

  final String errorText;
  final bool liveRegion;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: liveRegion,
      label: errorText,
      child: ExcludeSemantics(
        child: Text(
          errorText,
          style: context.textStyles.bodySmall.copyWith(
            color: context.colors.textDanger,
          ),
        ),
      ),
    );
  }
}
