import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class AccountSwitcherTileBadge extends StatelessWidget {
  const AccountSwitcherTileBadge({
    required this.size,
    required this.background,
    required this.foreground,
    required this.icon,
    this.iconScale = 0.6,
    super.key,
  });

  final double size;
  final Color background;
  final Color foreground;
  final PhosphorIconData icon;
  final double iconScale;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: Center(
        child: PhosphorIcon(icon, size: size * iconScale, color: foreground),
      ),
    );
  }
}
