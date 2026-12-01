import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageBarRow extends StatelessWidget {
  const VoiceStageBarRow({
    required this.leading,
    required this.trailing,
    this.breakpoint = 520,
    super.key,
  });

  final Widget leading;
  final Widget trailing;
  final double breakpoint;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth < breakpoint) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: context.layout.s2,
            children: <Widget>[leading, trailing],
          );
        }
        return Row(
          spacing: context.layout.s3,
          children: <Widget>[
            Expanded(child: leading),
            Flexible(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: trailing,
              ),
            ),
          ],
        );
      },
    );
  }
}
