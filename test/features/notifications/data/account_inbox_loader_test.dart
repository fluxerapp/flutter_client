import 'package:drift/drift.dart' hide isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart'
    show ChannelType;
import 'package:fluxer_app/features/notifications/data/account_inbox_loader.dart';
import 'package:fluxer_app/features/notifications/domain/account_inbox_activity.dart';
import 'package:fluxer_app/features/notifications/domain/unread_inbox_entry.dart';
import 'package:fluxer_app/features/notifications/providers/mention_filters_provider.dart';

import '../../../helpers/open_test_database.dart';

UnreadInboxEntry _entry(
  String channelId, {
  int mentions = 0,
  String lastMessageId = '1',
  String? guildId = 'g1',
  bool threadOnly = false,
}) => UnreadInboxEntry(
  channelId: channelId,
  guildId: guildId,
  isDm: guildId == null,
  mentionCount: mentions,
  isCollapsed: false,
  recencyComparator: 0,
  ackMessageId: null,
  lastMessageId: lastMessageId,
  isThreadOnly: threadOnly,
);

void main() {
  late FluxerDatabase db;

  setUp(() async {
    db = openTestDatabase();
    await db.guildDao.upsertServer(
      ServersCompanion.insert(id: 'g1', name: 'Book club'),
    );
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(id: 'c1', guildId: 'g1', name: 'general'),
    );
    await db.dmChannelDao.upsertDmChannels(<DmChannelsCompanion>[
      DmChannelsCompanion.insert(id: 'd1', recipientId: 'u1'),
    ]);
    await db.userDao.upsertUser(
      UsersCompanion.insert(
        id: 'u1',
        username: 'mia',
        globalName: const Value('Mia'),
      ),
    );
  });

  Future<void> mention(
    String id,
    String content, {
    String channelId = 'c1',
    String authorId = 'u1',
    int ordinal = 0,
  }) async {
    await db.messageDao.upsertMessages(<MessagesCompanion>[
      MessagesCompanion.insert(
        id: id,
        channelId: channelId,
        authorId: authorId,
        authorName: const Value<String>('Mia'),
        content: content,
        timestamp: DateTime.utc(2026),
      ),
    ]);
    await db.notificationDao
        .appendMentionRows(<NotificationMentionFeedCompanion>[
          NotificationMentionFeedCompanion.insert(
            messageId: id,
            channelId: channelId,
            ordinal: ordinal,
          ),
        ]);
  }

  Future<List<AccountInboxMention>> load({
    MentionFilters filters = const MentionFilters(),
    Set<String> blocked = const <String>{},
    bool hidden = false,
  }) async => await loadAccountInboxMentions(
    db,
    await db.notificationDao.getMentionFeedOrdered(),
    filters: filters,
    blockedUserIds: blocked,
    mediaBaseUrl: 'https://media.example.org',
    isHidden: (_) async => hidden,
  );

  test('puts mentions first, then the newest channels, up to eight', () {
    final List<UnreadInboxEntry> shown =
        newestAccountInboxEntries(<UnreadInboxEntry>[
          _entry('posts', lastMessageId: '99', threadOnly: true),
          for (int i = 1; i <= 9; i++) _entry('c$i', lastMessageId: '$i'),
          _entry('mentioned', mentions: 2, lastMessageId: '0'),
        ]);

    expect(shown.map((UnreadInboxEntry entry) => entry.channelId), <String>[
      'mentioned',
      for (int i = 9; i >= 3; i--) 'c$i',
    ]);
  });

  test('names channels, communities and conversations', () async {
    final List<AccountInboxChannel> channels =
        await loadAccountInboxChannels(db, <UnreadInboxEntry>[
          _entry('c1', mentions: 3, lastMessageId: '5'),
          _entry('d1', mentions: 1, lastMessageId: '4', guildId: null),
        ]);

    expect(
      channels.map((AccountInboxChannel c) => (c.name, c.guildName, c.type)),
      <(String, String?, ChannelType)>[
        ('general', 'Book club', ChannelType.guildText),
        ('Mia', null, ChannelType.dm),
      ],
    );
    expect(channels.map((AccountInboxChannel c) => c.path), <String>[
      '/channels/g1/c1',
      '/channels/@me/d1',
    ]);
  });

  test('previews the newest mentions without giving away spoilers', () async {
    await mention('1', 'hi <@u1> in <#c1>, ||secret|| <:wave:12>');
    for (int i = 2; i <= 4; i++) {
      await mention('$i', 'number $i', ordinal: i);
    }
    final List<AccountInboxMention> mentions = await load();

    expect(mentions, hasLength(3));
    final AccountInboxMention first = mentions.first;
    expect(first.authorName, 'Mia');
    expect(first.channelName, 'general');
    expect(first.guildName, 'Book club');
    expect(first.preview, isNot(contains('secret')));
    expect(first.preview, contains(':wave:'));
    expect(first.path, '/channels/g1/c1/1');
  });

  test('a direct message mention has no channel name', () async {
    await mention('1', 'hello', channelId: 'd1');
    final AccountInboxMention only = (await load()).single;

    expect(only.channelName, isNull);
    expect(only.guildName, isNull);
    expect(only.path, '/channels/@me/d1/1');
  });

  test(
    'skips blocked authors, unreachable channels and filtered kinds',
    () async {
      await mention('1', 'blocked', authorId: 'bad');
      await mention('2', 'gone', channelId: 'left', ordinal: 1);
      await mention('3', 'hey @everyone', ordinal: 2);
      await mention('4', 'hey <@&77>', ordinal: 3);
      await mention('5', 'hey you', ordinal: 4);

      expect(
        (await load(
          blocked: <String>{'bad'},
          filters: const MentionFilters(
            includeEveryone: false,
            includeRoles: false,
          ),
        )).map((AccountInboxMention m) => m.messageId),
        <String>['5'],
      );
    },
  );

  test('an 18+ channel hides what was written', () async {
    await mention('1', 'not for everyone');
    final AccountInboxMention only = (await load(hidden: true)).single;

    expect(only.isHidden, isTrue);
    expect(only.preview, isEmpty);
  });
}
