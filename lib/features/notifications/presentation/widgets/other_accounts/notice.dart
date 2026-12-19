import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class OtherAccountNotice extends StatelessWidget {
  const OtherAccountNotice({required this.text, this.action, super.key});

  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    child: Row(
      spacing: 8,
      children: <Widget>[
        Expanded(
          child: Text(
            text,
            style: context.textStyles.timestamp.copyWith(
              color: context.colors.textTertiary,
            ),
          ),
        ),
        ?action,
      ],
    ),
  );
}
