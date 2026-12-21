import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/notifications/data/notifications_repository.dart';
import 'package:fluxer_app/features/notifications/domain/account_inbox_activity.dart';
import 'package:fluxer_app/features/notifications/providers/account_inbox_activity_provider.dart';
import 'package:fluxer_app/features/notifications/providers/mention_filters_provider.dart';
import 'package:fluxer_app/features/notifications/providers/notifications_providers.dart';

final Provider<List<AccountEntry>> otherAccountsWithActivityProvider =
    Provider.autoDispose<List<AccountEntry>>((Ref ref) {
      if (!ref.watch(accountTabsEnabledProvider)) {
        return const <AccountEntry>[];
      }
      final List<AccountEntry> active = <AccountEntry>[
        for (final AccountEntry entry in ref.watch(accountEntriesProvider))
          if (!entry.isCurrent &&
              entry.account.isValid &&
              (entry.mentionCount > 0 || entry.hasUnread))
            entry,
      ];
      return <AccountEntry>[
        ...active.where((AccountEntry entry) => entry.mentionCount > 0),
        ...active.where((AccountEntry entry) => entry.mentionCount == 0),
      ];
    });

final NotifierProvider<OtherAccountsInbox, Map<String, AccountInboxActivity>>
otherAccountsInboxProvider =
    NotifierProvider.autoDispose<
      OtherAccountsInbox,
      Map<String, AccountInboxActivity>
    >(OtherAccountsInbox.new);

class OtherAccountsInbox extends Notifier<Map<String, AccountInboxActivity>> {
  final Map<String, AccountInboxActivity> _loaded =
      <String, AccountInboxActivity>{};
  final Map<(String, String), String> _read = <(String, String), String>{};

  @override
  Map<String, AccountInboxActivity> build() {
    final AccountSessionsController? sessions = ref.watch(
      accountSessionsProvider,
    );
    final MentionFilters filters = ref.watch(
      mentionFiltersPreferencesProvider.select(
        (MentionFilters own) => MentionFilters(
          includeEveryone: own.includeEveryone,
          includeRoles: own.includeRoles,
        ),
      ),
    );
    final String ready = ref.watch(
      accountEntriesProvider.select(
        (List<AccountEntry> entries) => <String>[
          for (final AccountEntry entry in entries)
            if (!entry.isCurrent && entry.loadState == AccountLoadState.ready)
              entry.account.userId,
        ].join(' '),
      ),
    );
    _loaded.clear();
    for (final String accountId in ready.split(' ')) {
      final AccountSession? session = sessions?.sessionFor(accountId);
      if (session != null && !session.disposed) {
        _follow(session, filters);
      }
    }
    return _visible();
  }

  void _follow(AccountSession session, MentionFilters filters) {
    final String accountId = session.accountId!;
    final ProviderSubscription<AccountInboxActivity> subscription = session
        .container
        .listen<AccountInboxActivity>(accountInboxActivityProvider(filters), (
          _,
          AccountInboxActivity next,
        ) {
          _loaded[accountId] = next;
          state = _visible();
        });
    ref.onDispose(subscription.close);
    _loaded[accountId] = subscription.read();
    final MentionFeedUiState feed = session.container.read(
      mentionFeedCoordinatorProvider,
    );
    if (!feed.busy && (!feed.fetched || feed.lastError != null)) {
      scheduleMicrotask(() => retryMentions(accountId));
    }
  }

  Map<String, AccountInboxActivity> _visible() =>
      <String, AccountInboxActivity>{
        for (final MapEntry<String, AccountInboxActivity> entry
            in _loaded.entries)
          entry.key: entry.value.withChannels(<AccountInboxChannel>[
            for (final AccountInboxChannel channel in entry.value.channels)
              if (!_isRead(entry.key, channel)) channel,
          ]),
      };

  bool _isRead(String accountId, AccountInboxChannel channel) {
    final String? readUpTo = _read[(accountId, channel.channelId)];
    return readUpTo != null &&
        compareSnowflakeIds(channel.lastMessageId, readUpTo) <= 0;
  }

  AccountSession? _session(String accountId) {
    final AccountSession? session = ref
        .read(accountSessionsProvider)
        ?.sessionFor(accountId);
    return session == null || session.disposed ? null : session;
  }

  void retryMentions(String accountId) {
    if (!ref.mounted) {
      return;
    }
    final AccountSession? session = _session(accountId);
    if (session != null) {
      unawaited(
        session.container
            .read(mentionFeedCoordinatorProvider.notifier)
            .refresh(),
      );
    }
  }

  Future<void> markRead(String accountId, AccountInboxChannel channel) async {
    final AccountSession? session = _session(accountId);
    final String? messageId = channel.lastMessageId;
    if (session == null || messageId == null) {
      return;
    }
    final (String, String) key = (accountId, channel.channelId);
    _read[key] = messageId;
    state = _visible();
    final NotificationsRepository repository = session.container.read(
      notificationsRepositoryProvider,
    );
    try {
      await repository.markChannelRead(
        channelId: channel.channelId,
        messageId: messageId,
      );
    } on Object catch (error) {
      talker.warning('[Inbox] Could not mark a channel as read: $error');
      if (ref.mounted && _read[key] == messageId) {
        _read.remove(key);
        state = _visible();
      }
    }
  }
}
