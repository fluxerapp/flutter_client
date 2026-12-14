import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class HeaderSearchDateRow extends StatelessWidget {
  const HeaderSearchDateRow({
    required this.label,
    required this.textColor,
    required this.mutedColor,
    super.key,
  });

  final String label;
  final Color textColor;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        PhosphorIcon(PhosphorIconsFill.calendar, size: 20, color: mutedColor),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: context.textStyles.bodySmall.copyWith(
              fontSize: 15,
              height: 1.25,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
