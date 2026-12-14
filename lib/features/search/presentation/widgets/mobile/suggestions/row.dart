import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchSuggestionRow extends StatelessWidget {
  const ChannelSearchSuggestionRow({
    required this.leading,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.trailing,
    super.key,
  });

  static const double leadingExtent = 32;
  static const double _kMinHeight = 48;

  final Widget leading;
  final String title;
  final String? subtitle;
  final String? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final String? sub = subtitle;
    final String? end = trailing;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: layout.radiusLg,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: _kMinHeight),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: layout.s1_5),
            child: Row(
              children: <Widget>[
                SizedBox(
                  width: leadingExtent,
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: leading,
                  ),
                ),
                SizedBox(width: layout.s3),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyles.bodyMedium.copyWith(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (sub != null && sub.isNotEmpty)
                        Text(
                          sub,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyles.bodySmall.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
                if (end != null) ...<Widget>[
                  SizedBox(width: layout.s2),
                  Text(
                    end,
                    style: context.textStyles.label.copyWith(
                      color: colors.textTertiary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
