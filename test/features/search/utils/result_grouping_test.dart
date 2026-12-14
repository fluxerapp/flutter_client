import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/result_group.dart';
import 'package:fluxer_app/features/search/domain/result_row.dart';
import 'package:fluxer_app/features/search/utils/result_grouping.dart';

MessageSearchResultEntry _entry(
  String id,
  String channelId, {
  String? author,
}) => MessageSearchResultEntry(
  message: Message(
    id: id,
    channelId: channelId,
    authorId: author ?? 'author',
    authorName: 'Author',
    content: 'hello',
    timestamp: DateTime.utc(2024),
  ),
);

ChannelCollapseContext _collapse({Set<String> blocked = const <String>{}}) =>
    ChannelCollapseContext(
      treatSpam: true,
      currentUserId: 'me',
      blockedUserIds: blocked,
      isUserMarkedAsSpammer: (String userId, int flags) => userId == 'spammer',
    );

void main() {
  test('groups consecutive results from the same channel only', () {
    final List<SearchResultGroup> groups = buildSearchResultGroups(
      <MessageSearchResultEntry>[
        _entry('1', 'a'),
        _entry('2', 'a'),
        _entry('3', 'b'),
        _entry('4', 'a'),
      ],
    );

    expect(groups.map((SearchResultGroup group) => group.channelId), <String>[
      'a',
      'b',
      'a',
    ]);
    expect(groups.first.entries, hasLength(2));
    expect(groups.first.key, 'a-1');
    expect(groups.last.key, 'a-4');
    expect(countSearchResultChannels(groups), 2);
  });

  test('collapses runs of blocked and spammer results', () {
    final List<SearchResultRow> rows =
        buildSearchResultRows(<MessageSearchResultEntry>[
          _entry('1', 'a', author: 'blocked'),
          _entry('2', 'a', author: 'blocked'),
          _entry('3', 'a'),
          _entry('4', 'a', author: 'spammer'),
          _entry('5', 'a', author: 'blocked'),
        ], _collapse(blocked: <String>{'blocked'}));

    expect(rows, hasLength(4));
    final SearchResultCollapsedRow first = rows[0] as SearchResultCollapsedRow;
    expect(first.key, '1');
    expect(first.type, ChannelStreamType.messageGroupBlocked);
    expect(first.entries, hasLength(2));
    expect(rows[1], isA<SearchResultMessageRow>());
    expect(
      (rows[2] as SearchResultCollapsedRow).type,
      ChannelStreamType.messageGroupSpammer,
    );
    expect((rows[3] as SearchResultCollapsedRow).key, '5');
  });
}
