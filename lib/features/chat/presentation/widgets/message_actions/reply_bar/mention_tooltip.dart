import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';

class ReplyMentionTooltipContent extends StatelessWidget {
  const ReplyMentionTooltipContent({required this.lines, super.key});

  static const double _kLineGap = 4;

  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: FluxerTooltipMaxWidth.xl.width!),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: _kLineGap,
        children: <Widget>[
          for (final String line in lines)
            Text(line, textAlign: TextAlign.center, softWrap: true),
        ],
      ),
    );
  }
}
