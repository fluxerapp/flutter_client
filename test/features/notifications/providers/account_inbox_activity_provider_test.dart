import 'dart:async';

import 'package:drift/drift.dart' hide isNull;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/notifications/data/notifications_repository.dart';
import 'package:fluxer_app/features/notifications/domain/account_inbox_activity.dart';
import 'package:fluxer_app/features/notifications/providers/account_inbox_activity_provider.dart';
import 'package:fluxer_app/features/notifications/providers/mention_filters_provider.dart';
import 'package:fluxer_app/features/notifications/providers/notifications_providers.dart';

import '../../../helpers/open_test_database.dart';

class _Repository extends Fake implements NotificationsRepository {
  Completer<bool> answer = Completer<bool>();

  @override
  Future<bool> replaceMentionsFromApi({
    required bool includeEveryone,
    required bool includeRoles,
    required bool includeGuilds,
  }) => answer.future;
}

class _Filters extends MentionFiltersPreferences {
  @override
  MentionFilters build() => const MentionFilters(includeRoles: false);
}

void main() {
  const MentionFilters filters = MentionFilters();
  late FluxerDatabase db;
  late _Repository repository;
  late ProviderContainer account;

  setUp(() async {
    db = openTestDatabase();
    repository = _Repository();
    await db.dmChannelDao.upsertDmChannels(<DmChannelsCompanion>[
      DmChannelsCompanion.insert(
        id: '100',
        recipientId: 'u1',
        name: const Value<String?>('Mia'),
        lastMessageId: const Value<String?>('200'),
      ),
    ]);
    await db.readStateDao.upsertReadState(
      ReadStatesCompanion.insert(
        channelId: '100',
        mentionCount: const Value<int>(1),
      ),
    );
    account = ProviderContainer.test(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(db),
        currentUserIdProvider.overrideWithValue('me'),
        notificationsRepositoryProvider.overrideWithValue(repository),
        mentionFiltersPreferencesProvider.overrideWith(_Filters.new),
        blockedUserIdsProvider.overrideWithValue(const <String>{}),
        matureChannelLockedProvider.overrideWith((Ref ref, _) => false),
      ],
    )..listen(accountInboxActivityProvider(filters), (_, _) {});
  });

  AccountInboxActivity activity() =>
      account.read(accountInboxActivityProvider(filters));

  Future<void> settle(bool Function() done) async {
    for (int i = 0; i < 100 && !done(); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
  }

  Future<void> refresh() =>
      account.read(mentionFeedCoordinatorProvider.notifier).refresh();

  test('follows unread channels and new mentions as they arrive', () async {
    await settle(() => activity().channels.isNotEmpty);
    expect(activity().channels.single.name, 'Mia');
    expect(activity().mentionsState, AccountMentionsState.loading);
    expect(activity().hidesMentions, isTrue);

    await db.messageDao.upsertMessages(<MessagesCompanion>[
      MessagesCompanion.insert(
        id: '200',
        channelId: '100',
        authorId: 'u1',
        content: 'hello',
        timestamp: DateTime.utc(2026),
      ),
    ]);
    await db.notificationDao.prependMentionRow(
      messageId: '200',
      channelId: '100',
    );
    await settle(() => activity().mentions.isNotEmpty);

    expect(activity().mentions.single.preview, 'hello');
    expect(activity().mentionsState, AccountMentionsState.ready);
  });

  test('reports a failed fetch and recovers on another try', () async {
    final Future<void> first = refresh();
    repository.answer.completeError(Exception('offline'));
    await first;
    await settle(() => activity().mentionsState == AccountMentionsState.failed);
    expect(activity().mentionsState, AccountMentionsState.failed);

    repository.answer = Completer<bool>();
    final Future<void> second = refresh();
    expect(activity().mentionsState, AccountMentionsState.loading);
    repository.answer.complete(false);
    await second;
    expect(activity().mentionsState, AccountMentionsState.ready);
  });
}
