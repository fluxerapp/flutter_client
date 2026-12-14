import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/usage_frecency.dart';
import 'package:fluxer_app/features/chat/providers/pickers/emoji_picker_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_usage_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';

import '../../../../helpers/open_test_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await EmojiRegistry.preload();
  });

  group('guildEmojiEntriesForPicker', () {
    const guilds = <Guild>[
      Guild(id: '1', name: 'One'),
      Guild(id: '2', name: 'Two'),
    ];
    final emojis = <GuildEmojiEntry>[
      GuildEmojiEntry(id: 'a', name: 'one', animated: false, guildId: '1'),
      GuildEmojiEntry(id: 'b', name: 'two', animated: false, guildId: '2'),
    ];

    test('limits non-premium picker sections to the active guild', () {
      final result = guildEmojiEntriesForPicker(
        guilds: guilds,
        emojis: emojis,
        activeGuildId: '1',
        isPremium: false,
      );

      expect(result.keys.map((guild) => guild.id), ['1']);
      expect(result[guilds.first]!.map((emoji) => emoji.id), ['a']);
    });

    test('keeps premium picker sections in guild list order', () {
      final result = guildEmojiEntriesForPicker(
        guilds: guilds,
        emojis: emojis.reversed.toList(),
        activeGuildId: '1',
        isPremium: true,
      );

      expect(result.keys.map((guild) => guild.id), ['1', '2']);
      expect(result[guilds.first]!.map((emoji) => emoji.id), ['a']);
      expect(result[guilds.last]!.map((emoji) => emoji.id), ['b']);
    });

    test('preserves reordered guild input for premium picker sections', () {
      const reorderedGuilds = <Guild>[
        Guild(id: '2', name: 'Two'),
        Guild(id: '1', name: 'One'),
      ];
      final result = guildEmojiEntriesForPicker(
        guilds: reorderedGuilds,
        emojis: emojis,
        activeGuildId: '1',
        isPremium: true,
      );

      expect(result.keys.map((guild) => guild.id), ['2', '1']);
    });

    test('offers 18+ community emojis to premium users outside them', () {
      const matureGuilds = <Guild>[
        Guild(id: '1', name: 'One', nsfw: true),
        Guild(id: '2', name: 'Two'),
      ];
      final result = guildEmojiEntriesForPicker(
        guilds: matureGuilds,
        emojis: emojis,
        activeGuildId: null,
        isPremium: true,
      );

      expect(result.keys.map((guild) => guild.id), ['1', '2']);
    });

    test('hides all guild sections in DMs without premium', () {
      final result = guildEmojiEntriesForPicker(
        guilds: guilds,
        emojis: emojis,
        activeGuildId: null,
        isPremium: false,
      );

      expect(result, isEmpty);
    });

    test('shows active guild emojis before guild list is ready', () {
      final result = guildEmojiEntriesForPicker(
        guilds: const <Guild>[],
        emojis: emojis,
        activeGuildId: '1',
        isPremium: false,
      );

      expect(result.keys.map((guild) => guild.id), ['1']);
      expect(result.values.single.map((emoji) => emoji.id), ['a']);
    });
  });

  test('lockedGuildEmojiEntriesForUpsell returns non-active guild emojis', () {
    const guilds = <Guild>[
      Guild(id: '1', name: 'One'),
      Guild(id: '2', name: 'Two'),
    ];
    final emojis = <GuildEmojiEntry>[
      GuildEmojiEntry(id: 'a', name: 'one', animated: false, guildId: '1'),
      GuildEmojiEntry(id: 'b', name: 'two', animated: false, guildId: '2'),
    ];

    final result = lockedGuildEmojiEntriesForUpsell(
      guilds: guilds,
      emojis: emojis,
      activeGuildId: '1',
      isPremium: false,
    );

    expect(result.map((emoji) => emoji.id), ['b']);
  });

  test('lockedGuildEmojiEntriesForUpsell includes every guild in DMs', () {
    const guilds = <Guild>[
      Guild(id: '1', name: 'One'),
      Guild(id: '2', name: 'Two'),
    ];
    final emojis = <GuildEmojiEntry>[
      GuildEmojiEntry(id: 'a', name: 'one', animated: false, guildId: '1'),
      GuildEmojiEntry(id: 'b', name: 'two', animated: false, guildId: '2'),
    ];

    final result = lockedGuildEmojiEntriesForUpsell(
      guilds: guilds,
      emojis: emojis,
      activeGuildId: null,
      isPremium: false,
    );

    expect(result.map((emoji) => emoji.id), ['a', 'b']);
  });

  group('composerCanUseGuildEmoji', () {
    final emoji = GuildEmojiEntry(
      id: 'a',
      name: 'one',
      animated: false,
      guildId: '1',
    );

    test('allows source-guild emoji without premium', () {
      expect(
        composerCanUseGuildEmoji(
          emoji: emoji,
          hasGlobalEmojiAccess: false,
          isDirectChat: false,
          activeGuildId: '1',
        ),
        isTrue,
      );
    });

    test('blocks cross-guild emoji without premium', () {
      expect(
        composerCanUseGuildEmoji(
          emoji: emoji,
          hasGlobalEmojiAccess: false,
          isDirectChat: false,
          activeGuildId: '2',
        ),
        isFalse,
      );
    });

    test('blocks custom emoji in DMs without premium', () {
      expect(
        composerCanUseGuildEmoji(
          emoji: emoji,
          hasGlobalEmojiAccess: false,
          isDirectChat: true,
          activeGuildId: '1',
        ),
        isFalse,
      );
    });

    test('allows custom emoji in DMs with global expressions', () {
      expect(
        composerCanUseGuildEmoji(
          emoji: emoji,
          hasGlobalEmojiAccess: true,
          isDirectChat: true,
          activeGuildId: null,
        ),
        isTrue,
      );
    });
  });

  group('buildPickerFrecentEmojis', () {
    test('returns unicode emojis for unicode usage keys', () {
      final result = buildPickerFrecentEmojis(
        rankedUsageKeys: const ['unicode:thumbsup', 'unicode:heart'],
        availableCustomEmojisById: const {},
      );

      expect(result, hasLength(2));
      expect(result.every((item) => item is FrecentUnicodeEmoji), isTrue);
      expect(
        result.cast<FrecentUnicodeEmoji>().map(
          (item) => item.emoji.primaryName,
        ),
        ['thumbsup', 'heart'],
      );
    });

    test('returns mixed unicode and custom emojis', () {
      final custom = GuildEmojiEntry(
        id: '111',
        name: 'party',
        animated: false,
        guildId: 'g1',
      );
      final result = buildPickerFrecentEmojis(
        rankedUsageKeys: const ['unicode:thumbsup', 'custom:g1:111'],
        availableCustomEmojisById: {'111': custom},
      );

      expect(result, hasLength(2));
      expect(result.first, isA<FrecentUnicodeEmoji>());
      expect(result.last, isA<FrecentCustomEmoji>());
      expect((result.last as FrecentCustomEmoji).emoji.id, '111');
    });

    test('excludes custom emojis that are not available', () {
      final custom = GuildEmojiEntry(
        id: '111',
        name: 'party',
        animated: false,
        guildId: 'g1',
      );
      final result = buildPickerFrecentEmojis(
        rankedUsageKeys: const [
          'unicode:thumbsup',
          'custom:g1:999',
          'custom:g1:111',
        ],
        availableCustomEmojisById: {'111': custom},
      );

      expect(result, hasLength(2));
      expect(
        result.whereType<FrecentCustomEmoji>().map((item) => item.emoji.id),
        ['111'],
      );
    });

    test('respects the 42 item limit', () {
      final usageKeys = EmojiRegistry.allEmojis
          .take(50)
          .map((emoji) => 'unicode:${emoji.primaryName}')
          .toList();
      final result = buildPickerFrecentEmojis(
        rankedUsageKeys: usageKeys,
        availableCustomEmojisById: const {},
      );

      expect(result.length, kMaxFrecentEmojis);
    });

    test('skips malformed custom usage keys', () {
      final result = buildPickerFrecentEmojis(
        rankedUsageKeys: const ['custom:', 'unicode:thumbsup'],
        availableCustomEmojisById: const {},
      );

      expect(result, hasLength(1));
      expect(result.first, isA<FrecentUnicodeEmoji>());
    });
    test('resolves unicode usage keys stored as surrogates', () {
      final thumbsup = EmojiRegistry.entryByName('thumbsup')!;
      final result = buildPickerFrecentEmojis(
        rankedUsageKeys: ['unicode:${thumbsup.surrogates}'],
        availableCustomEmojisById: const {},
      );

      expect(result, hasLength(1));
      expect(
        (result.first as FrecentUnicodeEmoji).emoji.primaryName,
        'thumbsup',
      );
    });
  });

  group('rankedEmojiUsageKeysProvider', () {
    test('returns synced usage keys ordered by frecency', () async {
      final db = openTestDatabase();
      final now = DateTime.now().millisecondsSinceEpoch;
      await db.userPreferencesDao.setEmojiUsage('user-1', {
        'unicode:thumbsup': UsageEntry(count: 1, recentUsesMs: [now]),
        'custom:g1:111': UsageEntry(count: 3, recentUsesMs: [now, now, now]),
      });

      final container = ProviderContainer(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(db),
          currentUserIdProvider.overrideWithValue('user-1'),
        ],
      );
      addTearDown(container.dispose);

      final result = await container.read(
        rankedEmojiUsageKeysProvider(EmojiUsageHistory.general).future,
      );

      expect(result, ['custom:g1:111', 'unicode:thumbsup']);
    });
  });

  group('picker frecent integration', () {
    test('builds mixed unicode and custom emojis from ranked keys', () async {
      final db = openTestDatabase();
      final now = DateTime.now().millisecondsSinceEpoch;
      await db.userPreferencesDao.setEmojiUsage('user-1', {
        'unicode:thumbsup': UsageEntry(count: 2, recentUsesMs: [now, now]),
        'custom:g1:111': UsageEntry(count: 1, recentUsesMs: [now]),
      });
      await db
          .into(db.guildEmojis)
          .insert(
            GuildEmojisCompanion.insert(
              id: '111',
              guildId: 'g1',
              name: 'party',
            ),
          );

      final container = ProviderContainer(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(db),
          currentUserIdProvider.overrideWithValue('user-1'),
        ],
      );
      addTearDown(container.dispose);

      final keys = await container.read(
        rankedEmojiUsageKeysProvider(EmojiUsageHistory.general).future,
      );
      final custom = GuildEmojiEntry(
        id: '111',
        name: 'party',
        animated: false,
        guildId: 'g1',
      );
      final result = buildPickerFrecentEmojis(
        rankedUsageKeys: keys,
        availableCustomEmojisById: {custom.id: custom},
      );

      expect(result, hasLength(2));
      expect(result.first, isA<FrecentUnicodeEmoji>());
      expect(result.last, isA<FrecentCustomEmoji>());
    });
  });

  group('buildCustomEmojiDisplayNames', () {
    GuildEmojiEntry emoji(String id, String name, String guildId) =>
        GuildEmojiEntry(id: id, name: name, animated: false, guildId: guildId);

    test('suffixes names that clash with unicode or earlier custom emoji', () {
      final List<GuildEmojiEntry> emojis = [
        emoji('1', 'smile', 'g1'),
        emoji('20', 'blob', 'g1'),
        emoji('3', 'Blob', 'g1'),
        emoji('4', 'blob~1', 'g2'),
        emoji('5', 'blob', 'g2'),
        emoji('6', 'party', 'g2'),
      ];
      expect(
        buildCustomEmojiDisplayNames(
          emojis: emojis,
          guildIds: const ['g1', 'g2'],
          activeGuildId: null,
          reservedNamesLower: const {'smile'},
        ),
        {
          '1': 'smile~1',
          '3': 'Blob',
          '20': 'blob~1',
          '4': 'blob~1~1',
          '5': 'blob~2',
          '6': 'party',
        },
      );
    });

    test('gives the active guild first pick of plain names', () {
      final List<GuildEmojiEntry> emojis = [
        emoji('1', 'blob', 'g1'),
        emoji('2', 'blob', 'g2'),
      ];
      final Map<String, String> names = buildCustomEmojiDisplayNames(
        emojis: emojis,
        guildIds: const ['g1', 'g2'],
        activeGuildId: 'g2',
        reservedNamesLower: const {},
      );
      expect(names, {'2': 'blob', '1': 'blob~1'});
      expect(customEmojiDisplayName(emojis.first, names), 'blob~1');
      expect(customEmojiDisplayName(emoji('9', 'other', 'g9'), names), 'other');
    });
  });
}
