import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/query/token_field.dart';
import 'package:fluxer_app/features/shell/hosted_ui/iphone_duo_hosted_ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ChannelSearchTopBar extends StatelessWidget {
  const ChannelSearchTopBar({
    required this.controller,
    required this.focusNode,
    required this.tokens,
    required this.guildId,
    required this.isSearching,
    required this.onSubmitted,
    required this.onRemoveToken,
    required this.onClear,
    required this.onOpenFilters,
    super.key,
  });

  static const double _kIconSize = 20;

  final TextEditingController controller;
  final FocusNode focusNode;
  final List<SearchToken> tokens;
  final String? guildId;
  final bool isSearching;
  final ValueChanged<String> onSubmitted;
  final ValueChanged<SearchToken> onRemoveToken;
  final VoidCallback onClear;
  final VoidCallback onOpenFilters;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final bool showInAppBack = showsInAppShellBackButton(context);
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        showInAppBack ? layout.s1 : layout.s2,
        layout.s2,
        layout.s1,
        layout.s2,
      ),
      child: Row(
        children: <Widget>[
          if (showInAppBack)
            IconButton(
              icon: const PhosphorIcon(PhosphorIconsBold.caretLeft),
              iconSize: _kIconSize,
              color: context.colors.textSecondary,
              tooltip: l10n.back,
              onPressed: () => Navigator.of(context).pop(),
            ),
          Expanded(
            child: ChannelSearchField(
              controller: controller,
              focusNode: focusNode,
              tokens: tokens,
              guildId: guildId,
              hintText: l10n.channelDetailsSearchHint,
              isSearching: isSearching,
              onSubmitted: onSubmitted,
              onRemoveToken: onRemoveToken,
              onClear: onClear,
            ),
          ),
          IconButton(
            key: const ValueKey<String>('search-filter-button'),
            icon: const PhosphorIcon(PhosphorIconsFill.slidersHorizontal),
            iconSize: _kIconSize,
            color: context.colors.textPrimary,
            tooltip: l10n.channelSearchFiltersButton,
            onPressed: onOpenFilters,
          ),
        ],
      ),
    );
  }
}
