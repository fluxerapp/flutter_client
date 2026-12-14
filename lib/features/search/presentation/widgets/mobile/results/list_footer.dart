import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchListFooter extends StatelessWidget {
  const ChannelSearchListFooter({
    required this.state,
    required this.index,
    required this.showLoadMoreError,
    required this.showPageLimit,
    required this.onRetryLoadMore,
    super.key,
  });

  final SearchResultsState state;
  final int index;
  final bool showLoadMoreError;
  final bool showPageLimit;
  final VoidCallback onRetryLoadMore;

  static int count(
    SearchResultsState state, {
    required bool showLoadMoreError,
    required bool showPageLimit,
  }) =>
      (state.isLoadingMore ? 1 : 0) +
      (showLoadMoreError ? 1 : 0) +
      (showPageLimit ? 1 : 0);

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final List<Widget> footers = <Widget>[
      if (state.isLoadingMore)
        Padding(
          padding: EdgeInsets.symmetric(vertical: layout.s4),
          child: const Center(child: FluxerLoadingSpinner()),
        ),
      if (showLoadMoreError)
        Padding(
          padding: EdgeInsets.all(layout.s4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Semantics(
                liveRegion: true,
                child: Text(
                  state.failure?.serverMessage ??
                      l10n.channelSearchLoadMoreFailed,
                  textAlign: TextAlign.center,
                  style: context.textStyles.bodySmall.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
              ),
              SizedBox(height: layout.s2),
              FluxerButton.secondary(
                label: l10n.channelSearchTryAgain,
                size: FluxerButtonSize.compact,
                onPressed: onRetryLoadMore,
              ),
            ],
          ),
        ),
      if (showPageLimit)
        Padding(
          padding: EdgeInsets.fromLTRB(
            layout.s4,
            layout.s3,
            layout.s4,
            layout.s2,
          ),
          child: Text(
            l10n.channelSearchPageLimitNotice(state.totalPages),
            textAlign: TextAlign.center,
            style: context.textStyles.bodyMedium.copyWith(
              color: context.colors.textPrimaryMuted,
            ),
          ),
        ),
    ];
    return footers[index];
  }
}
