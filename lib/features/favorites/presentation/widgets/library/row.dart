import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/display/thumbnail.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/library/item_keys.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/library/preview_thumb.dart';
import 'package:fluxer_app/features/favorites/utils/labels.dart';
import 'package:fluxer_app/features/ui/checkbox/fluxer_checkbox.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FavoritesLibraryRow extends StatefulWidget {
  const FavoritesLibraryRow({
    required this.item,
    required this.open,
    required this.menuOpen,
    required this.selecting,
    required this.checked,
    required this.touch,
    required this.showTags,
    required this.divider,
    required this.actions,
    this.editor,
    super.key,
  });

  final FavoriteItem item;
  final bool open;
  final bool menuOpen;
  final bool selecting;
  final bool checked;
  final bool touch;
  final bool showTags;
  final bool divider;
  final FavoritesLibraryItemActions actions;
  final Widget? editor;

  @override
  State<FavoritesLibraryRow> createState() => _FavoritesLibraryRowState();
}

class _FavoritesLibraryRowState extends State<FavoritesLibraryRow> {
  static const double _kMinHeight = 56;
  static const double _kTouchMinHeight = 64;
  static const double _kThumb = 40;
  static const double _kGlyph = 20;
  static const double _kTagsMaxWidth = 192;
  static const double _kDateMinWidth = 56;
  static const double _kMore = 32;
  static const double _kTouchMore = 44;
  static const double _kMoreIcon = 20;

  final GlobalKey _moreKey = GlobalKey();
  bool _hovered = false;
  bool _moreFocused = false;

  void _openMenuFromButton() {
    final RenderObject? box = _moreKey.currentContext?.findRenderObject();
    final Rect? anchor = box is RenderBox && box.hasSize
        ? box.localToGlobal(Offset.zero) & box.size
        : null;
    widget.actions.onMenu(widget.item, anchor: anchor);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FavoriteItem item = widget.item;
    final bool highlighted = _hovered || widget.open || widget.menuOpen;
    final Color background = widget.checked
        ? colors.surfaceInteractiveSelectedBg
        : highlighted && !widget.touch
        ? colors.backgroundModifierHover
        : Colors.transparent;
    final TextStyle small = context.textStyles.timestamp.copyWith(
      color: colors.textPrimaryMuted,
      fontSize: 12,
      height: 16 / 12,
    );
    final String meta = favoriteMetaLine(l10n, item);
    final Widget main = favoritesLibraryItemKeys(
      item: item,
      selecting: widget.selecting,
      actions: widget.actions,
      child: FluxerTappable(
        onTap: () => widget.actions.onActivate(
          item,
          shift: HardwareKeyboard.instance.isShiftPressed,
        ),
        onLongPress: widget.touch
            ? () => widget.actions.onLongPress(item)
            : null,
        onSecondaryTapUp: widget.touch
            ? null
            : (TapUpDetails details) =>
                  widget.actions.onMenu(item, position: details.globalPosition),
        checked: widget.selecting ? widget.checked : null,
        expanded: widget.selecting || widget.touch ? null : widget.open,
        button: !widget.selecting,
        semanticLabel: item.name,
        semanticValue: meta,
        customSemanticsActions: favoritesLibrarySemanticsActions(
          l10n,
          item,
          widget.actions,
        ),
        excludeChildSemantics: true,
        focusRingOutset: -2,
        builder: (BuildContext context, Set<WidgetState> states) =>
            ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: widget.touch ? _kTouchMinHeight : _kMinHeight,
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  layout.s3,
                  layout.s2,
                  layout.s2,
                  layout.s2,
                ),
                child: Row(
                  spacing: layout.s3,
                  children: <Widget>[
                    if (widget.selecting)
                      ExcludeSemantics(
                        child: IgnorePointer(
                          child: FluxerCheckbox(
                            value: widget.checked,
                            onChanged: (_) {},
                          ),
                        ),
                      ),
                    FavoritePreviewThumb(
                      item: item,
                      selecting: widget.selecting,
                      borderRadius: layout.radiusMd,
                      child: Opacity(
                        opacity: item.isUnavailable ? 0.45 : 1,
                        child: FavoriteThumb(
                          item: item,
                          size: _kThumb,
                          glyphSize: _kGlyph,
                          borderRadius: layout.radiusMd,
                          background: colors.backgroundModifierHover,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 2,
                        children: <Widget>[
                          Text(
                            item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textStyles.bodyMedium.copyWith(
                              color: colors.textPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              height: 20 / 14,
                            ),
                          ),
                          Text(
                            meta,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: small.copyWith(
                              color: item.isUnavailable
                                  ? colors.textWarning
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (widget.showTags && item.tags.isNotEmpty)
                      ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: _kTagsMaxWidth,
                        ),
                        child: Text(
                          item.tags.take(2).join(', '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: small,
                        ),
                      ),
                    ConstrainedBox(
                      constraints: const BoxConstraints(
                        minWidth: _kDateMinWidth,
                      ),
                      child: Text(
                        favoriteAddedDate(l10n, item),
                        maxLines: 1,
                        textAlign: TextAlign.end,
                        style: small,
                      ),
                    ),
                  ],
                ),
              ),
            ),
      ),
    );
    final bool showMore =
        widget.touch || highlighted || _moreFocused || widget.menuOpen;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (widget.divider)
          Divider(
            height: 1,
            thickness: 1,
            color: colors.backgroundModifierAccent,
          ),
        MouseRegion(
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: AnimatedContainer(
            duration: context.motion.fast,
            color: background,
            child: Row(
              children: <Widget>[
                Expanded(child: main),
                if (!widget.selecting)
                  Padding(
                    padding: EdgeInsetsDirectional.only(end: layout.s2),
                    child: AnimatedOpacity(
                      opacity: showMore ? 1 : 0,
                      duration: context.motion.fast,
                      child: _MoreButton(
                        key: _moreKey,
                        size: widget.touch ? _kTouchMore : _kMore,
                        iconSize: _kMoreIcon,
                        label: l10n.favoriteItemsMore,
                        onPressed: _openMenuFromButton,
                        onFocusChange: (bool focused) =>
                            setState(() => _moreFocused = focused),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        ?widget.editor,
      ],
    );
  }
}

class _MoreButton extends StatelessWidget {
  const _MoreButton({
    required this.size,
    required this.iconSize,
    required this.label,
    required this.onPressed,
    required this.onFocusChange,
    super.key,
  });

  final double size;
  final double iconSize;
  final String label;
  final VoidCallback onPressed;
  final ValueChanged<bool> onFocusChange;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return FluxerTooltip(
      message: label,
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onFocusChange: onFocusChange,
        child: FluxerTappable(
          onTap: onPressed,
          semanticLabel: label,
          excludeChildSemantics: true,
          focusRingRadius: context.layout.radiusMd,
          focusRingOutset: -2,
          builder: (BuildContext context, Set<WidgetState> states) {
            final bool hovered = states.contains(WidgetState.hovered);
            return AnimatedContainer(
              duration: context.motion.fast,
              width: size,
              height: size,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: hovered
                    ? colors.backgroundModifierHover
                    : Colors.transparent,
                borderRadius: context.layout.radiusMd,
              ),
              child: PhosphorIcon(
                PhosphorIconsBold.dotsThree,
                size: iconSize,
                color: hovered ? colors.textPrimary : colors.textPrimaryMuted,
              ),
            );
          },
        ),
      ),
    );
  }
}
