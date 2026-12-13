import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/list/feed.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../helpers/input_modality_override.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/pump_fluxer_app.dart';
import '../../bookmark_fixtures.dart';

const Size kBookmarksDesktopSize = Size(1000, 1600);
const Size kBookmarksTouchSize = Size(390, 1600);

void stubBookmarkImageCache() {
  const MethodChannel pathProvider = MethodChannel(
    'plugins.flutter.io/path_provider',
  );
  final Directory tempDir = Directory.systemTemp.createTempSync('bookmarks');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        pathProvider,
        (MethodCall call) async => tempDir.path,
      );
  addTearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProvider, null);
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });
}

Widget bookmarksTestApp({
  required FakeBookmarksApi api,
  required Widget child,
  bool touch = false,
  List<Override> overrides = const <Override>[],
}) {
  final Size size = touch ? kBookmarksTouchSize : kBookmarksDesktopSize;
  return pumpFluxerApp(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
      fluxerClientProvider.overrideWithValue(FakeBookmarksClient(api)),
      inputModalityOverride(touch: touch),
      ...overrides,
    ],
    child: MediaQuery(
      data: MediaQueryData(size: size, disableAnimations: true),
      child: Material(child: child),
    ),
  );
}

Future<List<BookmarkItem>> pumpBookmarksList(
  WidgetTester tester, {
  required FakeBookmarksApi api,
  bool touch = false,
  bool page = false,
}) async {
  stubBookmarkImageCache();
  final Size size = touch ? kBookmarksTouchSize : kBookmarksDesktopSize;
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final List<BookmarkItem> jumps = <BookmarkItem>[];
  await tester.pumpWidget(
    bookmarksTestApp(
      api: api,
      touch: touch,
      child: BookmarksList(mobile: touch, page: page, onJump: jumps.add),
    ),
  );
  await settleBookmarks(tester);
  return jumps;
}

Future<void> settleBookmarks(WidgetTester tester) async {
  for (int i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 150));
  }
}

Future<void> disposeBookmarks(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(milliseconds: 1));
}
