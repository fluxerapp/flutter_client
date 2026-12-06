import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStreamQualitySubmenu extends StatelessWidget {
  static const double kMenuWidth = 280;

  const VoiceStreamQualitySubmenu({
    required this.label,
    required this.builder,
    super.key,
  });

  final String label;
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    return FluxerDesktopSubmenuRow(
      label: label,
      width: kMenuWidth,
      builder: builder,
    );
  }
}
