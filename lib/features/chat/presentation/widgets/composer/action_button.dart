import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/enabled_opacity.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/wide_composer_layout.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class ComposerActionButton extends ConsumerWidget {
  const ComposerActionButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.keybindAction,
    this.iconSize = _kIconSize,
    this.touchSize = FluxerButtonSize.small,
    this.leadingTouchGap = false,
    this.active = false,
    this.expanded,
  });

  static const double _kIconSize = 24;

  final IconData icon;
  final VoidCallback? onPressed;
  final String tooltip;
  final KeybindAction? keybindAction;
  final double iconSize;
  final FluxerButtonSize touchSize;
  final bool leadingTouchGap;
  final bool active;
  final bool? expanded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Widget button = isTouchPrimaryInput(ref)
        ? FluxerButton.circleAlt(
            icon: icon,
            size: touchSize,
            iconSize: iconSize,
            semanticLabel: tooltip,
            onPressed: onPressed,
          )
        : WideComposerMouseButton(
            icon: icon,
            tooltip: tooltip,
            keybindAction: keybindAction,
            active: active,
            expanded: expanded,
            onPressed: onPressed,
          );
    final Widget wrapped = ComposerEnabledOpacity(
      enabled: onPressed != null,
      child: button,
    );
    if (!leadingTouchGap) {
      return wrapped;
    }
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: WideComposerLayout.actionGap,
      ),
      child: wrapped,
    );
  }
}
