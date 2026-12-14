import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/query_controller.dart';
import 'package:fluxer_app/features/search/utils/input_formatters.dart';
import 'package:fluxer_app/features/ui/input/fluxer_clipboard_scope.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchInput extends StatelessWidget {
  const HeaderSearchInput({
    required this.controller,
    required this.focusNode,
    required this.textColor,
    required this.placeholderColor,
    required this.onTap,
    required this.onSubmitted,
    super.key,
  });

  final ChannelSearchQueryController controller;
  final FocusNode focusNode;
  final Color textColor;
  final Color placeholderColor;
  final VoidCallback onTap;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final TextStyle base = context.textStyles.bodySmall.copyWith(
      fontSize: 14,
      height: 1.25,
    );
    return FluxerClipboardScope(
      controller: controller,
      focusNode: focusNode,
      builder:
          (
            BuildContext context,
            FluxerClipboardScopeState clipboardScope,
            FocusNode focusNode,
          ) {
            return Semantics(
              hint: l10n.channelHeaderSearchShortcutsHint,
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                textAlignVertical: TextAlignVertical.center,
                inputFormatters: searchQueryInputFormatters(),
                style: base.copyWith(color: textColor),
                decoration: InputDecoration(
                  isDense: true,
                  visualDensity: VisualDensity.standard,
                  filled: false,
                  hintText: l10n.channelDetailsSearchHint,
                  hintStyle: base.copyWith(color: placeholderColor),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                ),
                textInputAction: TextInputAction.search,
                contextMenuBuilder: clipboardScope.buildContextMenu,
                onTap: onTap,
                onSubmitted: (_) => onSubmitted(),
              ),
            );
          },
    );
  }
}
