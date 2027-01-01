import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_truncated_tooltip_text.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ConnectionIdRow extends StatelessWidget {
  const ConnectionIdRow({required this.id, required this.isMobile, super.key});

  static const double _kIconSlot = 20;
  static const double _kIconSize = 14;
  static const double _kFontSize = 12;

  final String id;
  final bool isMobile;

  @override
  Widget build(BuildContext context) => Row(
    spacing: context.layout.s1,
    children: <Widget>[
      SizedBox(
        width: _kIconSlot,
        child: PhosphorIcon(
          isMobile ? PhosphorIconsBold.deviceMobile : PhosphorIconsBold.desktop,
          size: _kIconSize,
          color: context.colors.textTertiary,
        ),
      ),
      Expanded(
        child: FluxerTruncatedTooltipText(
          id,
          style: context.textStyles.timestamp.copyWith(
            fontSize: _kFontSize,
            height: 16 / _kFontSize,
            color: context.colors.textSecondary,
          ),
        ),
      ),
    ],
  );
}
