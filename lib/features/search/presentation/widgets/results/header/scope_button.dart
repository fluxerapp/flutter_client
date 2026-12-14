import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/header/filter_button.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/header/filter_menu.dart';
import 'package:fluxer_app/features/search/providers/header_provider.dart';
import 'package:fluxer_app/features/search/providers/results_provider.dart';
import 'package:fluxer_app/features/search/utils/icons.dart';
import 'package:fluxer_app/features/search/utils/labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchScopeButton extends ConsumerWidget {
  const ChannelSearchScopeButton({
    required this.channelId,
    required this.guildId,
    super.key,
  });

  final String channelId;
  final String? guildId;

  bool get _isGuildChannel => guildId != null;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final MessageSearchScopeFilter scope = ref.watch(
      channelHeaderSearchProvider.select((state) => state.scope),
    );
    return ChannelSearchFilterButton(
      icon: searchScopeIcon(scope),
      semanticLabel: l10n.channelSearchScopeStatus(
        searchScopeLabel(l10n, scope, isGuildChannel: _isGuildChannel),
      ),
      onPressed: (Offset anchor) =>
          unawaited(_select(context, ref, anchor, scope)),
    );
  }

  Future<void> _select(
    BuildContext context,
    WidgetRef ref,
    Offset anchor,
    MessageSearchScopeFilter current,
  ) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final ProviderContainer container = ref.container;
    final MessageSearchScopeFilter? selected =
        await showChannelSearchFilterMenu<MessageSearchScopeFilter>(
          context: context,
          anchorPosition: anchor,
          title: l10n.channelDetailsSearchIn,
          options: searchScopeOptions(isGuildChannel: _isGuildChannel),
          current: current,
          icon: searchScopeIcon,
          label: (MessageSearchScopeFilter value) =>
              searchScopeLabel(l10n, value, isGuildChannel: _isGuildChannel),
          description: (MessageSearchScopeFilter value) =>
              searchScopeDescription(
                l10n,
                value,
                isGuildChannel: _isGuildChannel,
              ),
        );
    if (selected == null || selected == current) {
      return;
    }
    container.read(channelHeaderSearchProvider.notifier).setScope(selected);
    final SearchResultsState state = container.read(
      searchResultsProvider(channelId, guildId),
    );
    await container
        .read(searchResultsProvider(channelId, guildId).notifier)
        .search(query: state.query.copyWith(uiScope: selected, page: 1));
  }
}
