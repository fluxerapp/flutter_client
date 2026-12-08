import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/utils/composer/inline_expression_panel_layout.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/in_app/deck.dart';
import 'package:fluxer_app/features/shell/foldable/crease_overlay_layout.dart';
import 'package:fluxer_app/material_ui.dart';

class InAppNotificationOverlay extends StatelessWidget {
  const InAppNotificationOverlay({required this.child, super.key});

  static const double _kMaxWidth = 480;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!isFluxerNativeMobileOs) {
      return child;
    }
    final layout = context.layout;
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        child,
        Positioned(
          left: layout.s3,
          right: layout.s3,
          top:
              MediaQuery.paddingOf(context).top +
              kMobileChannelHeaderHeight +
              layout.s2,
          child: CreaseAwareAlign(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _kMaxWidth),
              child: const InAppNotificationDeck(),
            ),
          ),
        ),
      ],
    );
  }
}
