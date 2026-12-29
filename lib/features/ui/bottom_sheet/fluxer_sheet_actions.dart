import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class FluxerSheetActions extends StatelessWidget {
  const FluxerSheetActions({required this.actions, super.key});

  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    if (usesDesktopPointerUi(context)) {
      return FluxerBottomSheetFooter(
        child: Wrap(
          alignment: WrapAlignment.end,
          spacing: layout.s2,
          runSpacing: layout.s2,
          children: actions,
        ),
      );
    }
    return FluxerBottomSheetFooter(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: layout.s2,
        children: actions.reversed.toList(),
      ),
    );
  }
}
