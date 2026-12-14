import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/header/filter_button.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/header/filter_menu.dart';
import 'package:fluxer_app/features/search/providers/header_provider.dart';
import 'package:fluxer_app/features/search/providers/results_provider.dart';
import 'package:fluxer_app/features/search/utils/icons.dart';
import 'package:fluxer_app/features/search/utils/labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchSortButton extends ConsumerWidget {
  const ChannelSearchSortButton({
    required this.channelId,
    required this.guildId,
    super.key,
  });

  final String channelId;
  final String? guildId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final MessageSearchSortFilter sort = ref.watch(
      channelHeaderSearchProvider.select((state) => state.sort),
    );
    return ChannelSearchFilterButton(
      icon: searchSortIcon(sort),
      semanticLabel: l10n.channelSearchSortStatus(searchSortLabel(l10n, sort)),
      onPressed: (Offset anchor) =>
          unawaited(_select(context, ref, anchor, sort)),
    );
  }

  Future<void> _select(
    BuildContext context,
    WidgetRef ref,
    Offset anchor,
    MessageSearchSortFilter current,
  ) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final ProviderContainer container = ref.container;
    final MessageSearchSortFilter? selected =
        await showChannelSearchFilterMenu<MessageSearchSortFilter>(
          context: context,
          anchorPosition: anchor,
          title: l10n.channelDetailsSearchSortBy,
          options: MessageSearchSortFilter.values,
          current: current,
          icon: searchSortIcon,
          label: (MessageSearchSortFilter value) =>
              searchSortLabel(l10n, value),
          description: (MessageSearchSortFilter value) =>
              searchSortDescription(l10n, value),
        );
    if (selected == null || selected == current) {
      return;
    }
    container.read(channelHeaderSearchProvider.notifier).setSort(selected);
    final SearchResultsState state = container.read(
      searchResultsProvider(channelId, guildId),
    );
    await container
        .read(searchResultsProvider(channelId, guildId).notifier)
        .search(query: state.query.copyWith(uiSort: selected, page: 1));
  }
}
