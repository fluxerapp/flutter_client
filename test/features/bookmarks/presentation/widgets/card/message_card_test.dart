import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/card/hover_actions.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/card/message_card.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/feed.dart';
import 'package:fluxer_app/features/bookmarks/utils/saved_line.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../../../../helpers/rendered_text_test_helpers.dart';
import '../../../../../helpers/test_l10n.dart';
import '../../../bookmark_fixtures.dart';
import '../bookmarks_harness.dart';

const String _id = '1500000000000000009';
const String _text = 'Remember to water the plants on Friday';

FakeBookmarksApi _api(BookmarkItem item) => FakeBookmarksApi(
  pages: <List<BookmarkItem>>[
    <BookmarkItem>[item],
  ],
);

Future<void> _rightClick(WidgetTester tester) async {
  await tester.tapAt(
    tester.getCenter(find.byType(BookmarkCard).first),
    buttons: kSecondaryMouseButton,
    kind: PointerDeviceKind.mouse,
  );
  await settleBookmarks(tester);
}

void main() {
  testWidgets('an available card offers Jump and jumps to the message', (
    WidgetTester tester,
  ) async {
    final BookmarkItem item = bookmarkFixture(id: _id);
    final List<BookmarkItem> jumps = await pumpBookmarksList(
      tester,
      api: _api(item),
    );

    expect(findRenderedTextContaining(_text), findsOneWidget);
    expect(find.text(testL10n.bookmarksNoLongerAvailable), findsNothing);
    await tester.tap(find.text(testL10n.notificationsJump));
    await settleBookmarks(tester);

    expect(jumps.single.id, _id);
    await disposeBookmarks(tester);
  });

  testWidgets('an unavailable card says so and cannot jump', (
    WidgetTester tester,
  ) async {
    final DateTime copied = DateTime.utc(2025, 12);
    final BookmarkItem item = bookmarkFixture(
      id: _id,
      available: false,
      snapshotSource: 'backfill',
      snapshotAt: copied,
    );
    await pumpBookmarksList(tester, api: _api(item));

    expect(find.text(testL10n.bookmarksNoLongerAvailable), findsOneWidget);
    expect(
      find.text(
        testL10n.bookmarksCopyTakenOn(
          bookmarkDay(testL10n, copied, DateTime.now()),
        ),
      ),
      findsOneWidget,
    );
    expect(find.text(testL10n.notificationsJump), findsNothing);
    await _rightClick(tester);
    expect(find.text(testL10n.channelDetailsJumpToMessage), findsNothing);
    expect(find.text(testL10n.chatMessageReport), findsOneWidget);
    await disposeBookmarks(tester);
  });

  testWidgets('a card edited after saving shows a note', (
    WidgetTester tester,
  ) async {
    await pumpBookmarksList(
      tester,
      api: _api(bookmarkFixture(id: _id, editedSinceSaved: true)),
    );

    expect(find.text(testL10n.bookmarksEditedAfterSave), findsOneWidget);
    await disposeBookmarks(tester);
  });

  testWidgets('a bookmark from an 18+ channel hides its text', (
    WidgetTester tester,
  ) async {
    await pumpBookmarksList(
      tester,
      api: _api(bookmarkFixture(id: _id, contentHidden: true)),
    );

    expect(find.text(testL10n.bookmarksFromAdultChannel), findsOneWidget);
    expect(findRenderedTextContaining(_text), findsNothing);
    await _rightClick(tester);
    expect(find.text(testL10n.bookmarksEditLabel), findsOneWidget);
    expect(find.text(testL10n.bookmarksCopyText), findsNothing);
    expect(find.text(testL10n.chatMessageReport), findsNothing);
    await disposeBookmarks(tester);
  });

  testWidgets('a poll keeps only its question', (WidgetTester tester) async {
    await pumpBookmarksList(
      tester,
      api: _api(
        bookmarkFixture(
          id: _id,
          content: '',
          pollQuestion: 'Which fertiliser works best?',
        ),
      ),
    );

    expect(find.text(testL10n.bookmarksPoll), findsOneWidget);
    expect(find.text('Which fertiliser works best?'), findsOneWidget);
    await disposeBookmarks(tester);
  });

  testWidgets('a labelled card shows its label to everyone', (
    WidgetTester tester,
  ) async {
    await pumpBookmarksList(
      tester,
      api: _api(bookmarkFixture(id: _id, name: 'Watering')),
    );
    final SemanticsHandle semantics = tester.ensureSemantics();

    expect(find.text('Watering'), findsOneWidget);
    expect(
      find.bySemanticsLabel(testL10n.bookmarksLabel('Watering')),
      findsOneWidget,
    );
    semantics.dispose();
    await disposeBookmarks(tester);
  });

  testWidgets('Edit label renames the bookmark', (WidgetTester tester) async {
    final FakeBookmarksApi api = _api(bookmarkFixture(id: _id));
    await pumpBookmarksList(tester, api: api);

    await tester.tap(find.byIcon(PhosphorIconsBold.dotsThree));
    await settleBookmarks(tester);
    await tester.tap(find.text(testL10n.bookmarksEditLabel));
    await settleBookmarks(tester);

    expect(find.text(testL10n.bookmarksAddALabel), findsOneWidget);
    await tester.enterText(find.byType(TextField).last, 'Garden');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await settleBookmarks(tester);

    expect(api.renamed, <(String, Object?)>[(_id, 'Garden')]);
    expect(find.text('Garden'), findsOneWidget);
    expect(find.text(testL10n.bookmarksAddALabel), findsNothing);
    await disposeBookmarks(tester);
  });

  testWidgets('Escape cancels label editing without saving', (
    WidgetTester tester,
  ) async {
    final FakeBookmarksApi api = _api(bookmarkFixture(id: _id));
    await pumpBookmarksList(tester, api: api);

    await _rightClick(tester);
    await tester.tap(find.text(testL10n.bookmarksEditLabel));
    await settleBookmarks(tester);
    await tester.enterText(find.byType(TextField).last, 'Garden');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await settleBookmarks(tester);

    expect(api.renamed, isEmpty);
    expect(find.text(testL10n.bookmarksAddALabel), findsNothing);
    await disposeBookmarks(tester);
  });

  testWidgets('hover actions stay visible while the card menu is open', (
    WidgetTester tester,
  ) async {
    await pumpBookmarksList(tester, api: _api(bookmarkFixture(id: _id)));
    double actionsOpacity() => tester
        .widget<Opacity>(
          find
              .ancestor(
                of: find.byType(BookmarkHoverActions),
                matching: find.byType(Opacity),
              )
              .first,
        )
        .opacity;
    expect(actionsOpacity(), 0);
    await tester.tapAt(
      tester.getTopLeft(find.byType(BookmarkCard).first) + const Offset(6, 6),
      buttons: kSecondaryMouseButton,
      kind: PointerDeviceKind.mouse,
    );
    await settleBookmarks(tester);
    expect(find.text(testL10n.bookmarksEditLabel), findsOneWidget);
    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      isNot('SelectableRegion'),
    );
    expect(actionsOpacity(), 1);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await settleBookmarks(tester);
    expect(find.text(testL10n.bookmarksEditLabel), findsNothing);
    await disposeBookmarks(tester);
  });

  testWidgets('the remove button removes the bookmark', (
    WidgetTester tester,
  ) async {
    final FakeBookmarksApi api = _api(bookmarkFixture(id: _id));
    await pumpBookmarksList(tester, api: api);

    await tester.tap(find.byIcon(PhosphorIconsBold.x));
    await settleBookmarks(tester);

    expect(api.removed, <String>[_id]);
    expect(findRenderedTextContaining(_text), findsNothing);
    expect(find.text(testL10n.bookmarksEmptyTitle), findsOneWidget);
    await disposeBookmarks(tester);
  });

  testWidgets('a failed remove puts the card back and shows a toast', (
    WidgetTester tester,
  ) async {
    final FakeBookmarksApi api = _api(bookmarkFixture(id: _id))
      ..failChanges = true;
    await pumpBookmarksList(tester, api: api);
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(BookmarksList)),
    );

    await tester.tap(find.byIcon(PhosphorIconsBold.x));
    await settleBookmarks(tester);

    expect(findRenderedTextContaining(_text), findsOneWidget);
    expect(
      container
          .read(toastProvider)
          .map((ToastEntry entry) => entry.toast.message),
      contains(testL10n.bookmarksCouldNotChange),
    );
    await disposeBookmarks(tester);
  });

  testWidgets('on touch a tap jumps and a long press opens the actions', (
    WidgetTester tester,
  ) async {
    final List<BookmarkItem> jumps = await pumpBookmarksList(
      tester,
      api: _api(bookmarkFixture(id: _id)),
      touch: true,
    );

    expect(find.text(testL10n.notificationsJump), findsNothing);
    await tester.tap(findRenderedTextContaining(_text));
    await settleBookmarks(tester);
    expect(jumps.single.id, _id);

    await tester.longPress(findRenderedTextContaining(_text));
    await settleBookmarks(tester);
    expect(find.text(testL10n.channelDetailsJumpToMessage), findsOneWidget);
    expect(find.text(testL10n.bookmarksCopyText), findsOneWidget);
    expect(find.text(testL10n.bookmarksEditLabel), findsOneWidget);
    expect(find.text(testL10n.savedMessagesRemoveTooltip), findsOneWidget);
    expect(find.text(testL10n.chatMessageReport), findsOneWidget);
    await disposeBookmarks(tester);
  });

  testWidgets('on touch an unavailable card opens the actions on tap', (
    WidgetTester tester,
  ) async {
    final List<BookmarkItem> jumps = await pumpBookmarksList(
      tester,
      api: _api(bookmarkFixture(id: _id, available: false)),
      touch: true,
    );

    await tester.tap(findRenderedTextContaining(_text));
    await settleBookmarks(tester);

    expect(jumps, isEmpty);
    expect(find.text(testL10n.bookmarksEditLabel), findsOneWidget);
    expect(find.text(testL10n.channelDetailsJumpToMessage), findsNothing);
    await disposeBookmarks(tester);
  });
}
