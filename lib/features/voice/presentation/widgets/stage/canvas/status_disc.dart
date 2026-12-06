import 'package:fluxer_app/material_ui.dart';

class VoiceStageStatusDisc extends StatelessWidget {
  const VoiceStageStatusDisc({
    required this.icon,
    required this.color,
    required this.background,
    this.size = 24,
    this.iconSize = 14,
    this.ring,
    this.ringWidth = _kRingWidth,
    super.key,
  });

  final IconData icon;
  final Color color;
  final Color background;
  final double size;
  final double iconSize;
  final Color? ring;
  final double ringWidth;

  static const double _kRingWidth = 2;

  @override
  Widget build(BuildContext context) {
    final Color? ring = this.ring;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        shape: BoxShape.circle,
        border: ring == null
            ? null
            : Border.all(
                color: ring,
                width: ringWidth,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
      ),
      child: Icon(icon, size: iconSize, color: color),
    );
  }
}
