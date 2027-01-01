import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/row.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceJoinSheetRoleOption extends StatelessWidget {
  const VoiceJoinSheetRoleOption({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onPressed,
    super.key,
  });

  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FluxerTappable(
      onTap: onPressed,
      button: false,
      checked: selected,
      inMutuallyExclusiveGroup: true,
      semanticLabel: '$title. $subtitle',
      excludeChildSemantics: true,
      focusRingRadius: context.layout.radiusXxl,
      builder: (BuildContext context, Set<WidgetState> states) =>
          VoiceJoinSheetRow(
            leading: FluxerRadioIndicator(selected: selected),
            title: title,
            subtitle: subtitle,
          ),
    );
  }
}
