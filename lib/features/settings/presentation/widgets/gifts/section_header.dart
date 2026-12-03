import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class GiftSectionHeader extends StatelessWidget {
  const GiftSectionHeader({
    required this.title,
    this.description,
    this.trailing,
    super.key,
  });

  final String title;
  final String? description;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    return Padding(
      padding: EdgeInsets.only(bottom: layout.s4),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: layout.s2,
              children: <Widget>[
                Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: textStyles.heading.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                if (description != null)
                  Text(
                    description!,
                    style: textStyles.bodySmall.copyWith(
                      color: colors.textPrimaryMuted,
                    ),
                  ),
              ],
            ),
          ),
          if (trailing != null) ...<Widget>[
            SizedBox(width: layout.s3),
            trailing!,
          ],
        ],
      ),
    );
  }
}
