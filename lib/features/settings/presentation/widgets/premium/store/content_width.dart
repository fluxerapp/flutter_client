import 'dart:math' as math;

import 'package:fluxer_app/features/settings/presentation/widgets/wide_settings_content_layout.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class PremiumStoreContentWidth extends StatelessWidget {
  const PremiumStoreContentWidth({
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
    super.key,
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    if (isMobileLayout(context)) {
      return Padding(padding: padding, child: child);
    }
    final double gutter = wideSettingsContentEdgeGutter(context);
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double available = constraints.maxWidth;
        final double width = math.min(
          available,
          usesDesktopPointerUi(context)
              ? wideSettingsDesktopContentMaxWidth(context, available)
              : wideSettingsContentMaxWidth(context) + gutter * 2,
        );
        return Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: width,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                gutter,
                padding.top,
                gutter,
                padding.bottom,
              ),
              child: child,
            ),
          ),
        );
      },
    );
  }
}
