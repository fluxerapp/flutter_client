import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/constants/user_flags.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_dart/constants.dart';

Message _message({
  required String id,
  required String authorId,
  int authorPublicFlags = 0,
  DateTime? timestamp,
  int type = messageTypeDefault,
}) {
  return Message(
    id: id,
    type: type,
    channelId: 'channel-1',
    authorId: authorId,
    authorName: authorId,
    content: 'hello',
    timestamp: timestamp ?? DateTime.utc(2026, 1, 1, 12),
    authorPublicFlags: authorPublicFlags,
  );
}

const ChannelCollapseContext _context = ChannelCollapseContext(
  treatSpam: true,
  currentUserId: 'me',
  blockedUserIds: {'blocked'},
  isUserMarkedAsSpammer: _neverSpammer,
);

ChannelCollapseContext _spammerContext({
  required IsUserMarkedAsSpammer isUserMarkedAsSpammer,
}) {
  return ChannelCollapseContext(
    treatSpam: true,
    currentUserId: 'me',
    blockedUserIds: const {},
    isUserMarkedAsSpammer: isUserMarkedAsSpammer,
  );
}

bool _neverSpammer(String userId, int userFlags) => false;

bool _alwaysSpammer(String userId, int userFlags) =>
    isServerSpammer(userFlags) || userId == 'spam-user';

