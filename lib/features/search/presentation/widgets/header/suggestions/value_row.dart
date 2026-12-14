import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/syntax_chip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchValueRow extends StatelessWidget {
  const HeaderSearchValueRow({
    required this.label,
    required this.description,
    required this.isDefault,
    required this.textColor,
    required this.mutedColor,
    super.key,
  });

  final String label;
  final String? description;
  final bool isDefault;
  final Color textColor;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    final String? description = this.description;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Wrap(
          spacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            HeaderSearchSyntaxChip(label: label, textColor: textColor),
            if (isDefault)
              HeaderSearchSyntaxChip(
                label: FluxerLocalizations.of(
                  context,
                ).channelHeaderSearchDefaultBadge.toUpperCase(),
                textColor: mutedColor,
                compact: true,
              ),
          ],
        ),
        if (description != null && description.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              description,
              style: context.textStyles.bodySmall.copyWith(
                fontSize: 13,
                height: 1,
                color: mutedColor.withValues(alpha: 0.7),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
    );
  }
}
