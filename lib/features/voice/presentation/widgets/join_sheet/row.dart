import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceJoinSheetRow extends StatelessWidget {
  const VoiceJoinSheetRow({
    required this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    super.key,
  });

  final Widget leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  static const double _kMinHeight = 60;
  static const double _kVerticalPadding = 10;
  static const double _kSubtitleSize = 13;

  @override
  Widget build(BuildContext context) {
    final String? subtitle = this.subtitle;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _kMinHeight),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.layout.groupRowInset,
          vertical: _kVerticalPadding,
        ),
        child: Row(
          spacing: context.layout.s3,
          children: <Widget>[
            leading,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                spacing: 2,
                children: <Widget>[
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.username.copyWith(height: 1.3),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: context.textStyles.bodySmall.copyWith(
                        fontSize: _kSubtitleSize,
                        height: 1.35,
                      ),
                    ),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}
