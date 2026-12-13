import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FavoriteRenameField extends StatefulWidget {
  const FavoriteRenameField({
    required this.item,
    required this.onDone,
    super.key,
  });

  final FavoriteItem item;
  final void Function(FavoriteItem item, String? name) onDone;

  @override
  State<FavoriteRenameField> createState() => _FavoriteRenameFieldState();
}

class _FavoriteRenameFieldState extends State<FavoriteRenameField> {
  static const double _kHeight = 32;
  static const double _kFontSize = 14;

  late final TextEditingController _controller =
      TextEditingController(text: widget.item.name)
        ..selection = TextSelection(
          baseOffset: 0,
          extentOffset: widget.item.name.length,
        );
  final FocusNode _focus = FocusNode(debugLabel: 'favorite-rename');
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocusChange);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focus.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _focus
      ..removeListener(_onFocusChange)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (!_focus.hasFocus) {
      _finish(_controller.text);
    }
  }

  void _finish(String? value) {
    if (_done) {
      return;
    }
    _done = true;
    widget.onDone(widget.item, value);
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      _finish(null);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final BorderRadius radius = context.layout.radiusMd;
    final Color fill = Theme.of(context).brightness == Brightness.light
        ? colors.backgroundPrimary
        : colors.backgroundTertiary;
    final OutlineInputBorder border = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(color: colors.backgroundModifierAccentFocus),
    );
    return TapRegion(
      onTapOutside: (_) {
        debugPrint('TAPOUT');
        _focus.unfocus();
      },
      child: Focus(
        onKeyEvent: _onKey,
        skipTraversal: true,
        canRequestFocus: false,
        child: SizedBox(
          height: _kHeight,
          child: TextField(
            controller: _controller,
            focusNode: _focus,
            maxLength: kFavoriteNameMaxLength,
            maxLengthEnforcement: MaxLengthEnforcement.enforced,
            textInputAction: TextInputAction.done,
            onSubmitted: _finish,
            cursorColor: colors.textPrimary,
            style: context.textStyles.bodySmall.copyWith(
              color: colors.textPrimary,
              fontSize: _kFontSize,
              height: 1.2,
            ),
            decoration: InputDecoration(
              counterText: '',
              isDense: true,
              filled: true,
              fillColor: fill,
              semanticCounterText: '',
              hintText: FluxerLocalizations.of(context).favoriteItemsName,
              hintStyle: context.textStyles.bodySmall.copyWith(
                color: colors.textTertiary,
                fontSize: _kFontSize,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: context.layout.s2,
                vertical: 8,
              ),
              border: border,
              enabledBorder: border,
              focusedBorder: border,
            ),
          ),
        ),
      ),
    );
  }
}
