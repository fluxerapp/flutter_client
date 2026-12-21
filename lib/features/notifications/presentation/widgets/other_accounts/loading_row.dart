import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class OtherAccountLoadingRow extends StatelessWidget {
  const OtherAccountLoadingRow({super.key});

  static const double _kMinHeight = 40;
  static const double _kCircleSize = 32;
  static const double _kLineHeight = 12;
  static const double _kOpacity = 0.45;

  @override
  Widget build(BuildContext context) {
    final Color color = context.colors.backgroundModifierAccent;
    Widget line(double widthFactor) => FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: _kLineHeight,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(_kLineHeight / 2),
        ),
      ),
    );
    return ExcludeSemantics(
      child: Opacity(
        opacity: _kOpacity,
        child: Container(
          constraints: const BoxConstraints(minHeight: _kMinHeight),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            spacing: 10,
            children: <Widget>[
              Container(
                width: _kCircleSize,
                height: _kCircleSize,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 6,
                  children: <Widget>[line(0.45), line(0.8)],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
