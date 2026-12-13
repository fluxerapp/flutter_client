import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/feed.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/loading_cards.dart';
import 'package:fluxer_app/features/bookmarks/providers/bookmark_items_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/export.dart' as sdk;

import '../../../../../helpers/rendered_text_test_helpers.dart';
import '../../../../../helpers/test_l10n.dart';
import '../../../bookmark_fixtures.dart';
import '../bookmarks_harness.dart';

const String _plantsText = 'Remember to water the plants on Friday';
const String _notesText = 'Meetup notes are attached';

List<BookmarkItem> _items() => <BookmarkItem>[
  bookmarkFixture(id: '1500000000000000009'),
  bookmarkFixture(
    id: '1500000000000000008',
    messageId: '1300000000000000008',
    content: _notesText,
    attachments: <Map<String, Object?>>[bookmarkFileJson()],
  ),
];

class _PendingApi extends FakeBookmarksApi {
  @override
  Future<sdk.AnyFavoriteItemListResponse> listFavoriteItems({
    String? cursor,
    int? limit,
    String? kind,
  }) => Completer<sdk.AnyFavoriteItemListResponse>().future;
}

class _FailingMoreApi extends FakeBookmarksApi {
  _FailingMoreApi({super.pages});

  @override
  Future<sdk.AnyFavoriteItemListResponse> listFavoriteItems({
    String? cursor,
    int? limit,
    String? kind,
  }) {
    if (cursor != null) {
      listCalls++;
      throw DioException(requestOptions: RequestOptions());
    }
    return super.listFavoriteItems(cursor: cursor, limit: limit, kind: kind);
  }
}

List<List<BookmarkItem>> _shortPages() => <List<BookmarkItem>>[
  <BookmarkItem>[bookmarkFixture(id: '1500000000000000009')],
  <BookmarkItem>[
    bookmarkFixture(
      id: '1500000000000000002',
      messageId: '1300000000000000002',
      content: 'Second page entry',
    ),
  ],
];

ProviderContainer _container(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(BookmarksList)));

