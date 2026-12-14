import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchSectionHeader extends StatelessWidget {
  const ChannelSearchSectionHeader({
    required this.title,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final String? action = actionLabel;
    return Padding(
      padding: EdgeInsets.only(top: layout.s4, bottom: layout.s1),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: context.textStyles.label.copyWith(
                  color: colors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          if (action != null)
            Semantics(
              container: true,
              button: true,
              child: FluxerGestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onAction,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: layout.s1),
                  child: Text(
                    action,
                    style: context.textStyles.label.copyWith(
                      color: colors.textLink,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
