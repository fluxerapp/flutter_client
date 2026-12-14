import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/presentation/saved_messages_page.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/bookmarks_sheet.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/feed.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/saved_messages_body.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../helpers/rendered_text_test_helpers.dart';
import '../../../helpers/test_l10n.dart';
import '../bookmark_fixtures.dart';
import 'widgets/bookmarks_harness.dart';

const String _messageId = '1300000000000000001';
const String _text = 'Remember to water the plants on Friday';

void main() {
  testWidgets('the Saved messages page shows bookmarks when favorites is on', (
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
        child: const SavedMessagesPage(),
      ),
    );
    await settleBookmarks(tester);

    expect(find.text(testL10n.quickSwitcherBookmarksLabel), findsOneWidget);
    expect(find.byType(BookmarksList), findsOneWidget);
    expect(find.byType(SavedMessagesBody), findsNothing);
    expect(findRenderedTextContaining(_text), findsOneWidget);
    await disposeBookmarks(tester);
  });

  testWidgets('jumping from the bookmarks sheet closes it and navigates', (
    WidgetTester tester,
  ) async {
    stubBookmarkImageCache();
    tester.view.physicalSize = kBookmarksTouchSize;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final GoRouter router = GoRouter(
      initialLocation: '/',
      routes: <RouteBase>[
        GoRoute(
          path: '/',
          builder: (BuildContext context, GoRouterState state) =>
              const SizedBox.shrink(),
        ),
        GoRoute(
          path: '/channels/:guildId/:channelId/:messageId',
          builder: (BuildContext context, GoRouterState state) =>
              const SizedBox.shrink(),
        ),
      ],
    );
    addTearDown(router.dispose);
    late BuildContext host;
    await tester.pumpWidget(
      bookmarksTestApp(
        api: FakeBookmarksApi(
          pages: <List<BookmarkItem>>[
            <BookmarkItem>[bookmarkFixture(id: '1500000000000000001')],
          ],
        ),
        touch: true,
        overrides: [
          favoritesEnabledProvider.overrideWithValue(true),
          fluxerRouterProvider.overrideWithValue(router),
        ],
        child: Builder(
          builder: (BuildContext context) {
            host = context;
            return const SizedBox.expand();
          },
        ),
      ),
    );

    unawaited(BookmarksSheet.show(host));
    await settleBookmarks(tester);
    expect(find.byType(BookmarksList), findsOneWidget);

    await tester.tap(findRenderedTextContaining(_text));
    await settleBookmarks(tester);

    expect(find.byType(BookmarksList), findsNothing);
    expect(
      router.routeInformationProvider.value.uri.path,
      '/channels/$kBookmarkGuildId/$kBookmarkChannelId/$_messageId',
    );
    await disposeBookmarks(tester);
  });
}
