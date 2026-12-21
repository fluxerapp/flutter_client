// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/domain/gif_selection.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/gif_picker_content.dart';
import 'package:fluxer_app/features/chat/providers/pickers/gif_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/l10n/fluxer_localizations_delegates.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart' as sdk;
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../favorites/support/favorite_fixtures.dart';

Widget buildTestApp({
  required Widget child,
  List<Override> overrides = const [],
}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: [
      instanceRuntimeConfigProvider.overrideWithValue(
        InstanceRuntimeConfig.defaults,
      ),
      ...overrides,
    ],
    child: MaterialApp(
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  const locale = sdk.Locale.enUs;

  testWidgets('loading states use a skeleton grid instead of a spinner', (
    tester,
  ) async {
    final pendingFeatured = Completer<GifPickerFeatured>();
    addTearDown(() {
      if (!pendingFeatured.isCompleted) {
        pendingFeatured.complete(
          const GifPickerFeatured(gifs: [], categories: []),
        );
      }
    });

    await tester.pumpWidget(
      buildTestApp(
        overrides: [
          favoriteItemsRepositoryProvider.overrideWithValue(
            FakeFavoriteItemsRepository(state: favoritesStateFixture()),
          ),
          activeGifProviderProvider.overrideWith(
            (ref) => GifProviderKind.tenor,
          ),
          gifFeaturedProvider(
            locale,
          ).overrideWith((ref) => pendingFeatured.future),
        ],
        child: GifPickerContent(onClose: () {}),
      ),
    );
    await tester.pump();

    expect(
      find.byKey(const ValueKey('gif-picker-skeleton-grid')),
      findsOneWidget,
    );
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('content is painted on the picker primary surface', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildTestApp(
        overrides: [
          favoriteItemsRepositoryProvider.overrideWithValue(
            FakeFavoriteItemsRepository(state: favoritesStateFixture()),
          ),
          activeGifProviderProvider.overrideWith(
            (ref) => GifProviderKind.tenor,
          ),
          gifFeaturedProvider(locale).overrideWith(
            (ref) => const GifPickerFeatured(gifs: [], categories: []),
          ),
        ],
        child: GifPickerContent(onClose: () {}),
      ),
    );
    await tester.pump();

    expect(
      find.byKey(const ValueKey('gif-picker-content-surface')),
      findsOneWidget,
    );
  });
}
