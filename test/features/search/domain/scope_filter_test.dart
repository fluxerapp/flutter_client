import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/data/request_builder.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_dart/export.dart';

void main() {
  group('scope resolution', () {
    test('drops an all-communities scope typed in a DM', () {
      final MessageSearchQuery query = MessageSearchQuery.build(
        channelId: 'dm-1',
        rawQuery: 'hello scope:all_guilds',
      );

      expect(query.scope, MessageSearchScopeFilter.current);
      expect(
        buildGlobalSearchMessagesRequest(query).scope,
        MessageSearchScope.current,
      );
    });

    test('keeps the active scope when the typed scope is unavailable', () {
      final MessageSearchQuery query = MessageSearchQuery.build(
        channelId: 'dm-1',
        rawQuery: 'hello scope:all_guilds',
        uiScope: MessageSearchScopeFilter.allDms,
      );

      expect(query.scope, MessageSearchScopeFilter.allDms);
    });

    test('lets a valid typed scope override the active scope', () {
      final MessageSearchQuery query = MessageSearchQuery.build(
        channelId: 'channel-1',
        guildId: 'guild-1',
        rawQuery: 'hello scope:all_guilds',
      );

      expect(query.scope, MessageSearchScopeFilter.allGuilds);
    });

    test('falls back to the current scope for an unavailable active scope', () {
      expect(
        resolveMessageSearchScope(
          parsedScope: null,
          activeScope: MessageSearchScopeFilter.allGuilds,
          isGuildChannel: false,
        ),
        MessageSearchScopeFilter.current,
      );
    });
  });
}