void main() {
  group('createChannelStream', () {
    test('groups consecutive blocked messages', () {
      final List<Message> messages = <Message>[
        _message(id: '1', authorId: 'blocked'),
        _message(id: '2', authorId: 'blocked'),
        _message(id: '3', authorId: 'visible'),
      ];
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: messages,
        oldestUnreadMessageId: null,
        context: _context,
      );
      expect(stream.where((item) => item.type.isCollapsedGroup).length, 1);
      final ChannelStreamItem group = stream.firstWhere(
        (item) => item.type == ChannelStreamType.messageGroupBlocked,
      );
      expect(group.groupKey, '1');
      expect(group.messages.length, 2);
    });

    test('leaves system messages from a blocked user out of the group', () {
      final List<Message> messages = <Message>[
        _message(id: '1', authorId: 'blocked', type: messageTypeRecipientAdd),
        _message(id: '2', authorId: 'blocked'),
        _message(id: '3', authorId: 'blocked', type: messageTypeReply),
        _message(id: '4', authorId: 'blocked', type: messageTypeRecipientAdd),
      ];
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: messages,
        oldestUnreadMessageId: null,
        context: _context,
      );
      final List<ChannelStreamItem> groups = stream
          .where((item) => item.type == ChannelStreamType.messageGroupBlocked)
          .toList();
      expect(groups, hasLength(1));
      expect(
        groups.single.messages.map((Message message) => message.id),
        <String>['2', '3'],
      );
      expect(
        stream
            .where((item) => item.type == ChannelStreamType.message)
            .map((item) => item.singleMessage?.id),
        <String>['1', '4'],
      );
    });

    test('groups consecutive spammer messages when not self', () {
      final List<Message> messages = <Message>[
        _message(
          id: '1',
          authorId: 'spam-user',
          authorPublicFlags: UserFlagBits.spammer,
        ),
        _message(
          id: '2',
          authorId: 'spam-user',
          authorPublicFlags: UserFlagBits.spammer,
        ),
      ];
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: messages,
        oldestUnreadMessageId: null,
        context: _spammerContext(isUserMarkedAsSpammer: _alwaysSpammer),
      );
      final ChannelStreamItem group = stream.firstWhere(
        (ChannelStreamItem item) =>
            item.type == ChannelStreamType.messageGroupSpammer,
      );
      expect(group.messages.length, 2);
    });

    test('does not collapse own spammer messages', () {
      final List<Message> messages = <Message>[
        _message(
          id: '1',
          authorId: 'me',
          authorPublicFlags: UserFlagBits.spammer,
        ),
      ];
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: messages,
        oldestUnreadMessageId: null,
        context: _spammerContext(isUserMarkedAsSpammer: _alwaysSpammer),
      );
      expect(stream.last.type, ChannelStreamType.message);
    });

    test('blocked grouping takes priority over spam grouping', () {
      final List<Message> messages = <Message>[
        _message(
          id: '1',
          authorId: 'blocked',
          authorPublicFlags: UserFlagBits.spammer,
        ),
      ];
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: messages,
        oldestUnreadMessageId: null,
        context: const ChannelCollapseContext(
          treatSpam: true,
          currentUserId: 'me',
          blockedUserIds: {'blocked'},
          isUserMarkedAsSpammer: _alwaysSpammer,
        ),
      );
      expect(stream.last.type, ChannelStreamType.messageGroupBlocked);
    });

    test('splits groups when type changes', () {
      final List<Message> messages = <Message>[
        _message(id: '1', authorId: 'blocked'),
        _message(
          id: '2',
          authorId: 'spam-user',
          authorPublicFlags: UserFlagBits.spammer,
        ),
      ];
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: messages,
        oldestUnreadMessageId: null,
        context: const ChannelCollapseContext(
          treatSpam: true,
          currentUserId: 'me',
          blockedUserIds: {'blocked'},
          isUserMarkedAsSpammer: _alwaysSpammer,
        ),
      );
      expect(stream.where((item) => item.type.isCollapsedGroup).length, 2);
    });

    test('splits blocked groups and dividers across midnight', () {
      final DateTime beforeMidnight = DateTime(2026, 5, 6, 23, 59);
      final DateTime afterMidnight = DateTime(2026, 5, 7, 0, 1);
      final Message first = _message(
        id: 'm1',
        authorId: 'blocked',
        timestamp: beforeMidnight,
      );
      final Message second = _message(
        id: 'm2',
        authorId: 'blocked',
        timestamp: afterMidnight,
      );

      final List<ChannelStreamItem> stream = createChannelStream(
        messages: <Message>[first, second],
        oldestUnreadMessageId: null,
        context: _context,
      );

      expect(
        stream.map((ChannelStreamItem item) => item.type),
        <ChannelStreamType>[
          ChannelStreamType.divider,
          ChannelStreamType.messageGroupBlocked,
          ChannelStreamType.divider,
          ChannelStreamType.messageGroupBlocked,
        ],
      );
      expect(stream[0].dividerDate, beforeMidnight);
      expect(stream[2].dividerDate, afterMidnight);
      expect(stream[1].groupKey, first.id);
      expect(stream[3].groupKey, second.id);
      expect(stream[1].groupKey, isNot(stream[3].groupKey));
      expect(
        stream
            .expand((ChannelStreamItem item) => item.messages)
            .where((Message message) => message.id == first.id),
        hasLength(1),
      );
    });
  });

  group('unread boundary', () {
    test('marks the message right after the ack', () {
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: <Message>[
          _message(id: '10', authorId: 'a'),
          _message(id: '20', authorId: 'b'),
        ],
        oldestUnreadMessageId: '20',
        context: _context,
      );
      final ChannelStreamItem marked = stream.singleWhere(
        (ChannelStreamItem item) => item.showUnreadDividerBefore,
      );
      expect(marked.singleMessage?.id, '20');
    });

    test('falls back to the first newer message when the id is missing', () {
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: <Message>[
          _message(id: '10', authorId: 'a'),
          _message(id: '30', authorId: 'b'),
          _message(id: '40', authorId: 'c'),
        ],
        oldestUnreadMessageId: '20',
        context: _context,
      );
      final ChannelStreamItem marked = stream.singleWhere(
        (ChannelStreamItem item) => item.showUnreadDividerBefore,
      );
      expect(marked.singleMessage?.id, '30');
    });

    test('shows no divider when the boundary is older than the window', () {
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: <Message>[
          _message(id: '30', authorId: 'a'),
          _message(id: '40', authorId: 'b'),
        ],
        oldestUnreadMessageId: '20',
        context: _context,
      );
      expect(
        stream.where((ChannelStreamItem item) => item.showUnreadDividerBefore),
        isEmpty,
      );
      expect(
        stream.where((ChannelStreamItem item) => item.dividerHasUnread),
        isEmpty,
      );
    });

    test('remembers which message inside a collapsed group is unread', () {
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: <Message>[
          _message(id: '10', authorId: 'blocked'),
          _message(id: '20', authorId: 'blocked'),
          _message(id: '30', authorId: 'blocked'),
        ],
        oldestUnreadMessageId: '20',
        context: _context,
      );
      final ChannelStreamItem group = stream.singleWhere(
        (ChannelStreamItem item) => item.type.isCollapsedGroup,
      );
      expect(group.showUnreadDividerBefore, isTrue);
      expect(group.unreadMessageId, '20');
      expect(group.messages.map((Message m) => m.id), <String>[
        '10',
        '20',
        '30',
      ]);
    });
  });

  group('buildMessageCollapseAssignments', () {
    test('matches stream group keys', () {
      final List<Message> messages = <Message>[
        _message(id: '10', authorId: 'blocked'),
        _message(id: '11', authorId: 'blocked'),
      ];
      final List<MessageCollapseAssignment> assignments =
          buildMessageCollapseAssignments(
            messages: messages,
            context: _context,
          );
      expect(assignments[0].groupKey, '10');
      expect(assignments[1].groupKey, '10');
      final String? key = getCollapsedMessageGroupKey(
        messages: messages,
        messageId: '11',
        context: _context,
      );
      expect(key, assignments[1].groupKey);
    });
  });

  group('getCollapsedMessageGroupKey', () {
    test('returns first message id for grouped message', () {
      final List<Message> messages = <Message>[
        _message(id: '10', authorId: 'blocked'),
        _message(id: '11', authorId: 'blocked'),
      ];
      final String? key = getCollapsedMessageGroupKey(
        messages: messages,
        messageId: '11',
        context: _context,
      );
      expect(key, '10');
    });

    test('returns null for visible message', () {
      final List<Message> messages = <Message>[
        _message(id: '10', authorId: 'visible'),
      ];
      final String? key = getCollapsedMessageGroupKey(
        messages: messages,
        messageId: '10',
        context: const ChannelCollapseContext(
          treatSpam: true,
          currentUserId: 'me',
          blockedUserIds: {},
          isUserMarkedAsSpammer: _neverSpammer,
        ),
      );
      expect(key, isNull);
    });

    test('starts a new group key after midnight', () {
      final Message first = _message(
        id: 'm1',
        authorId: 'blocked',
        timestamp: DateTime(2026, 5, 6, 23, 59),
      );
      final Message second = _message(
        id: 'm2',
        authorId: 'blocked',
        timestamp: DateTime(2026, 5, 7, 0, 1),
      );

      final String? key = getCollapsedMessageGroupKey(
        messages: <Message>[first, second],
        messageId: second.id,
        context: _context,
      );

      expect(key, second.id);
    });
  });

  group('stream index helpers', () {
    test('findChannelStreamDataIndex locates a message in the stream', () {
      final List<Message> messages = <Message>[
        _message(id: '1', authorId: 'a'),
        _message(id: '2', authorId: 'b'),
      ];
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: messages,
        oldestUnreadMessageId: null,
        context: const ChannelCollapseContext(
          treatSpam: true,
          currentUserId: 'me',
          blockedUserIds: {},
          isUserMarkedAsSpammer: _neverSpammer,
        ),
      );
      expect(findChannelStreamDataIndex(stream, '1'), 1);
    });

    test('the built index agrees with a scan of the stream', () {
      final List<Message> messages = <Message>[
        _message(id: '1', authorId: 'a', timestamp: DateTime.utc(2026)),
        _message(
          id: '2',
          authorId: 'blocked',
          timestamp: DateTime.utc(2026, 1, 1, 1),
        ),
        _message(
          id: '3',
          authorId: 'blocked',
          timestamp: DateTime.utc(2026, 1, 1, 2),
        ),
        _message(id: '4', authorId: 'a', timestamp: DateTime.utc(2026, 1, 2)),
        _message(
          id: '5',
          authorId: 'blocked',
          timestamp: DateTime.utc(2026, 1, 3),
        ),
      ];
      final ({List<ChannelStreamItem> items, ChannelStreamIndex index}) built =
          createIndexedChannelStream(
            messages: messages,
            oldestUnreadMessageId: '4',
            context: _context,
          );
      final List<ChannelStreamItem> stream = built.items;

      for (int i = 0; i < messages.length; i += 1) {
        final String id = messages[i].id;
        expect(
          built.index.itemOfMessage(id),
          findChannelStreamDataIndex(stream, id),
        );
        expect(built.index.windowIndexOf(id), i);
      }
      for (int i = 0; i < stream.length; i += 1) {
        final ChannelStreamItem item = stream[i];
        if (item.type.isCollapsedGroup) {
          expect(built.index.itemOfGroup(item.groupKey!), i);
        }
        if (item.type == ChannelStreamType.divider) {
          final String key = channelStreamDividerKey(
            stream[i + 1].messages.first.id,
          );
          expect(built.index.itemOfDivider(key), i);
        }
      }
      expect(built.index.itemOfMessage('missing'), isNull);
    });
  });

  group('stream spacing helpers', () {
    test('followsCollapsedGroup is true after a blocked group', () {
      final List<Message> messages = <Message>[
        _message(id: '1', authorId: 'blocked'),
        _message(id: '2', authorId: 'visible'),
      ];
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: messages,
        oldestUnreadMessageId: null,
        context: _context,
      );
      final int visibleIndex = findChannelStreamDataIndex(stream, '2')!;
      expect(followsCollapsedGroup(stream, visibleIndex), isTrue);
      expect(resolvePreviousMessageForStreamItem(stream, visibleIndex), isNull);
    });

    test('leadingGroupSpacingBeforeStreamItem ignores dividers', () {
      final List<Message> messages = <Message>[
        _message(id: '1', authorId: 'blocked'),
      ];
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: messages,
        oldestUnreadMessageId: null,
        context: _context,
      );
      final int groupIndex = stream.indexWhere(
        (ChannelStreamItem item) => item.type.isCollapsedGroup,
      );
      expect(
        leadingGroupSpacingBeforeStreamItem(stream, groupIndex, spacing: 16),
        0,
      );
    });
  });

  group('resolvePreviousMessageForStreamItem', () {
    test('returns null after a collapsed blocked group', () {
      final List<Message> messages = <Message>[
        _message(id: '1', authorId: 'blocked'),
        _message(id: '2', authorId: 'blocked'),
        _message(id: '3', authorId: 'visible'),
      ];
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: messages,
        oldestUnreadMessageId: null,
        context: _context,
      );
      final int? visibleIndex = findChannelStreamDataIndex(stream, '3');
      expect(visibleIndex, isNotNull);
      expect(
        resolvePreviousMessageForStreamItem(stream, visibleIndex!),
        isNull,
      );
    });

    test('allows grouping context within a revealed blocked group', () {
      final List<Message> messages = <Message>[
        _message(id: '1', authorId: 'blocked'),
        _message(id: '2', authorId: 'blocked'),
      ];
      final List<ChannelStreamItem> stream = createChannelStream(
        messages: messages,
        oldestUnreadMessageId: null,
        context: _context,
      );
      final int groupIndex = stream.indexWhere(
        (ChannelStreamItem item) => item.type.isCollapsedGroup,
      );
      expect(groupIndex, greaterThanOrEqualTo(0));
      expect(resolvePreviousMessageForStreamItem(stream, groupIndex), isNull);
    });
  });
}
