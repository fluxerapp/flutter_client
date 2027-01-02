import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show ChannelsCompanion, FluxerDatabase;
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/chat/data/channel_pins_repository.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/channel_details_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_preview_tile.dart';
import 'package:fluxer_app/features/chat/providers/channel/details_providers.dart';
import 'package:fluxer_app/features/chat/providers/channel/pins_open_request_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/members/providers/member_list_subscription_provider.dart';
import 'package:fluxer_app/features/search/domain/query.dart';
import 'package:fluxer_app/features/search/domain/result_entry.dart';
import 'package:fluxer_app/features/search/domain/results_state.dart';
import 'package:fluxer_app/features/search/presentation/pages/mobile_page.dart';
import 'package:fluxer_app/features/search/providers/results_provider.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/channel_chat_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/channel_chat_surface.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/chat_actions.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../helpers/instance_runtime_config_override.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/stream_view_harness.dart';
import '../../../../helpers/test_l10n.dart';

const String _otherChannel = 'text-1';
const String _messageId = '1000000000000000000';

Message _message(String channelId, String content) => Message(
  id: _messageId,
  channelId: channelId,
  authorId: '1000000000000000009',
  authorName: 'Mira',
  content: content,
  timestamp: DateTime.utc(2024),
);

class _Chat extends ChatViewModel {
  final List<String> jumps = <String>[];

  @override
  ChatViewState build() => ChatViewState.empty.copyWith(
    channelId: kCallChannel,
    isLoading: false,
    hasMoreMessages: false,
  );

  @override
  Future<void> switchChannel(
    String channelId, {
    String? targetMessageId,
    bool loadMessages = true,
  }) async {}

  @override
  Future<void> goToRepliedMessage({
    required String channelId,
    required String messageId,
  }) async => jumps.add('$channelId/$messageId');
}

class _Pins extends ChannelPins {
  @override
  Future<ChannelPinsState> build(String channelId) async => ChannelPinsState(
    items: <PinnedMessageEntry>[
      PinnedMessageEntry(
        message: _message(channelId, 'pinned there'),
        pinnedAt: DateTime.utc(2024),
      ),
    ],
    hasMore: false,
  );
}

class _Search extends SearchResults {
  _Search(this.resultChannel);

  final String resultChannel;

  @override
  SearchResultsState build(String channelId, String? guildId) =>
      SearchResultsState(
        query: MessageSearchQuery(
          channelId: channelId,
          guildId: guildId,
          rawQuery: 'hello',
        ),
        hasSearched: true,
        total: 1,
        results: <MessageSearchResultEntry>[
          MessageSearchResultEntry(
            guildId: guildId,
            message: _message(resultChannel, 'hello there'),
          ),
        ],
      );
}

