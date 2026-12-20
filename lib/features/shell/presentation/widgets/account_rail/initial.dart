import 'package:fluxer_app/material_ui.dart';

class AccountRailInitial extends StatelessWidget {
  const AccountRailInitial({
    required this.text,
    required this.color,
    required this.size,
    super.key,
  });

  static const double _kSmallBelow = 24;

  final String text;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final String name = text.trim();
    return Center(
      child: Text(
        name.isEmpty ? '' : name.characters.first.toUpperCase(),
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          color: color,
          fontSize: size < _kSmallBelow ? 9 : 15,
          height: 1.2,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
