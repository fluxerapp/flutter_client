import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_banner_action.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_palette.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreBannerButton extends StatefulWidget {
  const PremiumStoreBannerButton({required this.action, super.key});

  final PremiumBannerAction action;

  @override
  State<PremiumStoreBannerButton> createState() =>
      _PremiumStoreBannerButtonState();
}

class _PremiumStoreBannerButtonState extends State<PremiumStoreBannerButton> {
  static const double _kRadius = 12;
  static const Cubic _kEase = Cubic(0.22, 1, 0.36, 1);

  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final PremiumPagePalette palette = PremiumStorePageScope.paletteOf(context);
    final VoidCallback? onPressed = widget.action.onPressed;
    final bool enabled = onPressed != null;
    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.action.label,
      excludeSemantics: true,
      onTap: onPressed,
      child: MouseRegion(
        cursor: enabled
            ? SystemMouseCursors.click
            : SystemMouseCursors.forbidden,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onPressed,
          child: Opacity(
            opacity: enabled ? 1 : 0.6,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              curve: _kEase,
              constraints: const BoxConstraints(minHeight: 40),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _hovered && enabled
                    ? palette.buttonHover
                    : palette.buttonFace,
                borderRadius: BorderRadius.circular(_kRadius),
              ),
              child: Text(
                widget.action.label,
                style: context.textStyles.display.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                  color: palette.buttonInk,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
