import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class IdentifierHintText extends StatelessWidget {
  const IdentifierHintText(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: context.textStyles.bodySmall.copyWith(
      color: context.colors.textTertiary,
      height: 20 / 14,
    ),
  );
}
