import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/syntax_chip.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchFilterRow extends StatelessWidget {
  const HeaderSearchFilterRow({
    required this.syntaxLabel,
    required this.description,
    required this.textColor,
    required this.mutedColor,
    super.key,
  });

  final String syntaxLabel;
  final String? description;
  final Color textColor;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    final String? description = this.description;
    return Text.rich(
      TextSpan(
        children: <InlineSpan>[
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: MediaQuery.withNoTextScaling(
              child: HeaderSearchSyntaxChip(
                label: syntaxLabel,
                textColor: textColor,
              ),
            ),
          ),
          if (description != null && description.isNotEmpty)
            TextSpan(
              text: ' — $description',
              style: context.textStyles.bodySmall.copyWith(
                fontSize: 13,
                height: 1,
                color: mutedColor.withValues(alpha: 0.7),
                fontWeight: FontWeight.w400,
              ),
            ),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
