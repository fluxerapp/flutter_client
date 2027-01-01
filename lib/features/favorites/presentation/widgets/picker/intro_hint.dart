import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo_format.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';
import 'package:fluxer_app/features/input/providers/default_keybinds_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/keybind_hint/fluxer_keybind_hint.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FavoritesIntroHint extends ConsumerWidget {
  const FavoritesIntroHint({
    required this.touch,
    required this.onDismiss,
    this.arrowOffset = 0,
    super.key,
  });

  static const double estimatedHeight = 168;
  static const double _kArrowSize = 10;
  static const double _kBadgeSize = 36;
  static const double _kBadgeIconSize = 18;
  static const Radius _kRadius = Radius.circular(8);
  static const List<BoxShadow> _kDarkShadow = <BoxShadow>[
    BoxShadow(
      color: Color.fromRGBO(0, 0, 0, 0.24),
      blurRadius: 16,
      offset: Offset(0, 8),
    ),
  ];
  static const List<BoxShadow> _kLightShadow = <BoxShadow>[
    BoxShadow(
      color: Color.fromRGBO(0, 0, 0, 0.14),
      blurRadius: 16,
      offset: Offset(0, 8),
    ),
  ];

  final double arrowOffset;
  final bool touch;
  final VoidCallback onDismiss;

  List<String> _shortcut(WidgetRef ref) {
    final KeybindPreferencesState preferences = ref.watch(
      keybindPreferencesProvider,
    );
    for (final DefaultKeybind entry in resolveEffectiveKeybinds(
      defaults: ref.watch(defaultKeybindsProvider),
      customKeybinds: preferences.customKeybinds,
      disableBuiltinKeybinds: preferences.disableBuiltinKeybinds,
    )) {
      if (entry.action == KeybindAction.chatToggleFavorites &&
          entry.combo.key.isNotEmpty) {
        return formatKeybindComboChips(entry.combo);
      }
    }
    return const <String>[];
  }

  Widget _buildTouch(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: FluxerBottomSheet.cardColorOf(context),
          borderRadius: layout.radiusMd,
        ),
        child: Padding(
          padding: EdgeInsets.all(layout.s4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: layout.s4,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: layout.s3,
                children: <Widget>[
                  ExcludeSemantics(
                    child: Container(
                      width: _kBadgeSize,
                      height: _kBadgeSize,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: colors.brandPrimary.withValues(alpha: 0.16),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        PhosphorIconsFill.star,
                        size: _kBadgeIconSize,
                        color: colors.brandPrimaryLight,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      spacing: layout.s1,
                      children: <Widget>[
                        Semantics(
                          header: true,
                          child: Text(
                            l10n.favoriteItemsFirstTitle,
                            style: context.textStyles.bodyMedium.copyWith(
                              color: colors.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          l10n.favoriteItemsFirstTextTouch,
                          style: context.textStyles.bodySmall.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              FluxerButton.secondary(
                label: l10n.favoriteItemsGotIt,
                onPressed: onDismiss,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (touch) {
      return _buildTouch(context);
    }
    final colors = context.colors;
    final layout = context.layout;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool light = Theme.of(context).brightness == Brightness.light;
    final Color surface = fluxerFloatingSurfaceBackground(context);
    final List<String> keys = _shortcut(ref);
    final BorderSide side = BorderSide(color: colors.backgroundModifierAccent);
    return TapRegion(
      onTapOutside: (_) => onDismiss(),
      child: Semantics(
        container: true,
        explicitChildNodes: true,
        liveRegion: true,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            DecoratedBox(
              decoration: BoxDecoration(
                color: surface,
                borderRadius: const BorderRadius.all(_kRadius),
                border: Border.fromBorderSide(side),
                boxShadow: light ? _kLightShadow : _kDarkShadow,
              ),
              child: Padding(
                padding: EdgeInsets.all(layout.s3),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Semantics(
                      header: true,
                      child: Text(
                        l10n.favoriteItemsFirstTitle,
                        style: context.textStyles.label.copyWith(
                          color: colors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          height: 20 / 14,
                        ),
                      ),
                    ),
                    SizedBox(height: layout.s1),
                    Text(
                      l10n.favoriteItemsFirstText,
                      style: context.textStyles.bodySmall.copyWith(
                        color: colors.textSecondary,
                        fontSize: 13,
                        height: 18 / 13,
                      ),
                    ),
                    SizedBox(height: layout.s3),
                    Row(
                      spacing: layout.s2,
                      children: <Widget>[
                        Expanded(
                          child: keys.isEmpty
                              ? const SizedBox.shrink()
                              : Wrap(
                                  spacing: layout.s1,
                                  runSpacing: layout.s1,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: <Widget>[
                                    Text(
                                      l10n.favoriteItemsOpenFavorites,
                                      style: context.textStyles.timestamp
                                          .copyWith(
                                            color: colors.textSecondary,
                                            fontSize: 12,
                                          ),
                                    ),
                                    FluxerKeybindHint(keys: keys),
                                  ],
                                ),
                        ),
                        FluxerButton.primary(
                          label: l10n.favoriteItemsGotIt,
                          size: FluxerButtonSize.compact,
                          fitContent: true,
                          onPressed: onDismiss,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: -_kArrowSize / 2 - 1,
              left: arrowOffset,
              child: ExcludeSemantics(
                child: Transform.rotate(
                  angle: 0.785398,
                  child: Container(
                    width: _kArrowSize,
                    height: _kArrowSize,
                    decoration: BoxDecoration(
                      color: surface,
                      border: Border(top: side, left: side),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
