import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/data/request_builder.dart';
import 'package:fluxer_app/features/search/domain/content_filter.dart';
import 'package:fluxer_app/features/search/domain/parse_context.dart';
import 'package:fluxer_app/features/search/domain/parse_hints.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/result_page.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_dart/export.dart';

void main() {
  group('buildGlobalSearchMessagesRequest', () {
    test('maps default current-channel search request', () {
      final request = buildGlobalSearchMessagesRequest(
        MessageSearchQuery.build(
          channelId: 'channel-1',
          guildId: 'guild-1',
          rawQuery: '  hello  ',
        ),
      );

      expect(request.hitsPerPage, kMessageSearchPageSize);
      expect(request.page, 1);
      expect(request.content, 'hello');
      expect(request.scope, MessageSearchScope.current);
      expect(request.contextChannelId, 'channel-1');
      expect(request.contextGuildId, 'guild-1');
      expect(request.sortBy, MessageSortField.timestamp);
      expect(request.sortOrder, MessageSortOrder.desc);
      expect(request.authorId, isNull);
      expect(request.has, isNull);
      expect(request.includeNsfw, isFalse);
    });

    test('maps an included nsfw flag onto includeNsfw', () {
      final MessageSearchQuery query = MessageSearchQuery.build(
        channelId: 'channel-1',
        guildId: 'guild-1',
        rawQuery: 'hello',
      );
      final request = buildGlobalSearchMessagesRequest(
        query.copyWith(parsed: query.parsed.copyWith(includeNsfw: true)),
      );

      expect(request.includeNsfw, isTrue);
    });

    test('maps author, content types, scope, sort, and page filters', () {
      final request = buildGlobalSearchMessagesRequest(
        MessageSearchQuery.build(
          channelId: 'channel-1',
          guildId: 'guild-1',
          rawQuery: '',
          uiScope: MessageSearchScopeFilter.allGuilds,
          uiSort: MessageSearchSortFilter.oldest,
          chipAuthorId: 'user-1, user-2',
          chipContentTypes: const <MessageSearchContentFilter>{
            MessageSearchContentFilter.image,
            MessageSearchContentFilter.audio,
          },
        ).copyWith(page: 7),
      );

      expect(request.page, 7);
      expect(request.authorId, ['user-1', 'user-2']);
      expect(request.has, [MessageContentType.image, MessageContentType.sound]);
      expect(request.scope, MessageSearchScope.allGuilds);
      expect(request.contextChannelId, 'channel-1');
      expect(request.contextGuildId, 'guild-1');
      expect(request.sortBy, MessageSortField.timestamp);
      expect(request.sortOrder, MessageSortOrder.asc);
    });

    test('maps typed header filters', () {
      final request = buildGlobalSearchMessagesRequest(
        MessageSearchQuery.build(
          channelId: 'channel-1',
          guildId: 'guild-1',
          rawQuery:
              'from:alice in:general has:image pinned:true '
              'link:example.com filename:report.pdf ext:png '
              'sort:relevance order:asc',
          hints: const SearchParseHints(
            usersByTag: <String, String>{'alice': 'user-1'},
          ),
          context: SearchParseContext(
            resolveChannelByName: (String name) =>
                name == 'general' ? 'channel-9' : null,
          ),
        ),
      );

      expect(request.authorId, <String>['user-1']);
      expect(request.channelIds, <String>['channel-9']);
      expect(request.channelId, <String>['channel-9']);
      expect(request.has, <MessageContentType>[MessageContentType.image]);
      expect(request.pinned, isTrue);
      expect(request.linkHostname, <String>['example.com']);
      expect(request.attachmentFilename, <String>['report.pdf']);
      expect(request.attachmentExtension, <String>['png']);
      expect(request.sortBy, MessageSortField.relevance);
      expect(request.sortOrder, MessageSortOrder.asc);
    });

    test('maps remaining catalog filters onto the search request', () {
      final request = buildGlobalSearchMessagesRequest(
        MessageSearchQuery.build(
          channelId: 'channel-1',
          guildId: 'guild-1',
          rawQuery:
              'mentions:bob -from:eve -in:offtopic -has:link '
              'author-type:bot before:2024-01-15 after:2024-01-01 '
              'mentions:everyone has:forward "exact phrase"',
          hints: const SearchParseHints(
            usersByTag: <String, String>{'bob': 'user-2', 'eve': 'user-3'},
          ),
          context: SearchParseContext(
            resolveChannelByName: (String name) =>
                name == 'offtopic' ? 'channel-8' : null,
          ),
        ),
      );

      expect(request.mentions, <String>['user-2']);
      expect(request.excludeAuthorId, <String>['user-3']);
      expect(request.channelIds, isNull);
      expect(request.channelId, isNull);
      expect(request.excludeChannelId, <String>['channel-8']);
      expect(request.excludeHas, isNotNull);
      expect(request.authorType, isNotNull);
      expect(request.maxId, isNotNull);
      expect(request.minId, isNotNull);
      expect(request.mentionEveryone, isTrue);
      expect(request.has, <MessageContentType>[MessageContentType.snapshot]);
      expect(request.exactPhrases, <String>['exact phrase']);
    });
  });
}
