import 'dart:math' as math;

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class MediaViewerInfoBar extends StatelessWidget {
  const MediaViewerInfoBar({
    required this.parts,
    required this.viewportWidth,
    super.key,
  });

  static const double _kFontSize = 13;
  static const double _kLineHeight = 20;
  static const double _kSpacing = 18;
  static const double _kMaxWidth = 760;
  static const double _kMaxWidthFraction = 0.52;
  static const double _kFirstMaxWidth = 360;
  static const double _kFirstMaxWidthFraction = 0.26;
  static const List<Shadow> _kShadow = <Shadow>[
    Shadow(color: Color(0xAD000000), blurRadius: 12, offset: Offset(0, 1)),
  ];

  final List<String> parts;
  final double viewportWidth;

  @override
  Widget build(BuildContext context) {
    final TextStyle style = context.textStyles.bodyMedium.copyWith(
      color: Colors.white,
      fontSize: _kFontSize,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      height: _kLineHeight / _kFontSize,
      shadows: _kShadow,
    );
    final double maxWidth = math.min(
      viewportWidth * _kMaxWidthFraction,
      _kMaxWidth,
    );
    final double firstMaxWidth = math.min(
      viewportWidth * _kFirstMaxWidthFraction,
      _kFirstMaxWidth,
    );
    return IgnorePointer(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: _kSpacing,
          children: <Widget>[
            for (int index = 0; index < parts.length; index++)
              Flexible(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: index == 0 ? firstMaxWidth : double.infinity,
                  ),
                  child: Text(
                    parts[index],
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: style,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
