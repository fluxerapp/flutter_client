import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/pressable.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/switcher_style.dart';
import 'package:fluxer_app/features/ui/painter/dashed_border_painter.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class AccountSwitcherAddTile extends StatelessWidget {
  const AccountSwitcherAddTile({
    required this.tileSize,
    required this.isFocused,
    required this.onTap,
    super.key,
  });

  final double tileSize;
  final bool isFocused;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String label = FluxerLocalizations.of(context).accountAdd;
    return Semantics(
      container: true,
      button: true,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: AccountSwitcherPressable(
        width: tileSize,
        onTap: (_) => onTap(),
        builder: (BuildContext context, bool hovered) {
          final bool active = hovered || isFocused;
          final Color foreground = active
              ? kAccountSwitcherText
              : kAccountSwitcherTextMuted;
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              AnimatedContainer(
                duration: context.motion.normal,
                width: tileSize,
                height: tileSize,
                decoration: BoxDecoration(
                  color: active ? kAccountSwitcherSubtleFill : null,
                  borderRadius: accountSwitcherTileRadius(tileSize),
                  border: active
                      ? Border.all(
                          color: kAccountSwitcherTextMuted,
                          width: kAccountSwitcherAddBorderWidth,
                        )
                      : null,
                ),
                child: CustomPaint(
                  foregroundPainter: active
                      ? null
                      : DashedBorderPainter(
                          color: kAccountSwitcherDashed,
                          shape: DashedBorderShape.roundedRectangle,
                          borderRadius: accountSwitcherTileCornerRadius(
                            tileSize,
                          ),
                        ),
                  child: Center(
                    child: PhosphorIcon(
                      PhosphorIconsRegular.plus,
                      size: tileSize * 0.32,
                      color: foreground,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: kAccountSwitcherNameGap),
              Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: accountSwitcherNameStyle(context, color: foreground),
              ),
            ],
          );
        },
      ),
    );
  }
}
