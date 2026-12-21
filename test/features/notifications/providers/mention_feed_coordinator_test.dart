import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/notifications/data/notifications_repository.dart';
import 'package:fluxer_app/features/notifications/providers/mention_filters_provider.dart';
import 'package:fluxer_app/features/notifications/providers/notifications_providers.dart';

class _RecordingRepository extends Fake implements NotificationsRepository {
  final List<MentionFilters> fetches = <MentionFilters>[];
  Completer<bool>? hold;

  @override
  Future<bool> loadMoreMentions({
    required bool includeEveryone,
    required bool includeRoles,
    required bool includeGuilds,
    required String beforeMessageId,
  }) => hold!.future;

  @override
  Future<bool> replaceMentionsFromApi({
    required bool includeEveryone,
    required bool includeRoles,
    required bool includeGuilds,
  }) async {
    fetches.add(
      MentionFilters(
        includeEveryone: includeEveryone,
        includeRoles: includeRoles,
        includeGuilds: includeGuilds,
      ),
    );
    return await hold?.future ?? false;
  }
}

class _LocalMentionFilters extends MentionFiltersPreferences {
  @override
  MentionFilters build() => const MentionFilters();
}

void main() {
  test('synced filter change refetches a fetched feed with it', () async {
    final _RecordingRepository repository = _RecordingRepository();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        notificationsRepositoryProvider.overrideWithValue(repository),
        mentionFiltersPreferencesProvider.overrideWith(
          _LocalMentionFilters.new,
        ),
      ],
    );
    addTearDown(container.dispose);
    final ProviderSubscription<MentionFeedUiState> sub = container.listen(
      mentionFeedCoordinatorProvider,
      (_, _) {},
    );
    addTearDown(sub.close);

    await container
        .read(mentionFiltersPreferencesProvider.notifier)
        .applySynced(const MentionFilters(includeEveryone: false));
    await Future<void>.delayed(Duration.zero);
    expect(repository.fetches, isEmpty);

    await container.read(mentionFeedCoordinatorProvider.notifier).refresh();
    await container
        .read(mentionFiltersPreferencesProvider.notifier)
        .applySynced(const MentionFilters(includeRoles: false));
    await Future<void>.delayed(Duration.zero);

    expect(repository.fetches, const <MentionFilters>[
      MentionFilters(includeEveryone: false),
      MentionFilters(includeRoles: false),
    ]);
  });

  for (final bool fails in <bool>[false, true]) {
    test(
      'closing the account mid-request is harmless, fails: $fails',
      () async {
        final _RecordingRepository repository = _RecordingRepository();
        final ProviderContainer container = ProviderContainer(
          overrides: [
            notificationsRepositoryProvider.overrideWithValue(repository),
            mentionFiltersPreferencesProvider.overrideWith(
              _LocalMentionFilters.new,
            ),
          ],
        );
        final MentionFeedCoordinator feed = container.read(
          mentionFeedCoordinatorProvider.notifier,
        );
        repository.hold = Completer<bool>()..complete(true);
        await feed.refresh();
        repository.hold = Completer<bool>();
        final Future<void> paging = feed.loadMorePage(beforeMessageId: '1');
        final Future<void> refreshing = feed.refresh();

        container.dispose();
        if (fails) {
          repository.hold!.completeError(Exception('offline'));
        } else {
          repository.hold!.complete(false);
        }

        await expectLater(
          Future.wait(<Future<void>>[paging, refreshing]),
          completes,
        );
      },
    );
  }
}
