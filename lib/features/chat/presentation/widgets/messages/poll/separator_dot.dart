import 'package:fluxer_app/material_ui.dart';

class PollSeparatorDot extends StatelessWidget {
  const PollSeparatorDot({required this.color, super.key});

  static const double _kSize = 4;
  static const double _kOpacity = 0.6;

  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: _kSize,
    child: DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: color.a * _kOpacity),
      ),
    ),
  );
}
