import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Message;
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/pane_role.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/local_sends.dart';
import 'package:fluxer_app/features/chat/providers/core/shared_drafts.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/providers/panes/role_provider.dart';

import '../../../../helpers/chat_view_model_pagination_test_harness.dart';
import '../../../../helpers/open_test_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FluxerDatabase db;
  late ProviderContainer root;
  late ProviderContainer side;

  setUp(() async {
    db = openTestDatabase();
    for (final String id in <String>['channel-1', 'channel-2']) {
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(id: id, guildId: '', name: id),
      );
    }
    root = paginationContainer(
      db,
      PaginatingAdapter(
        messagesByChannel: <String, List<Map<String, Object?>>>{
          'channel-1': paginationChannelMessages('channel-1', 3),
          'channel-2': paginationChannelMessages('channel-2', 3, baseIndex: 10),
        },
      ),
    );
    side = root.read(chatPanesProvider.notifier).side;
    addTearDown(() async {
      root.dispose();
      await db.close();
    });
  });

  Message localSend(String channelId, MessageDeliveryState state) => Message(
    id: 'nonce-1',
    channelId: channelId,
    authorId: 'me',
    authorName: 'me',
    content: 'hello',
    timestamp: DateTime.utc(2026, 6, 16, 12),
    clientNonce: 'nonce-1',
    deliveryState: state,
  );

  test(
    'the side pane has its own view model and shares pending sends',
    () async {
      side.read(chatViewModelProvider);
      root.read(chatViewModelProvider);
      await paginationFlushAsync();
      expect(
        identical(
          side.read(chatViewModelProvider.notifier),
          root.read(chatViewModelProvider.notifier),
        ),
        isFalse,
      );
      expect(
        identical(side.read(localSendsProvider), root.read(localSendsProvider)),
        isTrue,
      );
      expect(
        identical(
          side.read(sharedDraftsProvider),
          root.read(sharedDraftsProvider),
        ),
        isTrue,
      );
    },
  );

  test('a send that fails elsewhere shows as failed on the side', () async {
    await side.read(chatViewModelProvider.notifier).switchChannel('channel-2');
    await paginationFlushAsync();
    final ChatViewModel chat = side.read(chatViewModelProvider.notifier);
    expect(
      chat.insertLocalMessage(
        localSend('channel-2', MessageDeliveryState.sending),
      ),
      isTrue,
    );

    side
        .read(localSendsProvider)
        .announceChanged(
          Object(),
          localSend('channel-2', MessageDeliveryState.failed),
        );

    final Message shown = side
        .read(chatViewModelProvider)
        .messages
        .firstWhere((Message message) => message.id == 'nonce-1');
    expect(shown.hasFailed, isTrue);
  });

  test('a send discarded elsewhere leaves the side', () async {
    await side.read(chatViewModelProvider.notifier).switchChannel('channel-2');
    await paginationFlushAsync();
    side
        .read(chatViewModelProvider.notifier)
        .insertLocalMessage(
          localSend('channel-2', MessageDeliveryState.sending),
        );

    side
        .read(localSendsProvider)
        .announceDiscarded(
          Object(),
          localSend('channel-2', MessageDeliveryState.sending),
        );

    expect(
      side
          .read(chatViewModelProvider)
          .messages
          .any((Message message) => message.id == 'nonce-1'),
      isFalse,
    );
  });

  test('leaving saves the draft at once and clears the channel', () async {
    final ChatViewModel chat = side.read(chatViewModelProvider.notifier);
    await chat.switchChannel('channel-2');
    await paginationFlushAsync();
    chat.updateMessageText('half a thought');

    await chat.leave();

    expect(side.read(chatViewModelProvider).channelId, isEmpty);
    expect(
      (await db.composerDraftDao.getDraft('channel-2'))?.content,
      'half a thought',
    );
    expect(
      root.read(sharedDraftsProvider).memo['channel-2']?.text,
      'half a thought',
    );
  });

  test('closing the right side saves its draft and empties it', () async {
    final ChatPanes panes = root.read(chatPanesProvider.notifier)
      ..showSide(channelId: 'channel-2', guildId: null);
    final ChatViewModel chat = side.read(chatViewModelProvider.notifier);
    await chat.switchChannel('channel-2');
    await paginationFlushAsync();
    chat.updateMessageText('keep me');

    panes.hideSide();
    await paginationFlushAsync();

    expect(side.read(chatViewModelProvider).channelId, isEmpty);
    expect(
      (await db.composerDraftDao.getDraft('channel-2'))?.content,
      'keep me',
    );
    expect(side.read(chatPaneRoleProvider), ChatPaneRole.side);
  });

  test('closing a right side that never opened a chat creates nothing', () {
    root.read(chatPanesProvider.notifier)
      ..showSide(channelId: 'channel-2', guildId: null)
      ..hideSide();
    expect(side.read(chatViewModelProvider.exists), isFalse);
  });

  group('LocalSends', () {
    test('announces to every peer but the sender', () {
      final LocalSends sends = LocalSends();
      final Object first = Object();
      final Object second = Object();
      final List<String> seen = <String>[];
      LocalSendPeer peer(String name) => LocalSendPeer(
        changed: (_) => seen.add('$name changed'),
        discarded: (_) => seen.add('$name discarded'),
        holds: (String channelId) => name == 'second' && channelId == 'c',
        flush: () {},
      );
      sends
        ..addPeer(first, peer('first'))
        ..addPeer(second, peer('second'))
        ..announceChanged(first, localSend('c', MessageDeliveryState.failed))
        ..announceDiscarded(
          second,
          localSend('c', MessageDeliveryState.sending),
        );

      expect(seen, <String>['second changed', 'first discarded']);
      expect(sends.heldElsewhere(first, 'c'), isTrue);
      expect(sends.heldElsewhere(second, 'c'), isFalse);
    });

    test('a removed peer hears nothing', () {
      final LocalSends sends = LocalSends();
      int calls = 0;
      sends.addPeer(
        Object(),
        LocalSendPeer(
          changed: (_) => calls++,
          discarded: (_) => calls++,
          holds: (_) => true,
          flush: () => calls++,
        ),
      )();
      sends.announceChanged(
        Object(),
        localSend('c', MessageDeliveryState.failed),
      );
      expect(calls, 0);
    });

    test('resets once per signed in user', () {
      final LocalSends sends = LocalSends()
        ..restoredFor = 'me'
        ..localSends['n'] = localSend('c', MessageDeliveryState.failed)
        ..resetFor('me');
      expect(sends.localSends, isNotEmpty);
      sends.resetFor('other');
      expect(sends.localSends, isEmpty);
      expect(sends.restoredFor, isNull);
    });
  });
}
