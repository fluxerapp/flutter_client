import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class BookmarkLabelEditor extends StatefulWidget {
  const BookmarkLabelEditor({
    required this.initialValue,
    required this.inset,
    required this.maxWidth,
    required this.onSave,
    required this.onCancel,
    this.top = 4,
    super.key,
  });

  final String initialValue;
  final double inset;
  final double top;
  final double? maxWidth;
  final ValueChanged<String> onSave;
  final VoidCallback onCancel;

  @override
  State<BookmarkLabelEditor> createState() => _BookmarkLabelEditorState();
}

class _BookmarkLabelEditorState extends State<BookmarkLabelEditor> {
  static const double _kMinHeight = 28;
  static const double _kFontSize = 12;
  static const double _kLineHeight = 16;
  static const double _kPaddingHorizontal = 8;
  static const double _kEndPadding = 12;

  late final TextEditingController _controller = TextEditingController(
    text: widget.initialValue,
  );
  final FocusNode _focusNode = FocusNode();
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChange);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    if (!_focusNode.hasFocus) {
      _save();
    }
  }

  void _save() {
    if (_done) {
      return;
    }
    _done = true;
    widget.onSave(_controller.text);
  }

  void _cancel() {
    if (_done) {
      return;
    }
    _done = true;
    widget.onCancel();
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final BorderRadius radius = context.layout.radiusLg;
    final TextStyle style = context.textStyles.inputText.copyWith(
      fontSize: _kFontSize,
      height: _kLineHeight / _kFontSize,
      color: colors.textPrimary,
    );
    final double? maxWidth = widget.maxWidth;
    Widget field = CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.escape): _cancel,
      },
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        maxLength: kFavoriteNameMaxLength,
        maxLengthEnforcement: MaxLengthEnforcement.enforced,
        textInputAction: TextInputAction.done,
        style: style,
        onSubmitted: (_) => _save(),
        onTapOutside: (_) => _focusNode.unfocus(),
        decoration: InputDecoration(
          isDense: true,
          counterText: '',
          hintText: l10n.bookmarksAddALabel,
          hintStyle: style.copyWith(color: colors.textTertiary),
          filled: true,
          fillColor: fluxerFormSurfaceBackground(context),
          constraints: const BoxConstraints(minHeight: _kMinHeight),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: _kPaddingHorizontal,
            vertical: (_kMinHeight - _kLineHeight) / 2 - 1,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(color: colors.backgroundModifierAccent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(color: colors.backgroundModifierAccentFocus),
          ),
        ),
      ),
    );
    field = Semantics(
      label: l10n.bookmarksEditLabel,
      textField: true,
      child: field,
    );
    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: widget.inset,
        end: _kEndPadding,
        top: widget.top,
      ),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth ?? double.infinity),
          child: field,
        ),
      ),
    );
  }
}
