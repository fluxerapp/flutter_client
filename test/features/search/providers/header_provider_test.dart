import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/domain/header_state.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/providers/header_provider.dart';

void main() {
  test('keeps scope and sort per guild and per DM', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    final ChannelHeaderSearch notifier = container.read(
      channelHeaderSearchProvider.notifier,
    );
    ChannelHeaderSearchState state() =>
        container.read(channelHeaderSearchProvider);

    notifier
      ..bindChannel(channelId: 'c1', guildId: 'g1')
      ..setScope(MessageSearchScopeFilter.allGuilds)
      ..setSort(MessageSearchSortFilter.oldest)
      ..bindChannel(channelId: 'c2', guildId: 'g1');
    expect(state().scope, MessageSearchScopeFilter.allGuilds);
    expect(state().sort, MessageSearchSortFilter.oldest);

    notifier.bindChannel(channelId: 'dm1');
    expect(state().scope, MessageSearchScopeFilter.current);
    expect(state().sort, MessageSearchSortFilter.newest);
    notifier
      ..setScope(MessageSearchScopeFilter.allDms)
      ..bindChannel(channelId: 'c1', guildId: 'g1');
    expect(state().scope, MessageSearchScopeFilter.allGuilds);

    notifier.bindChannel(channelId: 'dm1');
    expect(state().scope, MessageSearchScopeFilter.allDms);
  });

  test('closing the search keeps the scope and resets the sort', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(channelHeaderSearchProvider.notifier)
      ..bindChannel(channelId: 'c1', guildId: 'g1')
      ..setScope(MessageSearchScopeFilter.all)
      ..setSort(MessageSearchSortFilter.relevance)
      ..activateSearch(channelId: 'c1', guildId: 'g1')
      ..closeSearch();

    final ChannelHeaderSearchState state = container.read(
      channelHeaderSearchProvider,
    );
    expect(state.isActive, isFalse);
    expect(state.scope, MessageSearchScopeFilter.all);
    expect(state.sort, MessageSearchSortFilter.newest);
  });

  test('open requests bind the channel and bump the counter', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    container
        .read(channelHeaderSearchProvider.notifier)
        .requestOpen(channelId: 'c1', guildId: 'g1');
    final ChannelHeaderSearchState state = container.read(
      channelHeaderSearchProvider,
    );
    expect(state.channelId, 'c1');
    expect(state.openRequest, 1);
    expect(state.isActive, isFalse);
  });
}
