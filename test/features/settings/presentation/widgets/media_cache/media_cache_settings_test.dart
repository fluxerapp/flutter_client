import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/media/media_cache.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/media_cache/clear_row.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/media_cache/section.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/file_size.dart';

import '../../../../../helpers/fake_media_cache.dart';
import '../../../../../helpers/test_l10n.dart';

const Size _kWide = Size(1400, 900);
const Size _kNarrow = Size(400, 900);

void main() {
  final FluxerLocalizations l10n = testL10n;

  Future<ProviderContainer> pump(
    WidgetTester tester,
    FakeMediaCache cache, {
    required Size size,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          localSettingsStoreProvider.overrideWithValue(
            LocalSettingsStore(() => throw StateError('no database')),
          ),
          mediaCacheProvider.overrideWithValue(cache),
        ],
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const Scaffold(
            body: SingleChildScrollView(child: MediaCacheSection()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return ProviderScope.containerOf(
      tester.element(find.byType(MediaCacheClearRow)),
    );
  }

  String clearLabel(int bytes) => testSettingsSwitchSemanticsLabel(
    label: l10n.advancedSettingMediaCacheClearLabel,
    description:
        '${l10n.advancedSettingMediaCacheClearDescription}\n'
        '${l10n.advancedSettingMediaCacheUsage(fileSizeLabel(l10n, bytes))}',
  );

  for (final (String name, Size size) in <(String, Size)>[
    ('wide', _kWide),
    ('narrow', _kNarrow),
  ]) {
    testWidgets('clears after a confirmation, $name', (tester) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      final FakeMediaCache cache = FakeMediaCache(bytes: 5 << 20);
      final ProviderContainer container = await pump(tester, cache, size: size);
      expect(find.bySemanticsLabel(clearLabel(5 << 20)), findsOneWidget);

      await tester.tap(findTestText(l10n.advancedSettingMediaCacheClearLabel));
      await tester.pumpAndSettle();
      expect(cache.clears, 0);
      await tester.tap(
        findTestText(l10n.advancedSettingMediaCacheClearAction).last,
      );
      await tester.pumpAndSettle();

      expect(cache.clears, 1);
      expect(find.bySemanticsLabel(clearLabel(0)), findsOneWidget);
      expect(
        container.read(toastProvider).single.toast.message,
        l10n.advancedSettingMediaCacheClearedToast,
      );
      await tester.pump(const Duration(seconds: 10));
      semantics.dispose();
    });

    testWidgets('chooses a limit and a keep time, $name', (tester) async {
      final FakeMediaCache cache = FakeMediaCache();
      await pump(tester, cache, size: size);
      await tester.tap(
        findTestText(l10n.advancedSettingMediaCacheLimitAutomatic),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        findTestText(fileSizeLabel(l10n, 250 << 20, alwaysShowFraction: false)),
      );
      await tester.pumpAndSettle();
      expect(cache.applied.last.maxBytes, 250 << 20);

      await tester.tap(
        findTestText(l10n.advancedSettingMediaCacheKeepDays(30)),
      );
      await tester.pumpAndSettle();
      await tester.tap(findTestText(l10n.advancedSettingMediaCacheKeepDays(1)));
      await tester.pumpAndSettle();
      expect(cache.applied.last.maxIdleDays, 1);
      expect(cache.applied.last.maxBytes, 250 << 20);
    });
  }

  testWidgets('says when clearing failed', (tester) async {
    final ProviderContainer container = await pump(
      tester,
      FakeMediaCache(bytes: 5 << 20, failsToClear: true),
      size: _kWide,
    );
    await tester.tap(findTestText(l10n.advancedSettingMediaCacheClearLabel));
    await tester.pumpAndSettle();
    await tester.tap(
      findTestText(l10n.advancedSettingMediaCacheClearAction).last,
    );
    await tester.pumpAndSettle();
    expect(
      container.read(toastProvider).single.toast.message,
      l10n.advancedSettingMediaCacheClearFailedToast,
    );
    await tester.pump(const Duration(seconds: 10));
  });
}
