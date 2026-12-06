import 'package:fluxer_app/features/settings/presentation/widgets/wide_settings_content_layout.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class WideSettingsModalOverlay extends StatelessWidget {
  const WideSettingsModalOverlay({
    required this.child,
    this.maxModalWidth = kWideSettingsModalMaxWidth,
    super.key,
  });

  final Widget child;
  final double maxModalWidth;

  @override
  Widget build(BuildContext context) {
    final bool desktop = usesDesktopPointerUi(context);
    final EdgeInsets insets = desktop
        ? wideSettingsDesktopModalInsets(context)
        : wideSettingsModalInsets(context, maxModalWidth: maxModalWidth);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          FluxerGestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            behavior: HitTestBehavior.opaque,
            excludeFromSemantics: true,
            child: ColoredBox(
              color: Colors.black.withValues(alpha: desktop ? 0.85 : 0.35),
            ),
          ),
          Padding(
            padding: insets,
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: desktop
                      ? wideSettingsDesktopModalMaxWidth(context)
                      : maxModalWidth,
                ),
                child: child,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
