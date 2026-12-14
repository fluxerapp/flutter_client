import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/domain/header_state.dart';
import 'package:fluxer_app/features/search/providers/header_provider.dart';

void main() {
  test('an active search stays open across channels in the same guild', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    final ChannelHeaderSearch notifier = container.read(
      channelHeaderSearchProvider.notifier,
    );
    ChannelHeaderSearchState state() =>
        container.read(channelHeaderSearchProvider);

    notifier
      ..bindChannel(channelId: 'c1', guildId: 'g1')
      ..updateDisplayText('hello')
      ..activateSearch(channelId: 'c1', guildId: 'g1')
      ..bindChannel(channelId: 'c2', guildId: 'g1');

    expect(state().isActive, isTrue);
    expect(state().displayText, 'hello');
    expect(state().channelId, 'c2');
  });

  test('each guild or DM restores its own active search', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    final ChannelHeaderSearch notifier = container.read(
      channelHeaderSearchProvider.notifier,
    );
    ChannelHeaderSearchState state() =>
        container.read(channelHeaderSearchProvider);

    notifier
      ..bindChannel(channelId: 'c1', guildId: 'g1')
      ..updateDisplayText('hello')
      ..activateSearch(channelId: 'c1', guildId: 'g1')
      ..bindChannel(channelId: 'dm1');
    expect(state().isActive, isFalse);
    expect(state().displayText, isEmpty);

    notifier.bindChannel(channelId: 'c3', guildId: 'g1');
    expect(state().isActive, isTrue);
    expect(state().displayText, 'hello');
  });

  test('closing a search forgets it for that context', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(channelHeaderSearchProvider.notifier)
      ..bindChannel(channelId: 'c1', guildId: 'g1')
      ..updateDisplayText('hello')
      ..activateSearch(channelId: 'c1', guildId: 'g1')
      ..closeSearch()
      ..bindChannel(channelId: 'dm1')
      ..bindChannel(channelId: 'c1', guildId: 'g1');

    expect(container.read(channelHeaderSearchProvider).isActive, isFalse);
  });
}
