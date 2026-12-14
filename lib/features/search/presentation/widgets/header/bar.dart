import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/clear_button.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/field_colors.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/input.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/query_controller.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/scope_button.dart';
import 'package:fluxer_app/features/search/utils/input_formatters.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchBar extends StatelessWidget {
  const HeaderSearchBar({
    required this.width,
    required this.colors,
    required this.controller,
    required this.focusNode,
    required this.scope,
    required this.isGuildChannel,
    required this.onOpenScopeMenu,
    required this.onInputTap,
    required this.onSubmitted,
    required this.onClear,
    super.key,
  });

  static const double _kMinHeight = 36;

  final double width;
  final HeaderSearchFieldColors colors;
  final ChannelSearchQueryController controller;
  final FocusNode focusNode;
  final MessageSearchScopeFilter scope;
  final bool isGuildChannel;
  final Future<void> Function(Rect anchorRect) onOpenScopeMenu;
  final VoidCallback onInputTap;
  final VoidCallback onSubmitted;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final int length = controller.text.length;
    return SizedBox(
      width: width,
      child: AnimatedContainer(
        duration: context.motion.fast,
        constraints: const BoxConstraints(minHeight: _kMinHeight),
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: focusNode.hasFocus && !isFluxerMobileOs
                ? colors.borderFocused
                : colors.border,
          ),
        ),
        padding: const EdgeInsetsDirectional.fromSTEB(6, 2, 10, 2),
        child: Row(
          children: <Widget>[
            HeaderSearchScopeButton(
              colors: colors,
              scope: scope,
              isGuildChannel: isGuildChannel,
              onOpenMenu: onOpenScopeMenu,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: HeaderSearchInput(
                controller: controller,
                focusNode: focusNode,
                textColor: colors.text,
                placeholderColor: colors.placeholder,
                onTap: onInputTap,
                onSubmitted: onSubmitted,
              ),
            ),
            if (controller.showsCounter) ...<Widget>[
              FluxerCharacterCounter(
                current: length,
                max: kChannelSearchInputMaxLength,
              ),
              const SizedBox(width: 4),
            ],
            if (length > 0)
              TextFieldTapRegion(
                child: HeaderSearchClearButton(
                  colors: colors,
                  onPressed: onClear,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
