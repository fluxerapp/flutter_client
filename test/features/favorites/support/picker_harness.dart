import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/input_modality_override.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/pump_fluxer_app.dart';
import 'favorite_fixtures.dart';

const Size kFavoritesPickerDesktopSize = Size(1000, 800);
const Size kFavoritesPickerPopoutSize = Size(592, 690);
const Size kFavoritesPickerTouchSize = Size(390, 760);
const Key kFavoritesPickerKey = ValueKey<String>('favorites-picker-under-test');

void stubFavoritesImageCache() {
  const MethodChannel pathProvider = MethodChannel(
    'plugins.flutter.io/path_provider',
  );
  final Directory tempDir = Directory.systemTemp.createTempSync('favorites');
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

FavoriteItemWire favoritePickerWire(
  String id,
  String kind,
  String name, {
  int width = 320,
  int height = 240,
  String status = 'ready',
  List<String> tags = const <String>[],
  String? lastUsedAt,
  bool proxy = true,
  num? duration,
  String? placeholder,
  String sendAs = 'attachment',
  Map<String, Object?>? source,
}) {
  final Map<String, Object?> json = favoriteWireJsonFixture(
    id: id,
    kind: kind,
    name: name,
    tags: tags,
    status: status,
    lastUsedAt: lastUsedAt,
    source: source,
    favoritedAt:
        '2026-12-${(10 + int.parse(id) % 15).toString().padLeft(2, '0')}'
        'T10:00:00.000Z',
    url: kind == 'link'
        ? 'https://www.youtube.com/watch?v=$id'
        : 'https://cdn.example.com/$id.png',
  );
  json['width'] = width;
  json['height'] = height;
  json['placeholder'] = placeholder;
  json['duration'] = duration;
  json['send_as'] = sendAs;
  if (!proxy) {
    json['proxy_url'] = null;
  }
  if (kind == 'video') {
    json['content_type'] = 'video/mp4';
  }
  if (kind == 'audio') {
    json['content_type'] = 'audio/mpeg';
  }
  return favoriteWireFromJson(json);
}

Future<FakeFavoriteItemsRepository> pumpFavoritesPicker(
  WidgetTester tester, {
  required bool touch,
  required List<FavoriteItemWire> items,
  required Widget Function() child,
  Size? size,
  List<Override> overrides = const <Override>[],
}) async {
  stubFavoritesImageCache();
  final Size resolved =
      size ?? (touch ? kFavoritesPickerTouchSize : kFavoritesPickerDesktopSize);
  tester.view.physicalSize = resolved;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
    state: favoritesStateFixture(total: items.length),
    bootItems: items,
  );
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        favoritesEnabledProvider.overrideWithValue(true),
        favoriteItemsRepositoryProvider.overrideWithValue(repository),
        inputModalityOverride(touch: touch),
        ...overrides,
      ],
      child: MediaQuery(
        data: MediaQueryData(size: resolved, disableAnimations: true),
        child: DesktopPointerUiScope(
          child: Material(
            child: Builder(
              builder: (BuildContext context) => ColoredBox(
                color: context.colors.backgroundTertiary,
                child: touch
                    ? RepaintBoundary(key: kFavoritesPickerKey, child: child())
                    : Center(
                        child: RepaintBoundary(
                          key: kFavoritesPickerKey,
                          child: SizedBox.fromSize(
                            size: kFavoritesPickerPopoutSize,
                            child: child(),
                          ),
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 50));
  await tester.pump(const Duration(milliseconds: 300));
  return repository;
}