void main() {
  Finder button(String label) => find.bySemanticsLabel(label).hitTestable();

  late GoRouter router;
  late _Chat chat;

  Future<CallPage> pump(
    WidgetTester tester, {
    Size size = kPhone,
    double keyboard = 0,
    double textScale = 1,
    TextDirection? direction,
    bool unreadPins = false,
    bool gated = false,
    String resultChannel = kCallChannel,
    bool openSheet = true,
  }) async {
    final FluxerDatabase database = openTestDatabase();
    await database.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: _otherChannel,
        guildId: kCallGuild,
        name: 'general',
        type: const Value<int>(0),
      ),
    );
    router = GoRouter(
      routes: <RouteBase>[
        GoRoute(path: '/', builder: (_, _) => const SizedBox.shrink()),
        GoRoute(
          path: '/channels/:guildId/:channelId/:messageId',
          builder: (_, _) => const SizedBox.shrink(),
        ),
      ],
    );
    addTearDown(router.dispose);
    chat = _Chat();
    late BuildContext host;
    final CallPage page = await pumpCallPage(
      tester,
      size: size,
      chat: true,
      keyboard: keyboard,
      textScale: textScale,
      direction: direction,
      database: database,
      gated: gated,
      body: openSheet
          ? Builder(
              builder: (BuildContext context) {
                host = context;
                return const SizedBox.expand();
              },
            )
          : null,
      overrides: <Override>[
        instanceRuntimeConfigOverride(),
        fluxerRouterProvider.overrideWithValue(router),
        activeChannelIdProvider.overrideWithValue(kCallChannel),
        chatViewModelProvider.overrideWith(() => chat),
        channelUnreadProvider(kCallChannel).overrideWith(
          (Ref ref) =>
              Stream<UnreadState>.value(UnreadState(hasUnreadPins: unreadPins)),
        ),
        channelPinsProvider(kCallChannel).overrideWith(_Pins.new),
        searchResultsProvider(
          kCallChannel,
          kCallGuild,
        ).overrideWith(() => _Search(resultChannel)),
        memberListDetailsSubscriptionProvider(
          kCallGuild,
          kCallChannel,
          true,
        ).overrideWith((Ref ref) {}),
      ],
    );
    page.container.read(gatewayReadyProvider.notifier).setReady();
    if (openSheet) {
      unawaited(
        showVoiceChannelChatSheet(
          host,
          channelId: kCallChannel,
          channelName: kCallChannelInfo.name,
        ),
      );
      await page.settle();
    }
    return page;
  }

  Future<void> openStreamChat(CallPage page) async {
    await page.tester.tap(find.text(testL10n.voiceWatchStream).first);
    await page.settle();
    page.container.read(voiceCallOverlayProvider.notifier).reveal();
    await page.settle();
    await page.tester.tap(button(testL10n.voiceTextChatShow));
    await page.settle();
  }

  testWidgets('a pin opens from the chat sheet and jumps inside it', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pump(tester);
    await tester.tap(button(testL10n.channelHeaderPinnedMessages));
    await page.settle();
    expect(find.byType(ChannelDetailsSheet), findsOne);

    await tester.tap(find.byType(MessagePreviewTile));
    await page.settle();
    expect(find.byType(ChannelDetailsSheet), findsNothing);
    expect(find.byType(VoiceChannelChatSurface), findsOne);
    expect(chat.jumps, <String>['$kCallChannel/$_messageId']);
    expect(
      page.container
          .read(channelJumpTargetLedgerProvider)
          .latestIntentByChannel,
      isEmpty,
    );
    await page.end();
  });

  testWidgets('a search result in this channel jumps inside the sheet', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pump(tester);
    await tester.tap(button(testL10n.channelDetailsSearchHint));
    await page.settle();
    expect(find.byType(ChannelSearchPage), findsOne);

    await tester.tap(find.byType(MessagePreviewTile).first);
    await page.settle();
    expect(find.byType(ChannelSearchPage), findsNothing);
    expect(find.byType(VoiceChannelChatSurface), findsOne);
    expect(chat.jumps, <String>['$kCallChannel/$_messageId']);
    await page.end();
  });

  testWidgets('a search result elsewhere closes the chat and goes there', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pump(tester, resultChannel: _otherChannel);
    await tester.tap(button(testL10n.channelDetailsSearchHint));
    await page.settle();
    await tester.tap(find.byType(MessagePreviewTile).first);
    await page.settle();
    expect(find.byType(VoiceChannelChatSurface), findsNothing);
    expect(chat.jumps, isEmpty);
    expect(
      router.routeInformationProvider.value.uri.path,
      '/channels/$kCallGuild/$_otherChannel/$_messageId',
    );
    await page.end();
  });

  testWidgets('closing pins without picking keeps the chat where it was', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pump(tester);
    await tester.tap(button(testL10n.channelHeaderPinnedMessages));
    await page.settle();
    await tester.binding.handlePopRoute();
    await page.settle();
    expect(find.byType(ChannelDetailsSheet), findsNothing);
    expect(find.byType(VoiceChannelChatSurface), findsOne);
    expect(chat.jumps, isEmpty);
    await page.end();
  });

  for (final (String device, Size size) in <(String, Size)>[
    ('phone', kPhone),
    ('tablet', kTablet),
  ]) {
    testWidgets('the pinned message notice opens pins over a $device chat', (
      WidgetTester tester,
    ) async {
      final CallPage page = await pump(tester, size: size);
      page.container.read(channelPinsOpenRequestProvider.notifier).open();
      await page.settle();
      expect(find.byType(ChannelDetailsSheet), findsOne);
      await page.end();
    });
  }

  testWidgets('the pinned message notice works while typing beside a stream', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pump(tester, openSheet: false);
    await openStreamChat(page);
    await page.setKeyboard(300);
    expect(button(testL10n.channelHeaderPinnedMessages), findsNothing);
    page.container.read(channelPinsOpenRequestProvider.notifier).open();
    await page.settle();
    expect(find.byType(ChannelDetailsSheet), findsOne);
    await page.end();
  });

  testWidgets('unread pins are announced', (WidgetTester tester) async {
    final CallPage page = await pump(tester, unreadPins: true);
    expect(button(testL10n.channelHeaderPinnedMessagesUnread), findsOne);
    expect(button(testL10n.channelHeaderPinnedMessages), findsNothing);
    await page.end();
  });

  testWidgets('both actions stay away behind the mature content gate', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pump(tester, gated: true);
    expect(button(testL10n.channelHeaderPinnedMessages), findsNothing);
    expect(button(testL10n.channelDetailsSearchHint), findsNothing);
    await page.end();
  });

  for (final TextDirection direction in TextDirection.values) {
    testWidgets('the actions are labelled touch targets in ${direction.name}', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      final CallPage page = await pump(
        tester,
        textScale: 3,
        direction: direction,
      );
      for (final Element element
          in find
              .descendant(
                of: find.byType(VoiceChatActions),
                matching: find.byType(InkWell),
              )
              .evaluate()) {
        expect(element.size!.shortestSide, greaterThanOrEqualTo(44));
      }
      expect(
        tester.getSemantics(
          find.bySemanticsLabel(testL10n.channelDetailsSearchHint),
        ),
        isSemantics(isButton: true, hasTapAction: true),
      );
      expect(tester.takeException(), isNull);
      semantics.dispose();
      await page.end();
    });
  }

  testWidgets('chat beside a stream offers the same actions', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pump(tester, openSheet: false);
    await openStreamChat(page);
    await tester.tap(button(testL10n.channelDetailsSearchHint));
    await page.settle();
    expect(find.byType(ChannelSearchPage), findsOne);
    await tester.tap(find.byType(MessagePreviewTile).first);
    await page.settle();
    expect(find.byType(VoiceChannelChatSurface), findsOne);
    expect(chat.jumps, <String>['$kCallChannel/$_messageId']);
    await page.end();
  });

  testWidgets('a search from the stream survives the keyboard it opens', (
    WidgetTester tester,
  ) async {
    final CallPage page = await pump(tester, openSheet: false);
    await openStreamChat(page);
    final Element actions = tester.element(find.byType(VoiceChatActions));
    await page.setKeyboard(300);
    expect(button(testL10n.channelDetailsSearchHint), findsNothing);
    expect(actions.mounted, isTrue);
    await page.setKeyboard(0);
    expect(button(testL10n.channelDetailsSearchHint), findsOne);
    await page.end();
  });
}
