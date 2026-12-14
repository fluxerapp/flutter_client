import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ChannelSearchSuggestionIcon extends StatelessWidget {
  const ChannelSearchSuggestionIcon(this.icon, {super.key});

  static const double _kSize = 20;

  final IconData icon;

  @override
  Widget build(BuildContext context) =>
      PhosphorIcon(icon, size: _kSize, color: context.colors.textSecondary);
}
