import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/utils/copies_status.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FavoritesCopiesStatusRow extends ConsumerWidget {
  const FavoritesCopiesStatusRow({super.key});

  static const double _kIconBox = 32;
  static const double _kIconSize = 18;
  static const double _kMaxWidth = 272;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final layout = context.layout;
    final FavoritesCopiesState state = ref.watch(favoritesCopiesProvider);
    final FavoritesCopiesStatusText text = favoritesCopiesStatusText(
      FluxerLocalizations.of(context),
      state,
    );
    final bool light = Theme.of(context).brightness == Brightness.light;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _kMaxWidth),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          layout.s2,
          layout.s1,
          layout.s2,
          layout.s2,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: <Widget>[
            Container(
              width: _kIconBox,
              height: _kIconBox,
              decoration: BoxDecoration(
                color: colors.backgroundModifierHover,
                borderRadius: layout.radiusMd,
              ),
              alignment: Alignment.center,
              child: PhosphorIcon(
                favoritesCopiesStatusIcon(state.phase),
                size: _kIconSize,
                color: colors.textSecondary,
              ),
            ),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                spacing: 2,
                children: <Widget>[
                  Text(
                    text.title,
                    style: context.textStyles.label.copyWith(
                      color: colors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      height: 18 / 14,
                    ),
                  ),
                  Text(
                    text.detail,
                    style: context.textStyles.timestamp.copyWith(
                      color: light ? colors.textSecondary : colors.textTertiary,
                      fontSize: 12,
                      height: 16 / 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
