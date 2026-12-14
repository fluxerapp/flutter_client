import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/utils/input_formatters.dart';
import 'package:fluxer_app/features/ui/input/fluxer_clipboard_scope.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchInput extends StatelessWidget {
  const ChannelSearchInput({
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.onSubmitted,
    required this.onKeyEvent,
    super.key,
  });

  static const double _kLineHeight = 1.25;

  final TextEditingController controller;
  final FocusNode focusNode;
  final String? hintText;
  final ValueChanged<String> onSubmitted;
  final FocusOnKeyEventCallback onKeyEvent;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: onKeyEvent,
      child: FluxerClipboardScope(
        controller: controller,
        focusNode: focusNode,
        builder:
            (
              BuildContext context,
              FluxerClipboardScopeState clipboardScope,
              FocusNode focusNode,
            ) => TextField(
              controller: controller,
              focusNode: focusNode,
              textInputAction: TextInputAction.search,
              autocorrect: false,
              inputFormatters: searchQueryInputFormatters(),
              cursorColor: colors.textPrimary,
              onSubmitted: onSubmitted,
              contextMenuBuilder: clipboardScope.buildContextMenu,
              style: context.textStyles.inputText.copyWith(
                color: colors.textPrimary,
                height: _kLineHeight,
              ),
              decoration: InputDecoration(
                isCollapsed: true,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: hintText,
                hintStyle: context.textStyles.inputHint.copyWith(
                  color: colors.textTertiary,
                  height: _kLineHeight,
                ),
              ),
            ),
      ),
    );
  }
}
