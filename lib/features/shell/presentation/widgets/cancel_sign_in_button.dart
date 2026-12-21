import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class CancelSignInButton extends StatelessWidget {
  const CancelSignInButton({super.key});

  @override
  Widget build(BuildContext context) {
    final String label = FluxerLocalizations.of(
      context,
    ).accountsRailCancelSignIn;
    return FluxerTappable(
      onTap: () => rootNavigatorKey.currentState?.maybePop(),
      semanticLabel: label,
      excludeChildSemantics: true,
      focusRingRadius: BorderRadius.circular(6),
      builder: (BuildContext context, Set<WidgetState> states) => Container(
        height: 28,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: states.contains(WidgetState.hovered)
              ? context.colors.backgroundModifierSelected
              : context.colors.backgroundModifierHover,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: context.colors.textPrimary,
            fontSize: 13,
            height: 16 / 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
