import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/utils/messages/client_system_message.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart';

String _snowflakeForUtc(DateTime utc) {
  final int internal = (utc.millisecondsSinceEpoch - kSnowflakeEpochMs) << 22;
  return internal.toString();
}

Message _message(
  String id, {
  String content = 'body',
  MessageDeliveryState deliveryState = MessageDeliveryState.sent,
  List<Attachment> attachments = const [],
  String? clientNonce,
}) {
  return Message(
    id: id,
    channelId: 'channel-1',
    authorId: 'author-1',
    authorName: 'Author',
    content: content,
    timestamp: dateTimeFromUserSnowflakeOrNull(id)!,
    deliveryState: deliveryState,
    attachments: attachments,
    clientNonce: clientNonce,
  );
}

void main() {
  final String idA = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 10));
  final String idB = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 11));
  final String idC = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 12));
  final String idD = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 13));

  test('removes deleted message in network page window', () {
    final List<Message> current = [_message(idA), _message(idB), _message(idC)];
    final List<Message> networkPage = [
      _message(idA),
      _message(idC, content: 'updated'),
    ];
    final List<Message> actual = reconcileMessagesWithNetworkPage(
      current: current,
      networkPage: networkPage,
    );
    expect(actual.map((Message m) => m.id), [idA, idC]);
    expect(actual.last.content, 'updated');
    expect(actual.any((Message m) => m.id == idB), isFalse);
  });

  test('preserves messages older than sync baseline when paginated', () {
    final String idOlder = _snowflakeForUtc(DateTime.utc(2026, 5, 9, 12));
    final List<Message> current = [
      _message(idOlder),
      _message(idA),
      _message(idB),
    ];
    final List<Message> networkPage = [_message(idA), _message(idB)];
    final List<Message> actual = reconcileMessagesWithNetworkPage(
      current: current,
      networkPage: networkPage,
      syncBaselineOldestId: idA,
    );
    expect(actual.map((Message m) => m.id), [idOlder, idA, idB]);
  });

  test(
    'drops a sending placeholder when the network page has the same nonce',
    () {
      final String sendingId = _snowflakeForUtc(
        DateTime.utc(2026, 5, 10, 10, 0, 1),
      );
      final String deliveredId = _snowflakeForUtc(
        DateTime.utc(2026, 5, 10, 10, 0, 2),
      );
      final List<Message> actual = reconcileMessagesWithNetworkPage(
        current: [
          _message(idA),
          _message(
            sendingId,
            content: 'hi',
            deliveryState: MessageDeliveryState.sending,
            clientNonce: 'nonce-1',
          ),
        ],
        networkPage: [
          _message(idA),
          _message(deliveredId, content: 'hi', clientNonce: 'nonce-1'),
        ],
      );
      expect(actual.map((Message m) => m.id), [idA, deliveredId]);
      expect(actual.last.deliveryState, MessageDeliveryState.sent);
    },
  );

  test('drops one sending hi when the page has a no-nonce delivered hi', () {
    final DateTime t0 = DateTime.utc(2026, 5, 10, 10);
    final String sendingId = _snowflakeForUtc(t0);
    final String deliveredId = _snowflakeForUtc(
      t0.add(const Duration(seconds: 2)),
    );
    final List<Message> actual = reconcileMessagesWithNetworkPage(
      current: [
        _message(
          sendingId,
          content: 'hi',
          deliveryState: MessageDeliveryState.sending,
          clientNonce: 'nonce-1',
        ),
      ],
      networkPage: [_message(deliveredId, content: 'hi')],
    );
    expect(actual.map((Message m) => m.id), [deliveredId]);
  });

  test(
    'does not match a forward to a delivered forward of another message',
    () {
      final DateTime t0 = DateTime.utc(2026, 5, 10, 10);
      MessageReference forwardOf(String messageId) => MessageReference(
        channelId: 'channel-2',
        messageId: messageId,
        type: MessageReferenceType.forward,
      );
      final Message sending = _message(
        _snowflakeForUtc(t0),
        content: '',
        deliveryState: MessageDeliveryState.failed,
        clientNonce: 'nonce-1',
      ).copyWith(messageReference: forwardOf('src-b'));
      final Message deliveredOther = _message(
        _snowflakeForUtc(t0.add(const Duration(seconds: 2))),
        content: '',
      ).copyWith(messageReference: forwardOf('src-a'));
      final Message deliveredPlain = _message(
        _snowflakeForUtc(t0.add(const Duration(seconds: 3))),
        content: '',
      );
      final Message deliveredSame = _message(
        _snowflakeForUtc(t0.add(const Duration(seconds: 4))),
        content: '',
      ).copyWith(messageReference: forwardOf('src-b'));

      expect(
        deliveredMatchForLocalSend([deliveredOther, deliveredPlain], sending),
        isNull,
      );
      expect(
        deliveredMatchForLocalSend([deliveredOther, deliveredSame], sending),
        deliveredSame,
      );
    },
  );

  test('keeps a second in-flight hi when only one delivered hi is present', () {
    final DateTime t0 = DateTime.utc(2026, 5, 10, 10);
    final String sendingA = _snowflakeForUtc(t0);
    final String sendingB = _snowflakeForUtc(
      t0.add(const Duration(seconds: 1)),
    );
    final String deliveredId = _snowflakeForUtc(
      t0.add(const Duration(seconds: 2)),
    );
    final List<Message> actual = reconcileMessagesWithNetworkPage(
      current: [
        _message(
          sendingA,
          content: 'hi',
          deliveryState: MessageDeliveryState.sending,
          clientNonce: 'nonce-a',
        ),
        _message(
          sendingB,
          content: 'hi',
          deliveryState: MessageDeliveryState.failed,
          clientNonce: 'nonce-b',
        ),
      ],
      networkPage: [_message(deliveredId, content: 'hi')],
    );
    expect(actual.where((Message m) => m.content == 'hi'), hasLength(2));
    expect(actual.where(isLocalSendPlaceholder), hasLength(1));
  });

  test('preserves sending and failed placeholders not in network page', () {
    final String failedId = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 14));
    final List<Message> current = [
      _message(idA),
      _message(idD, deliveryState: MessageDeliveryState.sending),
      _message(failedId, deliveryState: MessageDeliveryState.failed),
    ];
    final List<Message> networkPage = [_message(idA)];
    final List<Message> actual = reconcileMessagesWithNetworkPage(
      current: current,
      networkPage: networkPage,
      syncBaselineOldestId: idA,
    );
    expect(actual.any((Message m) => m.id == idD), isTrue);
    expect(actual.any((Message m) => m.id == failedId), isTrue);
  });

  test('preserves client system messages not in network page', () {
    final Message clientSystem = createClientSystemMessage(
      channelId: 'channel-1',
      content: 'Delivery failed.',
    );
    final List<Message> current = [_message(idA), clientSystem];
    final List<Message> networkPage = [_message(idA)];
    final List<Message> actual = reconcileMessagesWithNetworkPage(
      current: current,
      networkPage: networkPage,
      syncBaselineOldestId: idA,
    );
    expect(actual.any((Message m) => m.id == clientSystem.id), isTrue);
  });

  test('newestServerBackedMessageId ignores local-only tail rows', () {
    expect(
      newestServerBackedMessageId([
        _message(idA),
        _message(idC, deliveryState: MessageDeliveryState.sending),
        _message(idD, deliveryState: MessageDeliveryState.failed),
      ]),
      idA,
    );
  });

  test('newestServerBackedMessageId is null without server-backed rows', () {
    expect(newestServerBackedMessageId(const <Message>[]), isNull);
    expect(
      newestServerBackedMessageId([
        _message(idA, deliveryState: MessageDeliveryState.sending),
        _message(idB, deliveryState: MessageDeliveryState.failed),
      ]),
      isNull,
    );
  });

  test('drops cached messages below baseline when channel shrinks', () {
    final List<Message> current = [_message(idA), _message(idB), _message(idC)];
    final List<Message> networkPage = [_message(idC, content: 'only')];
    final List<Message> actual = reconcileMessagesWithNetworkPage(
      current: current,
      networkPage: networkPage,
      syncBaselineOldestId: idA,
    );
    expect(actual.map((Message m) => m.id), [idC]);
    expect(actual.single.content, 'only');
  });

  test('networkPageStaleLocalIds returns ids deleted on server', () {
    final List<String> stale = networkPageStaleLocalIds(
      localMessageIds: [idA, idB, idC],
      networkPage: [_message(idA), _message(idC)],
    );
    expect(stale, [idB]);
  });

  test('removes middle deleted message from three-message cache page', () {
    final String anchor = _snowflakeForUtc(DateTime.utc(2026, 5, 16, 10));
    final String deleted = _snowflakeForUtc(DateTime.utc(2026, 5, 16, 11));
    final String kept = _snowflakeForUtc(DateTime.utc(2026, 5, 16, 12));
    final List<Message> actual = reconcileMessagesWithNetworkPage(
      current: [_message(anchor), _message(deleted), _message(kept)],
      networkPage: [_message(anchor), _message(kept)],
    );
    expect(actual.map((Message m) => m.id), [anchor, kept]);
  });

  test('reconcileStaleDeletionsInLoadedWindow keeps scrolled-up history', () {
    final String idOlder = _snowflakeForUtc(DateTime.utc(2026, 5, 9, 12));
    final String idA = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 10));
    final String idB = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 11));
    final String idC = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 12));
    final List<Message> current = [
      _message(idOlder),
      _message(idA),
      _message(idB),
      _message(idC),
    ];
    final List<Message> actual = reconcileStaleDeletionsInLoadedWindow(
      current: current,
      networkPages: [
        [_message(idA), _message(idC, content: 'updated')],
      ],
    );
    expect(actual.map((Message m) => m.id), [idOlder, idA, idC]);
    expect(actual.last.content, 'updated');
    expect(actual.any((Message m) => m.id == idB), isFalse);
  });

  test('loaded-window reconciliation preserves local-only rows', () {
    final List<Message> actual = reconcileStaleDeletionsInLoadedWindow(
      current: [
        _message(idA),
        _message(idB, deliveryState: MessageDeliveryState.sending),
        _message(idC),
      ],
      networkPages: [
        [_message(idA), _message(idC)],
      ],
    );
    expect(actual.map((Message message) => message.id), [idA, idB, idC]);
    expect(actual[1].deliveryState, MessageDeliveryState.sending);
  });

  test('loaded-window reconciliation drops a sending row matched by nonce', () {
    final DateTime t0 = DateTime.utc(2026, 5, 10, 10, 0, 30);
    final String sendingId = _snowflakeForUtc(t0);
    final String deliveredId = _snowflakeForUtc(
      t0.add(const Duration(seconds: 1)),
    );
    final List<Message> actual = reconcileStaleDeletionsInLoadedWindow(
      current: [
        _message(idA),
        _message(
          sendingId,
          content: 'hi',
          deliveryState: MessageDeliveryState.sending,
          clientNonce: 'nonce-1',
        ),
        _message(deliveredId, content: 'hi', clientNonce: 'nonce-1'),
      ],
      networkPages: [
        [_message(idA), _message(deliveredId, content: 'hi')],
      ],
    );
    expect(actual.map((Message message) => message.id), [idA, deliveredId]);
  });

  test('empty latest page drops cached server messages', () {
    final String sendingId = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 14));
    final List<Message> actual = reconcileMessagesWithNetworkPage(
      current: [
        _message(idA),
        _message(idB),
        _message(sendingId, deliveryState: MessageDeliveryState.sending),
      ],
      networkPage: const <Message>[],
      isLatestPage: true,
    );
    expect(actual.map((Message message) => message.id), [sendingId]);
  });

  test('empty anchored page keeps cached server messages', () {
    final List<Message> actual = reconcileMessagesWithNetworkPage(
      current: [_message(idA), _message(idB)],
      networkPage: const <Message>[],
    );
    expect(actual.map((Message message) => message.id), [idA, idB]);
  });

  test('empty latest loaded-window reconciliation drops server rows', () {
    final String sendingId = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 14));
    final List<Message> actual = reconcileStaleDeletionsInLoadedWindow(
      current: [
        _message(idA),
        _message(idB),
        _message(sendingId, deliveryState: MessageDeliveryState.sending),
      ],
      networkPages: [const <Message>[]],
      isLatestPage: true,
    );
    expect(actual.map((Message message) => message.id), [sendingId]);
  });

  test('latest page retires a server row past its newest message', () {
    final String deletedTailId = _snowflakeForUtc(
      DateTime.utc(2026, 5, 10, 13),
    );
    final String sendingId = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 14));
    final List<Message> actual = reconcileMessagesWithNetworkPage(
      current: [
        _message(idA),
        _message(idB),
        _message(idC),
        _message(deletedTailId),
        _message(sendingId, deliveryState: MessageDeliveryState.sending),
      ],
      networkPage: [_message(idA), _message(idB), _message(idC)],
      isLatestPage: true,
    );
    expect(actual.map((Message message) => message.id), [
      idA,
      idB,
      idC,
      sendingId,
    ]);
  });

  test('anchored page keeps a server row past its newest message', () {
    final String newerId = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 13));
    final String sendingId = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 14));
    final List<Message> actual = reconcileMessagesWithNetworkPage(
      current: [
        _message(idA),
        _message(idB),
        _message(idC),
        _message(newerId),
        _message(sendingId, deliveryState: MessageDeliveryState.sending),
      ],
      networkPage: [_message(idA), _message(idB), _message(idC)],
    );
    expect(actual.map((Message message) => message.id), [
      idA,
      idB,
      idC,
      newerId,
      sendingId,
    ]);
  });

  test('loaded-window latest reconciliation drops the deleted tail', () {
    final String deletedTailId = _snowflakeForUtc(
      DateTime.utc(2026, 5, 10, 13),
    );
    final String sendingId = _snowflakeForUtc(DateTime.utc(2026, 5, 10, 14));
    final List<Message> actual = reconcileStaleDeletionsInLoadedWindow(
      current: [
        _message(idA),
        _message(idB),
        _message(deletedTailId),
        _message(sendingId, deliveryState: MessageDeliveryState.sending),
      ],
      networkPages: [
        [_message(idA), _message(idB)],
      ],
      isLatestPage: true,
    );
    expect(actual.map((Message message) => message.id), [idA, idB, sendingId]);
  });

  test('networkPageStaleLocalIds ignores messages outside page range', () {
    final String idOlder = _snowflakeForUtc(DateTime.utc(2026, 5, 9, 12));
    final List<String> stale = networkPageStaleLocalIds(
      localMessageIds: [idOlder, idA, idB],
      networkPage: [_message(idA), _message(idB)],
    );
    expect(stale, isEmpty);
  });

  group('network page overlap guard', () {
    test('accepts overlap', () {
      expect(
        networkPageOverlapsWindow(
          window: [_message(idA), _message(idC)],
          networkPage: [_message(idB), _message(idD)],
        ),
        isTrue,
      );
    });

    test('accepts an abutting boundary', () {
      expect(
        networkPageOverlapsWindow(
          window: [_message(idA), _message(idC)],
          networkPage: [_message(idC), _message(idD)],
        ),
        isTrue,
      );
    });

    test('rejects a disjoint newer page', () {
      expect(
        networkPageOverlapsWindow(
          window: [_message(idA), _message(idB)],
          networkPage: [_message(idC), _message(idD)],
        ),
        isFalse,
      );
    });

    test('rejects a disjoint page past a local-only tail row', () {
      expect(
        networkPageOverlapsWindow(
          window: [
            _message(idA),
            _message(idD, deliveryState: MessageDeliveryState.sending),
          ],
          networkPage: [_message(idB), _message(idC)],
        ),
        isFalse,
      );
    });

    test('accepts an empty window', () {
      expect(
        networkPageOverlapsWindow(
          window: const <Message>[],
          networkPage: [_message(idC)],
        ),
        isTrue,
      );
    });

    test('accepts a window with only local-only rows', () {
      expect(
        networkPageOverlapsWindow(
          window: [_message(idA, deliveryState: MessageDeliveryState.sending)],
          networkPage: [_message(idC), _message(idD)],
        ),
        isTrue,
      );
    });

    test('accepts an empty page', () {
      expect(
        networkPageOverlapsWindow(
          window: [_message(idA)],
          networkPage: const <Message>[],
        ),
        isTrue,
      );
    });
  });

  group('cache-serve contiguity guards', () {
    test('canServeOlderFromCache only when window is strictly inside '
        'the interval', () {
      expect(
        canServeOlderFromCache(windowOldestId: idC, contigOldestId: idA),
        isTrue,
      );
      expect(
        canServeOlderFromCache(windowOldestId: idA, contigOldestId: idA),
        isFalse,
      );
      expect(
        canServeOlderFromCache(windowOldestId: idA, contigOldestId: idC),
        isFalse,
      );
      expect(
        canServeOlderFromCache(windowOldestId: null, contigOldestId: idA),
        isFalse,
      );
      expect(
        canServeOlderFromCache(windowOldestId: idC, contigOldestId: null),
        isFalse,
      );
    });

    test('canServeNewerFromCache only when the interval extends past '
        'the window', () {
      expect(
        canServeNewerFromCache(windowNewestId: idA, contigNewestId: idC),
        isTrue,
      );
      expect(
        canServeNewerFromCache(windowNewestId: idC, contigNewestId: idC),
        isFalse,
      );
      expect(
        canServeNewerFromCache(windowNewestId: idC, contigNewestId: idA),
        isFalse,
      );
      expect(
        canServeNewerFromCache(windowNewestId: null, contigNewestId: idC),
        isFalse,
      );
      expect(
        canServeNewerFromCache(windowNewestId: idA, contigNewestId: null),
        isFalse,
      );
    });

    test('aroundPageReachesLiveTail when the newer side came back short of the '
        "server's quota for the fetch limit", () {
      expect(
        aroundPageReachesLiveTail(
          anchorId: idC,
          page: <Message>[_message(idA), _message(idB), _message(idC)],
          limit: 30,
        ),
        isTrue,
        reason: 'zero newer rows against a quota of 15 is the trivial subcase',
      );
      expect(
        aroundPageReachesLiveTail(
          anchorId: idB,
          page: <Message>[_message(idA), _message(idB), _message(idC)],
          limit: 30,
        ),
        isTrue,
        reason:
            'one newer row where the server would have sent 15 is the newer '
            'side exhausted, not a page filled to its limit',
      );
      expect(
        aroundPageReachesLiveTail(
          anchorId: idB,
          page: <Message>[_message(idA), _message(idB), _message(idC)],
          limit: 2,
        ),
        isFalse,
        reason: 'the same page against a quota of 1 is a filled newer side',
      );
      expect(
        aroundPageReachesLiveTail(
          anchorId: idB,
          page: const <Message>[],
          limit: 30,
        ),
        isFalse,
        reason: 'an empty page has no newer side to read',
      );
      expect(
        aroundPageReachesLiveTail(
          anchorId: idB,
          page: <Message>[_message(idA), _message(idC)],
          limit: 30,
        ),
        isTrue,
        reason:
            'a deleted anchor still splits the page where the server split '
            'it: one newer row against a quota of 15 is the newer side '
            'exhausted (m16w)',
      );
      expect(
        aroundPageReachesLiveTail(
          anchorId: idB,
          page: <Message>[_message(idA), _message(idC), _message(idD)],
          limit: 4,
        ),
        isFalse,
        reason: 'and a missing anchor with a filled newer side is truncated',
      );
      expect(
        aroundPageReachesLiveTail(
          anchorId: idB,
          page: <Message>[_message(idA), _message(idB)],
          limit: 1,
        ),
        isFalse,
        reason: 'a limit that leaves no newer quota to fill proves nothing',
      );
    });

    test(
      'resolveJumpScrollTargetId prefers the exact target, else neighbour',
      () {
        expect(
          resolveJumpScrollTargetId(
            jumpTargetId: idB,
            messageIds: <String>[idA, idB, idC],
          ),
          idB,
        );
        expect(
          resolveJumpScrollTargetId(
            jumpTargetId: idB,
            messageIds: const <String>[],
          ),
          isNull,
          reason: 'empty window cannot resolve a neighbour',
        );
        expect(
          resolveJumpScrollTargetId(
            jumpTargetId: idC,
            messageIds: <String>[idA, idB, idD],
          ),
          idD,
        );
        expect(
          resolveJumpScrollTargetId(
            jumpTargetId: idA,
            messageIds: <String>[idB, idC, idD],
          ),
          idB,
        );
        expect(
          resolveJumpScrollTargetId(
            jumpTargetId: idD,
            messageIds: <String>[idA, idB, idC],
          ),
          idC,
        );
        expect(
          resolveJumpScrollTargetId(
            jumpTargetId: idB,
            messageIds: <String>[idA, idB, idC],
            jumpTargetOffset: 1,
          ),
          idC,
        );
      },
    );

    test(
      'jumpTargetWindowSettled waits for the page that carries the target',
      () {
        expect(
          jumpTargetWindowSettled(
            jumpTargetId: idC,
            messageIds: <String>[idA, idB, idD],
            hasMoreOlder: true,
            hasMoreNewer: true,
          ),
          isTrue,
        );
        expect(
          jumpTargetWindowSettled(
            jumpTargetId: idA,
            messageIds: <String>[idB, idC, idD],
            hasMoreOlder: true,
            hasMoreNewer: false,
          ),
          isFalse,
        );
        expect(
          jumpTargetWindowSettled(
            jumpTargetId: idD,
            messageIds: <String>[idA, idB, idC],
            hasMoreOlder: false,
            hasMoreNewer: true,
          ),
          isFalse,
        );
        expect(
          jumpTargetWindowSettled(
            jumpTargetId: idD,
            messageIds: <String>[idA, idB, idC],
            hasMoreOlder: false,
            hasMoreNewer: false,
          ),
          isTrue,
        );
        expect(
          jumpTargetWindowSettled(
            jumpTargetId: idB,
            messageIds: <String>[idA, idB, idC],
            hasMoreOlder: true,
            hasMoreNewer: true,
          ),
          isTrue,
          reason: 'the exact row is loaded',
        );
        expect(
          jumpTargetWindowSettled(
            jumpTargetId: idB,
            messageIds: const <String>[],
            hasMoreOlder: false,
            hasMoreNewer: false,
          ),
          isFalse,
          reason: 'an empty window has landed nothing',
        );
      },
    );

    test('m16e: the quota boundary decides, and it fails toward detached', () {
      const int limit = 30;
      const int expectedNewer = limit ~/ 2;
      final DateTime anchorTime = DateTime.utc(2026, 5, 11, 12);
      final String anchorId = _snowflakeForUtc(anchorTime);
      List<Message> pageWithNewer(int newerCount) => <Message>[
        _message(anchorId),
        for (var i = 1; i <= newerCount; i++)
          _message(_snowflakeForUtc(anchorTime.add(Duration(minutes: i)))),
      ];

      expect(
        aroundPageReachesLiveTail(
          anchorId: anchorId,
          page: pageWithNewer(expectedNewer - 1),
          limit: limit,
        ),
        isTrue,
        reason: 'one row short of the quota is the newer side exhausted',
      );
      expect(
        aroundPageReachesLiveTail(
          anchorId: anchorId,
          page: pageWithNewer(expectedNewer),
          limit: limit,
        ),
        isFalse,
        reason: 'a filled quota is a truncated page: fail toward detached',
      );
    });
  });

  group('visible window reconcile params', () {
    test('anchors around the middle server-backed row', () {
      final String idOlder = _snowflakeForUtc(DateTime.utc(2026, 5, 9, 12));
      final List<VisibleWindowReconcileParams> params =
          reconcileParamsListForVisibleWindow(
            window: [_message(idOlder), _message(idA), _message(idB)],
          );
      expect(params, hasLength(1));
      expect(params.single.aroundId, idA);
      expect(params.single.limit, greaterThanOrEqualTo(30));
    });

    test('returns nothing when the window has only local-only rows', () {
      expect(
        reconcileParamsListForVisibleWindow(
          window: [_message(idA, deliveryState: MessageDeliveryState.sending)],
        ),
        isEmpty,
      );
    });

    List<Message> serverAroundPage(
      List<Message> channel,
      VisibleWindowReconcileParams params, {
      Set<String> deleted = const <String>{},
    }) {
      final List<Message> visible = channel
          .where((Message message) => !deleted.contains(message.id))
          .toList();
      final int newerLimit = params.limit ~/ 2;
      final int olderLimit = params.limit - 1 - newerLimit;
      final List<Message> newer = visible
          .where((Message m) => compareSnowflakeIds(m.id, params.aroundId) > 0)
          .take(newerLimit)
          .toList();
      final List<Message> older = visible
          .where((Message m) => compareSnowflakeIds(m.id, params.aroundId) < 0)
          .toList();
      return <Message>[
        ...older.sublist((older.length - olderLimit).clamp(0, older.length)),
        ...visible.where((Message m) => m.id == params.aroundId),
        ...newer,
      ];
    }

    List<Message> channelMessages(int count) => <Message>[
      for (int i = 0; i < count; i++)
        _message(_snowflakeForUtc(DateTime.utc(2026, 5, 10, 0, i))),
    ];

    for (final int size in <int>[99, 100, 101, 150, 200, 300, 400]) {
      test('around pages cover every row of a $size-row window', () {
        final List<Message> channel = channelMessages(size + 200);
        final List<Message> window = channel.sublist(100, 100 + size);
        final List<VisibleWindowReconcileParams> params =
            reconcileParamsListForVisibleWindow(window: window);
        final Set<String> covered = <String>{
          for (final VisibleWindowReconcileParams p in params)
            ...serverAroundPage(channel, p).map((Message m) => m.id),
        };
        expect(window.where((Message m) => !covered.contains(m.id)), isEmpty);
      });

      test('reconcile keeps every row of a $size-row window', () {
        final List<Message> channel = channelMessages(size + 200);
        final List<Message> window = channel.sublist(100, 100 + size);
        final List<List<Message>> pages = <List<Message>>[
          for (final VisibleWindowReconcileParams p
              in reconcileParamsListForVisibleWindow(window: window))
            serverAroundPage(channel, p),
        ];
        final List<Message> actual = reconcileStaleDeletionsInLoadedWindow(
          current: window,
          networkPages: pages,
        );
        expect(
          actual.map((Message m) => m.id),
          window.map((Message m) => m.id),
        );
      });

      test('reconcile drops deletions anywhere in a $size-row window', () {
        final List<Message> channel = channelMessages(size + 200);
        final List<Message> window = channel.sublist(100, 100 + size);
        final Set<String> deleted = <String>{
          window.first.id,
          window[size ~/ 3].id,
          window[(size * 2) ~/ 3].id,
          window[size - 2].id,
        };
        final List<List<Message>> pages = <List<Message>>[
          for (final VisibleWindowReconcileParams p
              in reconcileParamsListForVisibleWindow(window: window))
            serverAroundPage(channel, p, deleted: deleted),
        ];
        final List<Message> actual = reconcileStaleDeletionsInLoadedWindow(
          current: window,
          networkPages: pages,
        );
        expect(
          actual.map((Message m) => m.id),
          window
              .where((Message m) => !deleted.contains(m.id))
              .map((Message m) => m.id),
        );
      });
    }

    test('rows between two non-contiguous pages are kept', () {
      final List<Message> window = channelMessages(200);
      final List<Message> actual = reconcileStaleDeletionsInLoadedWindow(
        current: window,
        networkPages: <List<Message>>[
          window.sublist(0, 50),
          window.sublist(150),
        ],
      );
      expect(actual, hasLength(200));
    });

    test('reconcile fills a hole inside the loaded window', () {
      final List<Message> channel = channelMessages(120);
      final List<Message> holed = <Message>[
        ...channel.sublist(0, 40),
        ...channel.sublist(80),
      ];
      final List<Message> actual = reconcileStaleDeletionsInLoadedWindow(
        current: holed,
        networkPages: <List<Message>>[channel.sublist(30, 90)],
      );
      expect(actual.map((Message m) => m.id), channel.map((Message m) => m.id));
    });

    test('reconcile never adds rows outside the loaded window', () {
      final List<Message> channel = channelMessages(120);
      final List<Message> window = channel.sublist(40, 80);
      final List<Message> actual = reconcileStaleDeletionsInLoadedWindow(
        current: window,
        networkPages: <List<Message>>[channel],
      );
      expect(actual.map((Message m) => m.id), window.map((Message m) => m.id));
    });
  });

  group('mergeMessagesSorted referential reuse', () {
    test('keeps the existing instance when render-equivalent', () {
      final Message existing = _message(idB);
      final Message incoming = _message(idB);
      final List<Message> merged = mergeMessagesSorted([existing], [incoming]);
      expect(identical(merged.single, existing), isTrue);
    });

    test('replaces with incoming when content changed', () {
      final Message existing = _message(idB, content: 'old');
      final Message incoming = _message(idB, content: 'new');
      final List<Message> merged = mergeMessagesSorted([existing], [incoming]);
      expect(identical(merged.single, incoming), isTrue);
    });

    test('reuses when attachments are identical', () {
      final Message existing = _message(
        idB,
        attachments: const [
          Attachment(id: 'a1', filename: 'f.png', url: 'https://x/f.png'),
        ],
      );
      final Message incoming = _message(
        idB,
        attachments: const [
          Attachment(id: 'a1', filename: 'f.png', url: 'https://x/f.png'),
        ],
      );
      final List<Message> merged = mergeMessagesSorted([existing], [incoming]);
      expect(identical(merged.single, existing), isTrue);
    });

    test('replaces when attachments differ', () {
      final Message existing = _message(
        idB,
        attachments: const [
          Attachment(id: 'a1', filename: 'f.png', url: 'https://x/f.png'),
        ],
      );
      final Message incoming = _message(
        idB,
        attachments: const [
          Attachment(id: 'a2', filename: 'g.png', url: 'https://x/g.png'),
        ],
      );
      final List<Message> merged = mergeMessagesSorted([existing], [incoming]);
      expect(identical(merged.single, incoming), isTrue);
    });
  });

  group('scale', () {
    List<Message> window0(int count) => <Message>[
      for (int i = 0; i < count; i++)
        _message(_snowflakeForUtc(DateTime.utc(2026, 5, 10, 0, i))),
    ];

    test('mergeMessagesSorted keeps ordering for 1k messages', () {
      final List<Message> current = window0(1000);
      final List<Message> incoming = window0(1000);
      final List<Message> merged = mergeMessagesSorted(current, incoming);
      expect(merged.length, 1000);
      for (int i = 1; i < merged.length; i++) {
        expect(
          compareSnowflakeIds(merged[i - 1].id, merged[i].id),
          lessThan(0),
        );
      }
    });

    test('reconcileStaleDeletionsInLoadedWindow handles 5k window', () {
      final List<Message> window = window0(5000);
      final String deletedId = window[2500].id;
      final List<Message> networkPage = window
          .where((Message message) => message.id != deletedId)
          .toList();
      final List<Message> actual = reconcileStaleDeletionsInLoadedWindow(
        current: window,
        networkPages: [networkPage],
      );
      expect(actual.length, 4999);
      expect(actual.any((Message message) => message.id == deletedId), isFalse);
    });

    test('networkPageStaleLocalIds handles large local sets', () {
      final List<Message> window = window0(2000);
      final String deletedId = window[100].id;
      final List<Message> networkPage = window
          .where((Message message) => message.id != deletedId)
          .toList();
      final List<String> stale = networkPageStaleLocalIds(
        localMessageIds: window.map((Message message) => message.id),
        networkPage: networkPage,
      );
      expect(stale, [deletedId]);
    });
  });
}
