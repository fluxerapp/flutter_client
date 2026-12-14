import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/usage_frecency.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_usage_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/sent_expression_usage_provider.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';

import '../../../../helpers/open_test_database.dart';

String _surrogates(String name) => EmojiRegistry.entryByName(name)!.surrogates;

Future<ProviderContainer> _container() async {
  final FluxerDatabase db = openTestDatabase();
  await db
      .into(db.guildEmojis)
      .insert(
        GuildEmojisCompanion.insert(id: '111', guildId: 'g1', name: 'blob'),
      );
  await db
      .into(db.guildStickers)
      .insert(
        GuildStickersCompanion.insert(id: '222', guildId: 'g2', name: 'wave'),
      );
  final container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(db),
      currentUserIdProvider.overrideWithValue('user-1'),
    ],
  );
  addTearDown(container.dispose);
  addTearDown(db.close);
  return container;
}

Future<Map<String, int>> _counts(
  ProviderContainer container,
  ExpressionUsageKind kind,
) async => {
  for (final MapEntry(:key, :value) in (await container.read(
    expressionUsageProvider(kind).future,
  )).entries)
    key: value.count,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(EmojiRegistry.preload);

  group('sentMessageEmojis', () {
    test('collects every shortcode, surrogate and custom emoji use', () {
      final SentMessageEmojis emojis = sentMessageEmojis(
        'hi :heart: ${_surrogates('fire')} <:blob:111> <a:dance:222> '
        ':heart: ${_surrogates('fire')} <:blob:111>',
      );
      expect(emojis.unicodeUsageKeys, [
        'unicode:heart',
        'unicode:heart',
        'unicode:fire',
        'unicode:fire',
      ]);
      expect(emojis.customEmojiIds, ['111', '222', '111']);
    });

    test('maps skin toned emoji to the base emoji', () {
      final EmojiEntry wave = EmojiRegistry.entryByName('wave')!;
      expect(
        sentMessageEmojis(
          ':wave::skin-tone-2: ${wave.skinSurrogates[3]}',
        ).unicodeUsageKeys,
        ['unicode:wave', 'unicode:wave'],
      );
    });

    test('ignores emoji inside code and unknown shortcodes', () {
      final SentMessageEmojis emojis = sentMessageEmojis(
        '`:heart:` ```\n${_surrogates('fire')} <:blob:111>\n``` :not_an_emoji:',
      );
      expect(emojis.unicodeUsageKeys, isEmpty);
      expect(emojis.customEmojiIds, isEmpty);
    });

    test('skips an unknown shortcode without swallowing the next one', () {
      expect(sentMessageEmojis(':nope:heart:').unicodeUsageKeys, [
        'unicode:heart',
      ]);
    });

    test('does not read a custom emoji name as a shortcode', () {
      final SentMessageEmojis emojis = sentMessageEmojis('<:heart:333>');
      expect(emojis.unicodeUsageKeys, isEmpty);
      expect(emojis.customEmojiIds, ['333']);
    });
  });

  group('unicodeEmojiUsageKeyForSurrogates', () {
    test(
      'resolves reaction surrogates with or without the variation selector',
      () {
        final String heart = _surrogates('heart');
        expect(unicodeEmojiUsageKeyForSurrogates(heart), 'unicode:heart');
        expect(
          unicodeEmojiUsageKeyForSurrogates(heart.replaceAll('\uFE0F', '')),
          'unicode:heart',
        );
        expect(unicodeEmojiUsageKeyForSurrogates('x'), isNull);
      },
    );
  });

  group('SentExpressionUsage', () {
    test('records every emoji, sticker and meme in a sent message', () async {
      final ProviderContainer container = await _container();
      await container
          .read(sentExpressionUsageProvider)
          .recordMessage(
            content: ':heart: :heart: <:blob:111> <:gone:999>',
            stickerIds: ['222', '333'],
            favoriteMemeId: 'm1',
          );

      expect(await _counts(container, ExpressionUsageKind.emoji), {
        'custom:g1:111': 1,
        'unicode:heart': 2,
      });
      expect(await _counts(container, ExpressionUsageKind.sticker), {
        'g2:222': 1,
      });
      expect(await _counts(container, ExpressionUsageKind.meme), {'m1': 1});
      expect(
        await ExpressionUsageKind.emoji.readPending(
          container.read(fluxerDatabaseProvider).userPreferencesDao,
          'user-1',
        ),
        hasLength(3),
      );
    });

    test('records a reaction in both general and reaction history', () async {
      final ProviderContainer container = await _container();
      await container
          .read(expressionUsageProvider(ExpressionUsageKind.emoji).notifier)
          .record(['unicode:fire']);
      await container
          .read(sentExpressionUsageProvider)
          .recordReaction(name: _surrogates('heart'));

      expect(await _counts(container, ExpressionUsageKind.emoji), {
        'unicode:fire': 1,
        'unicode:heart': 1,
      });
      expect(await _counts(container, ExpressionUsageKind.emojiReaction), {
        'unicode:fire': 1,
        'unicode:heart': 1,
      });
      final Map<String, UsageEntry> reaction = await container.read(
        expressionUsageProvider(ExpressionUsageKind.emojiReaction).future,
      );
      expect(reaction['unicode:heart']?.recentUsesMs, hasLength(1));
    });
  });
}
