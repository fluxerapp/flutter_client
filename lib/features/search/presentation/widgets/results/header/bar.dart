import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/header/scope_button.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/header/sort_button.dart';
import 'package:fluxer_app/features/search/providers/results_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchResultsHeader extends ConsumerWidget {
  const ChannelSearchResultsHeader({
    required this.channelId,
    required this.guildId,
    super.key,
  });

  static const double _kHeight = 56;
  static const double _kSpinnerSize = 18;

  final String channelId;
  final String? guildId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SearchResultsState state = ref.watch(
      searchResultsProvider(channelId, guildId),
    );
    final bool busy = state.isSearching || state.indexing;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.backgroundModifierHover),
        ),
      ),
      child: SizedBox(
        height: _kHeight,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: <Widget>[
              if (busy)
                const Padding(
                  padding: EdgeInsetsDirectional.only(end: 12),
                  child: SizedBox.square(
                    dimension: _kSpinnerSize,
                    child: FluxerLoadingSpinner(),
                  ),
                ),
              Expanded(
                child: Semantics(
                  header: true,
                  liveRegion: true,
                  child: Text(
                    _title(l10n, state),
                    style: context.textStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.colors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              if (!busy) ...<Widget>[
                ChannelSearchScopeButton(
                  channelId: channelId,
                  guildId: guildId,
                ),
                const SizedBox(width: 8),
                ChannelSearchSortButton(channelId: channelId, guildId: guildId),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _title(FluxerLocalizations l10n, SearchResultsState state) {
    if (state.isSearching) {
      return l10n.channelDetailsSearchTitle;
    }
    if (state.indexing) {
      return l10n.channelDetailsSearchIndexingTitle;
    }
    if (state.hasSearched && !state.hasFailure && !state.isUnsearchable) {
      return l10n.channelDetailsSearchResultCount(state.total);
    }
    return l10n.channelDetailsSearchResultTitle;
  }
}
