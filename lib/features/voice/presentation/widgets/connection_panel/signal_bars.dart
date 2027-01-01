import 'package:fluxer_app/material_ui.dart';

class ConnectionSignalBars extends StatelessWidget {
  const ConnectionSignalBars({
    required this.lit,
    required this.color,
    required this.unlitColor,
    required this.heights,
    required this.barWidth,
    required this.gap,
    super.key,
  });

  static const Duration _kRecolor = Duration(milliseconds: 180);
  static const Radius _kRadius = Radius.circular(1);

  final int lit;
  final Color color;
  final Color unlitColor;
  final List<double> heights;
  final double barWidth;
  final double gap;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.end,
    textDirection: TextDirection.ltr,
    spacing: gap,
    children: <Widget>[
      for (final (int index, double height) in heights.indexed)
        AnimatedContainer(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : _kRecolor,
          width: barWidth,
          height: height,
          decoration: BoxDecoration(
            color: index < lit ? color : unlitColor,
            borderRadius: const BorderRadius.all(_kRadius),
          ),
        ),
    ],
  );
}
