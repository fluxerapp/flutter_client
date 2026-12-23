import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_color_override_scope.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/material_ui.dart';

class StarfieldReadableContent extends StatefulWidget {
  const StarfieldReadableContent({required this.child, super.key});

  final Widget child;

  @override
  State<StarfieldReadableContent> createState() =>
      _StarfieldReadableContentState();
}

class _StarfieldReadableContentState extends State<StarfieldReadableContent> {
  static const double _kDangerWeight = 0.7;

  late ThemeData _theme;
  late FluxerColorTheme _colors;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final ThemeData theme = Theme.of(context);
    final FluxerColorTheme colors = theme.extension<FluxerColorTheme>()!;
    final Color danger = fluxerCssColorMix(
      colors.textDanger,
      colors.textPrimary,
      _kDangerWeight,
    );
    final InputDecorationThemeData input = theme.inputDecorationTheme;
    _colors = colors.copyWith(
      textTertiary: colors.textPrimaryMuted,
      textDanger: danger,
    );
    _theme = theme.copyWith(
      inputDecorationTheme: input.copyWith(
        errorStyle: (input.errorStyle ?? const TextStyle()).copyWith(
          color: danger,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _StarDimPainter(),
      child: Theme(
        data: _theme,
        child: FluxerColorOverrideScope(
          colors: _colors,
          textStyles: null,
          child: widget.child,
        ),
      ),
    );
  }
}

class _StarDimPainter extends CustomPainter {
  const _StarDimPainter();

  static const Color _kGlowPeak = Color(0xD919132E);
  static const double _kSpread = 8;
  static const Radius _kRadius = Radius.circular(16);
  static const MaskFilter _kSoftEdge = MaskFilter.blur(BlurStyle.normal, 12);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius((Offset.zero & size).inflate(_kSpread), _kRadius),
      Paint()
        ..color = _kGlowPeak
        ..blendMode = BlendMode.darken
        ..maskFilter = _kSoftEdge,
    );
  }

  @override
  bool shouldRepaint(_StarDimPainter oldDelegate) => false;
}
