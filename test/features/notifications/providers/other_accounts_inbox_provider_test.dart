import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart'
    show ChannelType;
import 'package:fluxer_app/features/notifications/data/notifications_repository.dart';
import 'package:fluxer_app/features/notifications/domain/account_inbox_activity.dart';
import 'package:fluxer_app/features/notifications/providers/account_inbox_activity_provider.dart';
import 'package:fluxer_app/features/notifications/providers/mention_filters_provider.dart';
import 'package:fluxer_app/features/notifications/providers/notifications_providers.dart';
import 'package:fluxer_app/features/notifications/providers/other_accounts_inbox_provider.dart';

import '../../../helpers/account_entries_override.dart';
import '../../../helpers/fake_account_sessions.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/open_test_device_database.dart';

const AccountInboxChannel _general = AccountInboxChannel(
  channelId: 'c1',
  type: ChannelType.guildText,
  name: 'general',
  mentionCount: 2,
  lastMessageId: '10',
  guildId: 'g1',
  guildName: 'Book club',
);

class _Repository extends Fake implements NotificationsRepository {
  final List<(String, String)> read = <(String, String)>[];
  int fetches = 0;
  Object? error;

  @override
  Future<void> markChannelRead({
    required String channelId,
    required String messageId,
  }) async {
    if (error case final Object error) {
      throw Exception(error);
    }
    read.add((channelId, messageId));
  }

  @override
  Future<bool> replaceMentionsFromApi({
    required bool includeEveryone,
    required bool includeRoles,
    required bool includeGuilds,
  }) async {
    fetches++;
    if (error case final Object error) {
      throw Exception(error);
    }
    return false;
  }
}

class _Channels extends Notifier<List<AccountInboxChannel>> {
  @override
  List<AccountInboxChannel> build() => const <AccountInboxChannel>[_general];

  List<AccountInboxChannel> get shown => state;

  set shown(List<AccountInboxChannel> channels) => state = channels;
}

final NotifierProvider<_Channels, List<AccountInboxChannel>> _channels =
    NotifierProvider<_Channels, List<AccountInboxChannel>>(_Channels.new);

class _Filters extends MentionFiltersPreferences {
  @override
  MentionFilters build() => const MentionFilters();
}

class _Sessions extends FakeAccountSessions {
  _Sessions(super.device, this.other);

  final AccountSession other;

  @override
  AccountSession? sessionFor(String accountId) =>
      accountId == other.accountId ? other : null;
}

void main() {
  late _Repository repository;
  late ProviderContainer other;
  late ProviderContainer open;

  setUp(() {
    final FluxerDatabase database = openTestDatabase();
    repository = _Repository();
    other = ProviderContainer.test(
      overrides: [
        notificationsRepositoryProvider.overrideWithValue(repository),
        mentionFiltersPreferencesProvider.overrideWith(_Filters.new),
        accountInboxActivityProvider.overrideWith(
          (Ref ref, _) => AccountInboxActivity(channels: ref.watch(_channels)),
        ),
      ],
    );
    open = ProviderContainer.test(
      overrides: [
        ...accountEntriesOverrides(<AccountEntry>[
          testAccountEntry('a', current: true),
          testAccountEntry('quiet'),
          testAccountEntry('unread', unread: true),
          testAccountEntry('b', mentions: 2),
          testAccountEntry('old', mentions: 1, valid: false),
        ]),
        mentionFiltersPreferencesProvider.overrideWith(_Filters.new),
        accountSessionsProvider.overrideWithValue(
          _Sessions(
            openTestDeviceDatabase(),
            AccountSession(
              accountId: 'b',
              container: other,
              database: database,
              navigatorKeys: ShellNavigatorKeys(),
            ),
          ),
        ),
      ],
    );
  });

  List<AccountInboxChannel>? shown() =>
      open.read(otherAccountsInboxProvider)['b']?.channels;

  void watch() => open.listen(otherAccountsInboxProvider, (_, _) {});

  test('lists accounts with news, mentions first', () {
    expect(
      open
          .read(otherAccountsWithActivityProvider)
          .map((AccountEntry entry) => entry.account.userId),
      <String>['b', 'unread'],
    );
  });

  test('follows a loaded account and fetches its mentions once', () async {
    watch();
    expect(shown(), const <AccountInboxChannel>[_general]);

    other.read(_channels.notifier).shown = const <AccountInboxChannel>[];
    await pumpEventQueue();

    expect(shown(), isEmpty);
    expect(repository.fetches, 1);
  });

  test('a channel marked as read leaves until something new arrives', () async {
    watch();
    final Future<void> marking = open
        .read(otherAccountsInboxProvider.notifier)
        .markRead('b', _general);
    expect(shown(), isEmpty);
    await marking;
    expect(repository.read, <(String, String)>[('c1', '10')]);
    expect(shown(), isEmpty);

    other.read(_channels.notifier).shown = const <AccountInboxChannel>[
      AccountInboxChannel(
        channelId: 'c1',
        type: ChannelType.guildText,
        name: 'general',
        mentionCount: 1,
        lastMessageId: '11',
      ),
    ];
    await pumpEventQueue();
    expect(shown(), hasLength(1));
  });

  test('a channel comes back when marking it as read fails', () async {
    watch();
    await pumpEventQueue();
    repository.error = 'offline';
    await open
        .read(otherAccountsInboxProvider.notifier)
        .markRead('b', _general);

    expect(shown(), const <AccountInboxChannel>[_general]);
  });

  test('stops following once the inbox closes', () async {
    final ProviderSubscription<Map<String, AccountInboxActivity>> inbox = open
        .listen(otherAccountsInboxProvider, (_, _) {});
    await pumpEventQueue();
    expect(
      other.read(accountInboxActivityProvider(const MentionFilters()).exists),
      isTrue,
    );

    inbox.close();
    await pumpEventQueue();
    expect(
      other.read(accountInboxActivityProvider(const MentionFilters()).exists),
      isFalse,
    );
  });
}
