import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/feed.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/saved_messages_body.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/notifications/domain/inbox_tab.dart';
import 'package:fluxer_app/features/notifications/presentation/inbox_popout.dart';
import 'package:fluxer_app/features/notifications/providers/inbox_tab_request_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../bookmarks/bookmark_fixtures.dart';
import '../../bookmarks/presentation/widgets/bookmarks_harness.dart';

Future<void> _pump(WidgetTester tester, {required bool favorites}) async {
  stubBookmarkImageCache();
  tester.view.physicalSize = kBookmarksDesktopSize;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    bookmarksTestApp(
      api: FakeBookmarksApi(
        pages: <List<BookmarkItem>>[
          <BookmarkItem>[bookmarkFixture(id: '1500000000000000001')],
        ],
      ),
      overrides: [favoritesEnabledProvider.overrideWithValue(favorites)],
      child: const SizedBox(width: 600, height: 900, child: InboxPopout()),
    ),
  );
  await settleBookmarks(tester);
}

void main() {
  testWidgets('the bookmarks tab lists bookmarks when favorites is on', (
    WidgetTester tester,
  ) async {
    await _pump(tester, favorites: true);

    await tester.tap(find.byIcon(PhosphorIconsFill.bookmarkSimple));
    await settleBookmarks(tester);

    expect(find.byType(BookmarksList), findsOneWidget);
    expect(find.byType(SavedMessagesBody), findsNothing);
    await disposeBookmarks(tester);
  });

  testWidgets('the bookmarks tab keeps saved messages when favorites is off', (
    WidgetTester tester,
  ) async {
    await _pump(tester, favorites: false);

    await tester.tap(find.byIcon(PhosphorIconsRegular.bookmarkSimple));
    await settleBookmarks(tester);

    expect(find.byType(SavedMessagesBody), findsOneWidget);
    expect(find.byType(BookmarksList), findsNothing);
    await disposeBookmarks(tester);
  });

  testWidgets('a requested inbox tab opens the popout on that tab', (
    WidgetTester tester,
  ) async {
    stubBookmarkImageCache();
    tester.view.physicalSize = kBookmarksDesktopSize;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      bookmarksTestApp(
        api: FakeBookmarksApi(
          pages: <List<BookmarkItem>>[
            <BookmarkItem>[bookmarkFixture(id: '1500000000000000001')],
          ],
        ),
        overrides: [favoritesEnabledProvider.overrideWithValue(true)],
        child: Align(
          alignment: Alignment.topRight,
          child: InboxPopoutButton(
            anchorBuilder:
                (
                  BuildContext context, {
                  required bool isOpen,
                  required VoidCallback toggle,
                }) => const SizedBox(width: 32, height: 32),
          ),
        ),
      ),
    );
    await settleBookmarks(tester);
    expect(find.byType(InboxPopout), findsNothing);

    final InboxTabRequest request = ProviderScope.containerOf(
      tester.element(find.byType(InboxPopoutButton)),
    ).read(inboxTabRequestProvider.notifier)..requested = InboxTab.bookmarks;
    await settleBookmarks(tester);

    expect(find.byType(BookmarksList), findsOneWidget);
    expect(request.requested, isNull);

    await tester.tap(find.byIcon(PhosphorIconsFill.bell));
    await settleBookmarks(tester);
    expect(find.byType(BookmarksList), findsNothing);

    request.requested = InboxTab.bookmarks;
    await settleBookmarks(tester);

    expect(find.byType(BookmarksList), findsOneWidget);
    await disposeBookmarks(tester);
  });
}
