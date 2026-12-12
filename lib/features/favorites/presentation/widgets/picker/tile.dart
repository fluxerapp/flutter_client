import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/display/badge.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/display/thumbnail.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/editor/rename_field.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/utils/labels.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/providers/keyboard_mode_provider.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';

enum FavoriteTileArrow { up, down, left, right }

class FavoriteTile extends ConsumerStatefulWidget {
  const FavoriteTile({
    required this.item,
    required this.focusNode,
    required this.touch,
    required this.renaming,
    required this.showGifBadge,
    required this.highlighted,
    required this.onActivate,
    required this.onHover,
    required this.onMenu,
    required this.onRename,
    required this.onRenameDone,
    required this.onRemove,
    required this.onArrow,
    super.key,
  });

  final FavoriteItem item;
  final FocusNode focusNode;
  final bool touch;
  final bool renaming;
  final bool showGifBadge;
  final bool highlighted;
  final void Function(FavoriteItem item, {required bool shift}) onActivate;
  final ValueChanged<FavoriteItem?> onHover;
  final void Function(FavoriteItem item, Offset? position) onMenu;
  final ValueChanged<FavoriteItem> onRename;
  final void Function(FavoriteItem item, String? name) onRenameDone;
  final ValueChanged<FavoriteItem> onRemove;
  final void Function(FavoriteItem item, FavoriteTileArrow arrow) onArrow;

  @override
  ConsumerState<FavoriteTile> createState() => _FavoriteTileState();
}

class _FavoriteTileState extends ConsumerState<FavoriteTile> {
  static const Duration _kHoverPreviewDelay = Duration(milliseconds: 140);
  static const double _kPressedScale = 0.97;
  static const double _kOptimisticOpacity = 0.72;
  static const double _kRingWidth = 2;
  static const double _kRestoreSize = 28;
  static const double _kRestoreIconSize = 16;

