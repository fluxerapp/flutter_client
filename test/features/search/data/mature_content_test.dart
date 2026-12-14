import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/search/data/mature_content.dart';
import 'package:fluxer_app/features/search/data/request_builder.dart';
import 'package:fluxer_app/features/search/domain/query.dart';

void main() {
  const Guild ageRestrictedGuild = Guild(
    id: 'guild-1',
    name: 'Guild',
    nsfw: true,
  );
  const Guild safeGuild = Guild(id: 'guild-1', name: 'Guild');

  Channel buildChannel({
    bool nsfw = false,
    bool? nsfwOverride,
    int contentWarningLevel = contentWarningLevelInherit,
  }) {
    return Channel(
      id: 'channel-1',
      guildId: 'guild-1',
      name: 'general',
      nsfw: nsfw,
      nsfwOverride: nsfwOverride,
      contentWarningLevel: contentWarningLevel,
    );
  }

  group('isMatureSearchChannel', () {
    test('uses the server-computed channel nsfw flag', () {
      expect(
        isMatureSearchChannel(
          channel: buildChannel(nsfw: true),
          guild: safeGuild,
        ),
        isTrue,
      );
    });

    test('inherits mature content from an age-restricted guild', () {
      expect(
        isMatureSearchChannel(
          channel: buildChannel(),
          guild: ageRestrictedGuild,
        ),
        isTrue,
      );
    });

    test('is false for a safe channel in a safe guild', () {
      expect(
        isMatureSearchChannel(channel: buildChannel(), guild: safeGuild),
        isFalse,
      );
    });
  });

  group('applyMatureContentToSearchQuery', () {
    MessageSearchQuery query({String rawQuery = 'hello'}) {
      return MessageSearchQuery.build(
        channelId: 'channel-1',
        guildId: 'guild-1',
        rawQuery: rawQuery,
      );
    }

    test('sets includeNsfw when searching consented gated content', () {
      expect(
        applyMatureContentToSearchQuery(
          query(),
          matureAllowed: true,
          includeNsfw: true,
        ).parsed.includeNsfw,
        isTrue,
      );
    });

    test('leaves includeNsfw unset for ungated search', () {
      final MessageSearchQuery original = query();
      final MessageSearchQuery result = applyMatureContentToSearchQuery(
        original,
        matureAllowed: true,
        includeNsfw: false,
      );

      expect(identical(result, original), isTrue);
      expect(result.parsed.includeNsfw, isNull);
    });

    test(
      'overwrites a false nsfw flag when searching consented gated content',
      () {
        final MessageSearchQuery base = query();
        final MessageSearchQuery original = base.copyWith(
          parsed: base.parsed.copyWith(includeNsfw: false),
        );
        expect(original.parsed.includeNsfw, isFalse);
        expect(
          applyMatureContentToSearchQuery(
            original,
            matureAllowed: true,
            includeNsfw: true,
          ).parsed.includeNsfw,
          isTrue,
        );
      },
    );

    test('forces an nsfw flag off when 18+ access is not allowed', () {
      final MessageSearchQuery base = query();
      final MessageSearchQuery prepared = applyMatureContentToSearchQuery(
        base.copyWith(parsed: base.parsed.copyWith(includeNsfw: true)),
        matureAllowed: false,
        includeNsfw: false,
      );

      expect(prepared.parsed.includeNsfw, isFalse);
      expect(buildGlobalSearchMessagesRequest(prepared).includeNsfw, isFalse);
    });

    test('maps included nsfw onto the global search request', () {
      final MessageSearchQuery prepared = applyMatureContentToSearchQuery(
        query(),
        matureAllowed: true,
        includeNsfw: true,
      );

      expect(buildGlobalSearchMessagesRequest(prepared).includeNsfw, isTrue);
    });
  });
}
