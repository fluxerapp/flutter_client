import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageSkeletonCell extends StatelessWidget {
  const VoiceStageSkeletonCell({required this.opacity, super.key});

  final Animation<double> opacity;

  static const double _kAvatarSize = 56;
  static const double _kBarHeight = 10;

  @override
  Widget build(BuildContext context) {
    final Color fill = context.colors.backgroundModifierAccent;
    return ExcludeSemantics(
      child: FadeTransition(
        opacity: opacity,
        child: Padding(
          padding: EdgeInsets.only(top: context.layout.s1),
          child: Column(
            spacing: context.layout.s2,
            children: <Widget>[
              Container(
                width: _kAvatarSize,
                height: _kAvatarSize,
                decoration: BoxDecoration(color: fill, shape: BoxShape.circle),
              ),
              Padding(
                padding: EdgeInsets.only(top: context.layout.s1),
                child: Container(
                  width: _kAvatarSize,
                  height: _kBarHeight,
                  decoration: BoxDecoration(
                    color: fill,
                    borderRadius: context.layout.radiusSm,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