void main() {
  testWidgets('shows skeleton cards while the first page loads', (
    WidgetTester tester,
  ) async {
    await pumpBookmarksList(tester, api: _PendingApi());

    expect(find.byType(BookmarksLoadingCards), findsOneWidget);
    expect(find.text(testL10n.bookmarksSearchPlaceholder), findsOneWidget);
    await disposeBookmarks(tester);
  });

  testWidgets('shows the empty state without a toolbar', (
    WidgetTester tester,
  ) async {
    await pumpBookmarksList(
      tester,
      api: FakeBookmarksApi(pages: <List<BookmarkItem>>[<BookmarkItem>[]]),
    );

    expect(find.text(testL10n.bookmarksEmptyTitle), findsOneWidget);
    expect(find.text(testL10n.savedMessagesEmptyBody), findsOneWidget);
    expect(find.text(testL10n.bookmarksSearchPlaceholder), findsNothing);
    await disposeBookmarks(tester);
  });

  testWidgets('a failed load offers Try again and recovers', (
    WidgetTester tester,
  ) async {
    final FakeBookmarksApi api = FakeBookmarksApi(
      pages: <List<BookmarkItem>>[_items()],
    )..failList = true;
    await pumpBookmarksList(tester, api: api);

    expect(find.text(testL10n.bookmarksLoadFailed), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsCheckConnection), findsOneWidget);

    api.failList = false;
    await tester.tap(find.text(testL10n.favoriteItemsTryAgain));
    await settleBookmarks(tester);

    expect(api.listCalls, 2);
    expect(find.text(testL10n.bookmarksLoadFailed), findsNothing);
    expect(findRenderedTextContaining(_plantsText), findsOneWidget);
    await disposeBookmarks(tester);
  });

  testWidgets('lists bookmarks under their origin and ends with a footer', (
    WidgetTester tester,
  ) async {
    await pumpBookmarksList(
      tester,
      api: FakeBookmarksApi(pages: <List<BookmarkItem>>[_items()]),
    );

    expect(findRenderedTextContaining(_plantsText), findsOneWidget);
    expect(findRenderedTextContaining(_notesText), findsOneWidget);
    expect(find.text('general'), findsOneWidget);
    expect(find.text('Plant Club'), findsOneWidget);
    expect(find.text(testL10n.bookmarksEndTitle), findsOneWidget);
    expect(find.text(testL10n.bookmarksEndText), findsOneWidget);
    await disposeBookmarks(tester);
  });

  testWidgets('the origin name jumps to the first bookmark of its group', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final List<BookmarkItem> jumps = await pumpBookmarksList(
      tester,
      api: FakeBookmarksApi(pages: <List<BookmarkItem>>[_items()]),
    );

    expect(
      find.bySemanticsLabel(
        RegExp('^${RegExp.escape(testL10n.bookmarksJumpTo('general'))}'),
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('general'));
    await tester.pump();

    expect(jumps.map((BookmarkItem item) => item.id), <String>[
      '1500000000000000009',
    ]);
    semantics.dispose();
    await disposeBookmarks(tester);
  });

  testWidgets('loads the next page when scrolled near the end', (
    WidgetTester tester,
  ) async {
    final FakeBookmarksApi api = FakeBookmarksApi(
      pages: <List<BookmarkItem>>[
        <BookmarkItem>[
          for (int i = 0; i < 40; i++)
            bookmarkFixture(
              id: '15000000000000001${i.toString().padLeft(2, '0')}',
              messageId: '13000000000000001${i.toString().padLeft(2, '0')}',
              content: 'Page one entry $i',
            ),
        ],
        <BookmarkItem>[
          bookmarkFixture(
            id: '1500000000000000001',
            content: 'Second page entry',
          ),
        ],
      ],
    );
    await pumpBookmarksList(tester, api: api);

    expect(find.text(testL10n.bookmarksEndTitle), findsNothing);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -2400));
    await settleBookmarks(tester);

    expect(api.listCalls, 2);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -2400));
    await settleBookmarks(tester);
    expect(findRenderedTextContaining('Second page entry'), findsOneWidget);
    expect(find.text(testL10n.bookmarksEndTitle), findsOneWidget);
    await disposeBookmarks(tester);
  });

  testWidgets('loads the next page when the first does not fill the view', (
    WidgetTester tester,
  ) async {
    final FakeBookmarksApi api = FakeBookmarksApi(pages: _shortPages());
    await pumpBookmarksList(tester, api: api);
    await settleBookmarks(tester);

    expect(api.listCalls, 2);
    expect(findRenderedTextContaining('Second page entry'), findsOneWidget);
    expect(find.text(testL10n.bookmarksEndTitle), findsOneWidget);
    await disposeBookmarks(tester);
  });

  testWidgets('a failed next page is not retried until the list scrolls', (
    WidgetTester tester,
  ) async {
    final _FailingMoreApi api = _FailingMoreApi(pages: _shortPages());
    await pumpBookmarksList(tester, api: api);
    await settleBookmarks(tester);
    await settleBookmarks(tester);

    expect(api.listCalls, 2);
    await disposeBookmarks(tester);
  });

  testWidgets('search shows results and the partial footer', (
    WidgetTester tester,
  ) async {
    final FakeBookmarksApi api = FakeBookmarksApi(
      pages: <List<BookmarkItem>>[_items()],
      searchResults: <BookmarkItem>[_items().last],
      searchPartial: true,
    );
    await pumpBookmarksList(tester, api: api);

    await tester.enterText(find.byType(TextField).first, 'notes');
    await settleBookmarks(tester);

    expect(api.searches, <String>['notes']);
    expect(findRenderedTextContaining(_notesText), findsOneWidget);
    expect(findRenderedTextContaining(_plantsText), findsNothing);
    expect(find.text(testL10n.bookmarksPartialSearch), findsOneWidget);
    expect(find.text(testL10n.bookmarksEndTitle), findsNothing);
    await disposeBookmarks(tester);
  });

  testWidgets('a search with no matches says so', (WidgetTester tester) async {
    await pumpBookmarksList(
      tester,
      api: FakeBookmarksApi(pages: <List<BookmarkItem>>[_items()]),
    );

    await tester.enterText(find.byType(TextField).first, 'zebra');
    await settleBookmarks(tester);

    expect(find.text(testL10n.favoriteItemsNoResults), findsOneWidget);
    expect(find.text(testL10n.favoriteItemsTryAnotherWord), findsOneWidget);
    expect(find.text(testL10n.bookmarksSearchPlaceholder), findsOneWidget);
    await disposeBookmarks(tester);
  });

  testWidgets('the files filter keeps only bookmarks with attachments', (
    WidgetTester tester,
  ) async {
    await pumpBookmarksList(
      tester,
      api: FakeBookmarksApi(pages: <List<BookmarkItem>>[_items()]),
    );
    final SemanticsHandle semantics = tester.ensureSemantics();

    await tester.tap(find.byIcon(PhosphorIconsBold.paperclip));
    await settleBookmarks(tester);

    expect(findRenderedTextContaining(_plantsText), findsNothing);
    expect(findRenderedTextContaining(_notesText), findsOneWidget);
    expect(
      tester.getSemantics(
        find.bySemanticsLabel(testL10n.bookmarksOnlyWithFiles),
      ),
      isSemantics(
        label: testL10n.bookmarksOnlyWithFiles,
        isButton: true,
        hasToggledState: true,
        isToggled: true,
        hasTapAction: true,
      ),
    );
    semantics.dispose();
    await disposeBookmarks(tester);
  });

  testWidgets('closing the list clears the search', (
    WidgetTester tester,
  ) async {
    stubBookmarkImageCache();
    tester.view.physicalSize = kBookmarksDesktopSize;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final ValueNotifier<bool> visible = ValueNotifier<bool>(true);
    addTearDown(visible.dispose);
    await tester.pumpWidget(
      bookmarksTestApp(
        api: FakeBookmarksApi(pages: <List<BookmarkItem>>[_items()]),
        child: ValueListenableBuilder<bool>(
          valueListenable: visible,
          builder: (BuildContext context, bool show, Widget? _) => show
              ? BookmarksList(mobile: false, onJump: (_) {})
              : const SizedBox.shrink(),
        ),
      ),
    );
    await settleBookmarks(tester);
    final ProviderContainer container = _container(tester);
    await tester.enterText(find.byType(TextField).first, 'notes');
    await settleBookmarks(tester);
    expect(container.read(bookmarkItemsProvider).query, 'notes');

    visible.value = false;
    await settleBookmarks(tester);

    expect(container.read(bookmarkItemsProvider).query, isEmpty);
    expect(container.read(bookmarkItemsProvider).results, isNull);
    await disposeBookmarks(tester);
  });

  for (final bool touch in <bool>[false, true]) {
    testWidgets('large text does not overflow (touch: $touch)', (
      WidgetTester tester,
    ) async {
      stubBookmarkImageCache();
      final Size size = touch ? kBookmarksTouchSize : kBookmarksDesktopSize;
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        bookmarksTestApp(
          api: FakeBookmarksApi(
            pages: <List<BookmarkItem>>[
              <BookmarkItem>[
                bookmarkFixture(
                  id: '1500000000000000009',
                  name: 'A rather long label for this bookmark',
                  available: false,
                  editedSinceSaved: true,
                  savedAt: DateTime.utc(2025, 1, 2),
                ),
                bookmarkFixture(
                  id: '1500000000000000008',
                  messageId: '1300000000000000008',
                  content: '',
                  pollQuestion: 'Which fertiliser works best for ferns?',
                  threadParentName: 'questions',
                  channelName: 'a-very-long-thread-name-for-testing',
                  channelId: '1100000000000000005',
                ),
              ],
            ],
          ),
          touch: touch,
          child: Builder(
            builder: (BuildContext context) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(touch ? 1.3 : 2)),
              child: BookmarksList(mobile: touch, onJump: (_) {}),
            ),
          ),
        ),
      );
      await settleBookmarks(tester);

      expect(tester.takeException(), isNull);
      expect(find.text(testL10n.bookmarksNoLongerAvailable), findsOneWidget);
      await disposeBookmarks(tester);
    });
  }
}
