import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FavoritesLibraryNotice extends StatelessWidget {
  const FavoritesLibraryNotice({
    this.icon,
    this.title,
    this.text,
    this.action,
    super.key,
  });

  static const double _kIconSize = 32;
  static const double _kTextMaxWidth = 384;

  final IconData? icon;
  final String? title;
  final String? text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    return Semantics(
      container: true,
      liveRegion: title != null,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: layout.s4,
          vertical: layout.s5,
        ),
        decoration: BoxDecoration(
          color: fluxerFormSurfaceBackground(context),
          borderRadius: layout.radiusLg,
          border: Border.all(color: colors.backgroundModifierAccent),
        ),
        child: Column(
          spacing: layout.s2,
          children: <Widget>[
            if (icon != null)
              Padding(
                padding: EdgeInsets.only(bottom: layout.s1),
                child: ExcludeSemantics(
                  child: PhosphorIcon(
                    icon!,
                    size: _kIconSize,
                    color: colors.textPrimaryMuted,
                  ),
                ),
              ),
            if (title != null)
              Text(
                title!,
                textAlign: TextAlign.center,
                style: context.textStyles.bodyMedium.copyWith(
                  color: colors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  height: 20 / 15,
                ),
              ),
            if (text != null)
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _kTextMaxWidth),
                child: Padding(
                  padding: EdgeInsets.only(bottom: layout.s1),
                  child: Text(
                    text!,
                    textAlign: TextAlign.center,
                    style: context.textStyles.bodyMedium.copyWith(
                      color: colors.textSecondary,
                      fontSize: 14,
                      height: 20 / 14,
                    ),
                  ),
                ),
              ),
            ?action,
          ],
        ),
      ),
    );
  }
}