  bool _hovering = false;
  Timer? _hoverTimer;

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_onFocusChange);
  }

  @override
  void didUpdateWidget(FavoriteTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      oldWidget.focusNode.removeListener(_onFocusChange);
      widget.focusNode.addListener(_onFocusChange);
    }
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocusChange);
    _hoverTimer?.cancel();
    super.dispose();
  }

  void _onFocusChange() {
    if (widget.focusNode.hasFocus) {
      widget.onHover(widget.item);
    }
  }

  void _onHoverChange(bool hovered) {
    _hoverTimer?.cancel();
    if (hovered) {
      widget.onHover(widget.item);
      _hoverTimer = Timer(_kHoverPreviewDelay, () {
        if (mounted) {
          setState(() => _hovering = true);
        }
      });
    } else if (_hovering) {
      setState(() => _hovering = false);
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (widget.renaming || event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final LogicalKeyboardKey key = event.logicalKey;
    final bool shift = HardwareKeyboard.instance.isShiftPressed;
    final bool command = isMacOsKeybindPlatform
        ? HardwareKeyboard.instance.isMetaPressed
        : HardwareKeyboard.instance.isControlPressed;
    if (event is KeyRepeatEvent &&
        key != LogicalKeyboardKey.arrowUp &&
        key != LogicalKeyboardKey.arrowDown &&
        key != LogicalKeyboardKey.arrowLeft &&
        key != LogicalKeyboardKey.arrowRight) {
      return KeyEventResult.ignored;
    }
    if (key == LogicalKeyboardKey.f2) {
      widget.onRename(widget.item);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.delete ||
        (key == LogicalKeyboardKey.backspace && command)) {
      widget.onRemove(widget.item);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter ||
        key == LogicalKeyboardKey.space) {
      widget.onActivate(widget.item, shift: shift);
      return KeyEventResult.handled;
    }
    final FavoriteTileArrow? arrow = switch (key) {
      LogicalKeyboardKey.arrowUp => FavoriteTileArrow.up,
      LogicalKeyboardKey.arrowDown => FavoriteTileArrow.down,
      LogicalKeyboardKey.arrowLeft =>
        Directionality.of(context) == TextDirection.rtl
            ? FavoriteTileArrow.right
            : FavoriteTileArrow.left,
      LogicalKeyboardKey.arrowRight =>
        Directionality.of(context) == TextDirection.rtl
            ? FavoriteTileArrow.left
            : FavoriteTileArrow.right,
      _ => null,
    };
    if (arrow == null) {
      return KeyEventResult.ignored;
    }
    widget.onArrow(widget.item, arrow);
    return KeyEventResult.handled;
  }

  void _openMenu([Offset? position]) {
    if (widget.touch) {
      FluxerHaptics.selection();
    }
    widget.onMenu(widget.item, position);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final BorderRadius radius = context.layout.radiusMd;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FavoriteItem item = widget.item;
    final bool canRestore = ref.watch(
      favoritesCopiesProvider.select(
        (FavoritesCopiesState state) => state.canRestore(item),
      ),
    );
    final bool keyboardMode = ref.watch(keyboardModeProvider);
    final String altText = item.altText?.trim() ?? '';
    final Color ringColor = Theme.of(context).brightness == Brightness.light
        ? colors.brandPrimary
        : colors.brandPrimaryLight;
    return Focus(
      onKeyEvent: _onKey,
      skipTraversal: true,
      canRequestFocus: false,
      child: FluxerTappable(
        focusNode: widget.focusNode,
        onTap: widget.renaming
            ? null
            : () => widget.onActivate(
                item,
                shift: HardwareKeyboard.instance.isShiftPressed,
              ),
        onLongPress: widget.touch ? _openMenu : null,
        onSecondaryTapUp: (TapUpDetails details) =>
            _openMenu(details.globalPosition),
        onHoverChange: _onHoverChange,
        showFocusRing: false,
        semanticLabel: favoriteSendLabel(l10n, item, canRestore: canRestore),
        semanticHint: altText.isEmpty ? null : altText,
        contextMenuSemanticLabel: l10n.a11yMoreOptions,
        customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
          CustomSemanticsAction(label: l10n.favoriteItemsRename): () =>
              widget.onRename(item),
          CustomSemanticsAction(
            label: l10n.favoriteItemsRemoveFromFavorites,
          ): () =>
              widget.onRemove(item),
        },
        excludeChildSemantics: !widget.renaming,
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool pressed = states.contains(WidgetState.pressed);
          final bool ring =
              widget.highlighted ||
              (keyboardMode && states.contains(WidgetState.focused)) ||
              (!widget.touch && states.contains(WidgetState.hovered));
          return AnimatedScale(
            scale: pressed && !widget.renaming ? _kPressedScale : 1,
            duration: context.motion.fast,
            child: AnimatedOpacity(
              opacity: item.optimistic ? _kOptimisticOpacity : 1,
              duration: context.motion.normal,
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  FavoriteThumbnail(
                    item: item,
                    canRestore: canRestore,
                    hovering: _hovering,
                  ),
                  FavoriteBadge(
                    item: item,
                    showGif: widget.showGifBadge && _hovering,
                  ),
                  if (canRestore) _restoreBadge(context),
                  IgnorePointer(
                    child: AnimatedContainer(
                      duration: context.motion.fast,
                      decoration: BoxDecoration(
                        borderRadius: radius,
                        border: Border.all(
                          color: ring ? ringColor : Colors.transparent,
                          width: _kRingWidth,
                        ),
                      ),
                    ),
                  ),
                  if (widget.renaming)
                    PositionedDirectional(
                      start: context.layout.s1,
                      end: context.layout.s1,
                      bottom: context.layout.s1,
                      child: FavoriteRenameField(
                        item: item,
                        onDone: widget.onRenameDone,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _restoreBadge(BuildContext context) {
    final colors = context.colors;
    final bool light = Theme.of(context).brightness == Brightness.light;
    return Positioned(
      left: 0,
      right: 0,
      bottom: context.layout.s2,
      child: IgnorePointer(
        child: Center(
          child: AnimatedContainer(
            duration: context.motion.fast,
            width: _kRestoreSize,
            height: _kRestoreSize,
            decoration: BoxDecoration(
              color: _hovering
                  ? colors.surfaceInteractiveHoverBg
                  : light
                  ? colors.backgroundPrimary
                  : colors.backgroundTertiary,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: colors.backgroundModifierAccent),
            ),
            alignment: Alignment.center,
            child: PhosphorIcon(
              PhosphorIconsBold.arrowCounterClockwise,
              size: _kRestoreIconSize,
              color: light
                  ? colors.buttonGhostText
                  : colors.buttonSecondaryText,
            ),
          ),
        ),
      ),
    );
  }
}
