import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Message;
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/chat/domain/pane_role.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/local_sends.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/providers/panes/role_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/input/providers/composer_focus_coordinator_provider.dart';
import 'package:fluxer_app/features/input/providers/message_keyboard_navigation_provider.dart';

import '../../../../helpers/chat_view_model_pagination_test_harness.dart';
import '../../../../helpers/open_test_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FluxerDatabase db;
  late ProviderContainer root;

  setUp(() {
    db = openTestDatabase();
    root = paginationContainer(
      db,
      PaginatingAdapter(
        messagesByChannel: <String, List<Map<String, Object?>>>{},
      ),
    );
    addTearDown(() async {
      root.dispose();
      await db.close();
    });
  });

  ChatPanes panes() => root.read(chatPanesProvider.notifier);

  test('no side container exists until one is asked for', () {
    root.read(chatPanesProvider);
    expect(panes().sideIfCreated, isNull);
    expect(panes().all, <ProviderContainer>[root]);
  });

  test('the side container follows the shown channel and guild', () {
    final ProviderContainer side = panes().side;
    expect(side.read(chatPaneRoleProvider), ChatPaneRole.side);
    expect(root.read(chatPaneRoleProvider), ChatPaneRole.main);
    expect(side.read(activeChannelIdProvider), isNull);

    panes().showSide(channelId: 'channel-2', guildId: 'guild-2');

    expect(side.read(activeChannelIdProvider), 'channel-2');
    expect(side.read(activeGuildIdProvider), 'guild-2');
    expect(side.read(contextualGuildIdProvider), 'guild-2');
    expect(root.read(activeChannelIdProvider), isNull);
  });

  test('chat state is separate and the rest is shared', () async {
    final ProviderContainer side = panes().side;
    expect(
      identical(
        side.read(chatViewModelProvider.notifier),
        root.read(chatViewModelProvider.notifier),
      ),
      isFalse,
    );
    expect(
      identical(
        side.read(composerFocusCoordinatorProvider),
        root.read(composerFocusCoordinatorProvider),
      ),
      isFalse,
    );
    expect(
      identical(
        side.read(messageKeyboardNavigationProvider),
        root.read(messageKeyboardNavigationProvider),
      ),
      isFalse,
    );
    side.read(expressionPanelProvider.notifier).open();
    expect(side.read(expressionPanelProvider), isTrue);
    expect(root.read(expressionPanelProvider), isFalse);
    expect(
      identical(side.read(localSendsProvider), root.read(localSendsProvider)),
      isTrue,
    );
    expect(
      identical(
        side.read(chatPanesProvider.notifier),
        root.read(chatPanesProvider.notifier),
      ),
      isTrue,
    );
    await paginationFlushAsync();
  });

  test('knows which side shows a channel', () {
    final ChatPanes chatPanes = panes()
      ..showSide(channelId: 'channel-2', guildId: null);

    expect(chatPanes.isOnScreen('channel-2'), isTrue);
    expect(chatPanes.isOnScreen('channel-3'), isFalse);
    expect(chatPanes.showing('channel-2'), same(chatPanes.side));
    expect(chatPanes.showing('channel-3'), isNull);
    expect(chatPanes.chatFor('channel-3'), same(root));
    expect(chatPanes.onScreenChannelIds, <String>['channel-2']);
  });

  test('nothing is on screen while the account is in the background', () {
    final ChatPanes chatPanes = panes()
      ..showSide(channelId: 'channel-2', guildId: null);
    root.read(sessionVisibilityProvider.notifier).show(SessionVisibility.warm);

    expect(chatPanes.isOnScreen('channel-2'), isFalse);
    expect(chatPanes.onScreenOrNull('channel-2'), isNull);
    expect(chatPanes.onScreenChannelIds, isEmpty);
    expect(chatPanes.showing('channel-2'), same(chatPanes.side));

    root
        .read(sessionVisibilityProvider.notifier)
        .show(SessionVisibility.active);
    expect(chatPanes.isOnScreen('channel-2'), isTrue);
  });

  test('focus moves only to a shown side', () {
    final ChatPanes chatPanes = panes()..focus(ChatPaneRole.side);
    expect(chatPanes.focused, same(root));

    chatPanes.showSide(channelId: 'channel-2', guildId: null);
    expect(chatPanes.focused, same(chatPanes.side));

    chatPanes.hideSide();
    expect(root.read(chatPanesProvider).focus, ChatPaneRole.main);
    expect(chatPanes.focused, same(root));
    expect(chatPanes.isOnScreen('channel-2'), isFalse);
  });

  test('a hidden main side is not on screen', () {
    final ChatPanes chatPanes = panes()..setMainHidden(hidden: true);
    expect(root.read(chatPanesProvider).mainHidden, isTrue);
    chatPanes.hideSide();
    expect(root.read(chatPanesProvider).mainHidden, isTrue);
  });

  test('disposing the account disposes the side container', () {
    final ProviderContainer side = panes().side;
    root.dispose();
    expect(() => side.read(chatPaneRoleProvider), throwsA(anything));
  });
}
