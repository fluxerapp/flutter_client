import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/search/domain/parse_context.dart';
import 'package:fluxer_app/features/search/domain/parse_hints.dart';
import 'package:fluxer_app/features/search/domain/parsed_params.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/utils/query/parser.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';

void main() {
  group('parseSearchQuery', () {
    test('parses content and has filters', () {
      final ParsedSearchParams params = parseSearchQuery(
        'hello has:image,video',
      );
      expect(params.content, 'hello');
      expect(params.has, <String>['image', 'video']);
    });

    test('parses from and mentions with hints', () {
      final ParsedSearchParams params = parseSearchQuery(
        'from:alice mentions:bob',
        hints: const SearchParseHints(
          usersByTag: <String, String>{'alice': 'user-1', 'bob': 'user-2'},
        ),
      );
      expect(params.authorIds, <String>['user-1']);
      expect(params.mentions, <String>['user-2']);
    });

    test('parses pinned and author-type filters', () {
      final ParsedSearchParams params = parseSearchQuery(
        'pinned:true author-type:bot,webhook',
      );
      expect(params.pinned, isTrue);
      expect(params.authorTypes, <String>['bot', 'webhook']);
    });

    test('parses link and file filters with aliases', () {
      final ParsedSearchParams params = parseSearchQuery(
        'link:example.com filename:report.pdf ext:png',
      );
      expect(params.linkHostnames, <String>['example.com']);
      expect(params.attachmentFilenames, <String>['report.pdf']);
      expect(params.attachmentExtensions, <String>['png']);
    });

    test(
      'does not parse the removed link-from file-name and file-type aliases',
      () {
        final ParsedSearchParams params = parseSearchQuery(
          'file-name:report.pdf file-type:png nsfw:true',
        );
        expect(
          parseSearchQuery('link-from:example.com').linkHostnames,
          isEmpty,
        );
        expect(params.attachmentFilenames, isEmpty);
        expect(params.attachmentExtensions, isEmpty);
        expect(params.includeNsfw, isNull);
        expect(params.content, 'file-name:report.pdf file-type:png nsfw:true');
      },
    );

    test('parses from and mentions with user resolver', () {
      final ParsedSearchParams params = parseSearchQuery(
        'from:alice mentions:bob',
        context: SearchParseContext(
          resolveUserByTag: (String tag) => switch (tag) {
            'alice' => 'user-1',
            'bob' => 'user-2',
            _ => null,
          },
        ),
      );
      expect(params.authorIds, <String>['user-1']);
      expect(params.mentions, <String>['user-2']);
    });

    test('from without resolver or hints does not invent author id', () {
      final ParsedSearchParams params = parseSearchQuery('from:alice');
      expect(params.authorIds, isEmpty);
      expect(params.hasSearchTerms, isFalse);
    });

    test('resolves from @me and snowflake ids', () {
      final ParsedSearchParams meParams = parseSearchQuery(
        'from:@me',
        context: const SearchParseContext(currentUserId: 'me-1'),
      );
      final ParsedSearchParams snowflakeParams = parseSearchQuery(
        'from:123456789012345678 mentions:234567890123456789',
      );

      expect(meParams.authorIds, <String>['me-1']);
      expect(snowflakeParams.authorIds, <String>['123456789012345678']);
      expect(snowflakeParams.mentions, <String>['234567890123456789']);
    });

    test('parses before and after dates into snowflakes', () {
      final ParsedSearchParams beforeParams = parseSearchQuery(
        'before:2024-01-15',
      );
      final ParsedSearchParams afterParams = parseSearchQuery(
        'after:2024-01-15',
      );

      expect(beforeParams.maxId, snowflakeFromDateTime(DateTime(2024, 1, 15)));
      expect(beforeParams.minId, isNull);
      expect(afterParams.minId, snowflakeFromDateTime(DateTime(2024, 1, 16)));
      expect(afterParams.maxId, isNull);
    });

    test('parses sort and scope filters', () {
      final ParsedSearchParams params = parseSearchQuery(
        'sort:relevance order:asc scope:all_dms',
      );
      expect(params.sortBy, 'relevance');
      expect(params.sortOrder, 'asc');
      expect(params.scope, MessageSearchScopeFilter.allDms);
    });

    test('parses exclude has filter', () {
      final ParsedSearchParams params = parseSearchQuery('-has:link');
      expect(params.excludeHas, <String>['link']);
    });

    test('parses in channel filter with resolver', () {
      final ParsedSearchParams params = parseSearchQuery(
        'in:general',
        context: SearchParseContext(
          resolveChannelByName: (String name) =>
              name.toLowerCase() == 'general' ? 'channel-1' : null,
        ),
      );
      expect(params.channelIds, <String>['channel-1']);
    });

    test('parses poll and forward has filters', () {
      final ParsedSearchParams pollParams = parseSearchQuery('has:poll');
      final ParsedSearchParams forwardParams = parseSearchQuery('has:forward');
      final ParsedSearchParams snapshotParams = parseSearchQuery(
        'has:snapshot',
      );

      expect(pollParams.has, contains('poll'));
      expect(forwardParams.has, contains('snapshot'));
      expect(snapshotParams.has, contains('snapshot'));
    });

    test('parses negated from and in filters', () {
      final ParsedSearchParams params = parseSearchQuery(
        '-from:alice -in:general',
        hints: const SearchParseHints(
          usersByTag: <String, String>{'alice': 'user-1'},
        ),
        context: SearchParseContext(
          resolveChannelByName: (String name) =>
              name.toLowerCase() == 'general' ? 'channel-1' : null,
        ),
      );

      expect(params.excludeAuthorIds, contains('user-1'));
      expect(params.excludeChannelIds, contains('channel-1'));
    });

    test('incomplete from filter does not invent author id', () {
      final ParsedSearchParams params = parseSearchQuery('from:');
      expect(params.authorIds, isEmpty);
    });

    test('parses mentions everyone and here', () {
      expect(parseSearchQuery('mentions:everyone').mentionEveryone, isTrue);
      expect(parseSearchQuery('mentions:here').mentionEveryone, isTrue);
    });

    test('parses exclude mentions', () {
      final ParsedSearchParams params = parseSearchQuery(
        '-mentions:bob',
        hints: const SearchParseHints(
          usersByTag: <String, String>{'bob': 'user-2'},
        ),
      );
      expect(params.excludeMentions, <String>['user-2']);
    });

    test('parses on and during dates into min and max ids', () {
      final ParsedSearchParams onParams = parseSearchQuery('on:2024-01-15');
      final ParsedSearchParams duringParams = parseSearchQuery(
        'during:2024-01-15',
      );
      final String minId = snowflakeFromDateTime(DateTime(2024, 1, 15));
      final String maxId = snowflakeFromDateTime(DateTime(2024, 1, 16));

      expect(onParams.minId, minId);
      expect(onParams.maxId, maxId);
      expect(duringParams.minId, minId);
      expect(duringParams.maxId, maxId);
    });

    test('parses quoted phrases and any contents', () {
      final ParsedSearchParams params = parseSearchQuery(
        '"hello world" any:foo,bar',
      );
      expect(params.exactPhrases, contains('hello world'));
      expect(params.contents, <String>['foo', 'bar']);
    });

    test('parses last duration into min id', () {
      final ParsedSearchParams params = parseSearchQuery('last:7d');
      expect(params.minId, isNotNull);
      expect(params.hasSearchTerms, isTrue);
    });

    test('parses beforeid and afterid', () {
      final ParsedSearchParams params = parseSearchQuery(
        'beforeid:111 afterid:222',
      );
      expect(params.maxId, '111');
      expect(params.minId, '222');
    });

    test('parses embed type, embed provider, and mature', () {
      final ParsedSearchParams params = parseSearchQuery(
        'embed-type:video embed-provider:youtube mature:true',
      );
      expect(params.embedTypes, <String>['video']);
      expect(params.embedProviders, <String>['youtube']);
      expect(params.includeNsfw, isTrue);
    });

    test('parses exclude link and file filters', () {
      final ParsedSearchParams params = parseSearchQuery(
        '-link:example.com -filename:secret -ext:exe',
      );
      expect(params.excludeLinkHostnames, <String>['example.com']);
      expect(params.excludeAttachmentFilenames, <String>['secret']);
      expect(params.excludeAttachmentExtensions, <String>['exe']);
    });

    test('matches filter keys case-insensitively', () {
      final ParsedSearchParams params = parseSearchQuery(
        'From:alice HAS:image',
        hints: const SearchParseHints(
          usersByTag: <String, String>{'alice': 'user-1'},
        ),
      );
      expect(params.authorIds, <String>['user-1']);
      expect(params.has, <String>['image']);
      expect(params.content, isNull);
    });

    test('accepts a space after the colon', () {
      final ParsedSearchParams params = parseSearchQuery(
        'from: alice cats',
        hints: const SearchParseHints(
          usersByTag: <String, String>{'alice': 'user-1'},
        ),
      );
      expect(params.authorIds, <String>['user-1']);
      expect(params.content, 'cats');
    });

    test('consumes a trailing bare key instead of sending it as text', () {
      expect(parseSearchQuery('cats from:').content, 'cats');
      expect(parseSearchQuery('from: has:image').has, <String>['image']);
    });

    test('consumes negated keys of any known filter', () {
      final ParsedSearchParams params = parseSearchQuery(
        'cats -before:2024-01-15',
      );
      expect(params.content, 'cats');
      expect(params.maxId, snowflakeFromDateTime(DateTime(2024, 1, 15)));
    });

    test('accepts smart quotes and guillemets', () {
      final ParsedSearchParams params = parseSearchQuery(
        '\u201chello world\u201d in:\u00abgeneral chat\u00bb',
        context: SearchParseContext(
          resolveChannelByName: (String name) =>
              name == 'general chat' ? 'channel-1' : null,
        ),
      );
      expect(params.exactPhrases, <String>['hello world']);
      expect(params.channelIds, <String>['channel-1']);
    });

    test('resolves only tag shaped values through the user resolver', () {
      final List<String> asked = <String>[];
      parseSearchQuery(
        'from:"Alice A" from:bob#1234',
        context: SearchParseContext(
          resolveUserByTag: (String tag) {
            asked.add(tag);
            return null;
          },
        ),
      );
      expect(asked, <String>['bob#1234']);
    });

    test('ignores half valid date ranges', () {
      final ParsedSearchParams params = parseSearchQuery(
        'during:2024-01-15..nope',
      );
      expect(params.minId, isNull);
      expect(params.maxId, isNull);
    });

    test('parses date ranges into the start and end of each period', () {
      final ParsedSearchParams params = parseSearchQuery(
        'during:2024-01-15..2024-01-20',
      );
      expect(params.minId, snowflakeFromDateTime(DateTime(2024, 1, 15)));
      expect(params.maxId, snowflakeFromDateTime(DateTime(2024, 1, 21)));
    });

    test('parses loose dates', () {
      final String expected = snowflakeFromDateTime(DateTime(2024, 3, 5));
      for (final String value in <String>[
        '"March 5, 2024"',
        '"5 Mar 2024"',
        '2024/03/05',
        '03/05/2024',
      ]) {
        expect(parseSearchQuery('before:$value').maxId, expected);
      }
    });

    test('keeps an explicit clock time as an instant', () {
      final ParsedSearchParams params = parseSearchQuery(
        'after:2024-01-15T10:30',
      );
      expect(
        params.minId,
        snowflakeFromDateTime(DateTime(2024, 1, 15, 10, 30)),
      );
    });
  });
}
