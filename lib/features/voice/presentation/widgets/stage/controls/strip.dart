import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/bar.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageControlStrip extends StatelessWidget {
  const VoiceStageControlStrip({
    required this.mobile,
    this.leading,
    this.trailing,
    super.key,
  });

  final bool mobile;
  final Widget? leading;
  final Widget? trailing;

  static const double _kHeight = 80;

  @override
  Widget build(BuildContext context) {
    final double bottom = MediaQuery.paddingOf(context).bottom;
    final Widget? leading = this.leading;
    final Widget? trailing = this.trailing;
    return Container(
      constraints: BoxConstraints(minHeight: _kHeight + bottom),
      padding: EdgeInsets.fromLTRB(
        context.layout.s4,
        0,
        context.layout.s4,
        bottom,
      ),
      decoration: BoxDecoration(
        color: context.colors.backgroundSecondary,
        border: Border(
          top: BorderSide(color: context.colors.backgroundModifierAccent),
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Center(child: VoiceStageControlBar(mobile: mobile)),
          if (leading != null) PositionedDirectional(start: 0, child: leading),
          if (trailing != null) PositionedDirectional(end: 0, child: trailing),
        ],
      ),
    );
  }
}
