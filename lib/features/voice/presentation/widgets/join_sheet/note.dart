import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceJoinSheetNote extends StatelessWidget {
  const VoiceJoinSheetNote({required this.icon, required this.text, super.key});

  final PhosphorIconData icon;
  final String text;

  static const double _kIconSize = 16;
  static const double _kTextSize = 13;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: context.layout.s2,
      children: <Widget>[
        ExcludeSemantics(
          child: PhosphorIcon(
            icon,
            size: _kIconSize,
            color: context.colors.textPrimaryMuted,
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: context.textStyles.bodySmall.copyWith(
              fontSize: _kTextSize,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
