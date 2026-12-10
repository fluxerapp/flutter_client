import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/presentation/widgets/mature_media_overlay.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/sensitive_content_provider.dart';
import 'package:fluxer_app/material_ui.dart' hide SensitiveContent;
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../helpers/test_l10n.dart';

void main() {
  testWidgets('shows reveal button for blurred mature media', (tester) async {
    await tester.pumpWidget(
      _buildTestApp(
        overrides: [
          matureMediaPolicyProvider(
            const MatureMediaPolicyRequest(
              channelId: 'channel-1',
              isMatureMedia: true,
            ),
          ).overrideWith(
            (ref) => const MatureMediaPolicy(
              shouldBlur: true,
              shouldBlock: false,
              canReveal: true,
            ),
          ),
        ],
        child: const MatureMediaOverlay(
          channelId: 'channel-1',
          isMatureMedia: true,
          mediaUrl: 'https://media.test/a.png',
          child: SizedBox(width: 120, height: 80),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Reveal'), findsOneWidget);
    await tester.tap(find.text('Reveal'));
    await tester.pumpAndSettle();
    expect(find.text('Reveal'), findsNothing);
  });

  testWidgets('does not build child while policy is loading', (tester) async {
    final Completer<MatureMediaPolicy> pendingPolicy =
        Completer<MatureMediaPolicy>();
    await tester.pumpWidget(
      _buildTestApp(
        overrides: [
          matureMediaPolicyProvider(
            const MatureMediaPolicyRequest(
              channelId: 'channel-1',
              isMatureMedia: true,
            ),
          ).overrideWith((ref) => pendingPolicy.future),
        ],
        child: const MatureMediaOverlay(
          channelId: 'channel-1',
          isMatureMedia: true,
          mediaUrl: 'https://media.test/a.png',
          child: Text('secret'),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('secret'), findsNothing);
    pendingPolicy.complete(
      const MatureMediaPolicy(
        shouldBlur: true,
        shouldBlock: false,
        canReveal: true,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Reveal'), findsOneWidget);
    expect(find.text('secret'), findsNothing);
  });

  for (final (MatureAccess access, String label) in <(MatureAccess, String)>[
    (MatureAccess.appLocked, 'Sensitive media is hidden on iPhone and iPad.'),
    (MatureAccess.minor, 'Sensitive media is hidden for your account.'),
  ]) {
    testWidgets(
      'locked media for ${access.name} shows "$label" and no reveal',
      (tester) async {
        await tester.pumpWidget(
          _buildTestApp(
            overrides: [
              sensitiveContentProvider.overrideWith(
                () => _FixedSensitive(access),
              ),
              matureMediaPolicyProvider(
                const MatureMediaPolicyRequest(
                  channelId: 'channel-1',
                  isMatureMedia: true,
                ),
              ).overrideWith(
                (ref) => const MatureMediaPolicy(
                  shouldBlur: true,
                  shouldBlock: false,
                  canReveal: false,
                  appLocked: true,
                ),
              ),
            ],
            child: const MatureMediaOverlay(
              channelId: 'channel-1',
              isMatureMedia: true,
              mediaUrl: 'https://media.test/a.png',
              child: SizedBox(width: 200, height: 120),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text(label), findsOneWidget);
        expect(find.text('Reveal'), findsNothing);
      },
    );
  }

  testWidgets('blocked mature media renders placeholder without reveal', (
    tester,
  ) async {
    await tester.pumpWidget(
      _buildTestApp(
        overrides: [
          matureMediaPolicyProvider(
            const MatureMediaPolicyRequest(
              channelId: 'channel-1',
              isMatureMedia: true,
            ),
          ).overrideWith(
            (ref) => const MatureMediaPolicy(
              shouldBlur: false,
              shouldBlock: true,
              canReveal: false,
            ),
          ),
        ],
        child: const MatureMediaOverlay(
          channelId: 'channel-1',
          isMatureMedia: true,
          mediaUrl: 'https://media.test/a.png',
          placeholderSize: Size(200, 120),
          child: Text('hidden'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('hidden'), findsNothing);
    expect(find.text('Reveal'), findsNothing);
  });

  group('in a blur region', () {
    Widget overlay(String url, {bool isVisual = true}) => MatureMediaOverlay(
      channelId: 'channel-1',
      isMatureMedia: false,
      mediaUrl: url,
      isVisual: isVisual,
      child: Text(url),
    );
    List<Override> region(MatureRegionBlur blur, MatureAccess access) => [
      sensitiveContentProvider.overrideWith(
        () => _FixedSensitive(access, showLocked: false),
      ),
      matureRegionBlurProvider('channel-1').overrideWith((ref) => blur),
    ];

    testWidgets('each item starts blurred and is shown on its own tap', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestApp(
          overrides: region(MatureRegionBlur.blur, MatureAccess.allowed),
          child: Column(children: [overlay('a?ex=1'), overlay('b')]),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Reveal'), findsNWidgets(2));

      await tester.tapAt(
        tester.getTopLeft(find.byType(MatureMediaOverlay).first) +
            const Offset(10, 10),
      );
      await tester.pumpAndSettle();
      expect(find.text('a?ex=1'), findsOneWidget);
      expect(find.text('b'), findsNothing);
      expect(find.text('Reveal'), findsOneWidget);
    });

    testWidgets('a revealed item stays shown where it is drawn again', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestApp(
          overrides: region(MatureRegionBlur.blur, MatureAccess.allowed),
          child: Column(
            children: [overlay('a?ex=1&hm=1'), overlay('a?ex=2&hm=2')],
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reveal').first);
      await tester.pumpAndSettle();
      expect(find.text('Reveal'), findsNothing);
      expect(find.text('a?ex=2&hm=2'), findsOneWidget);
    });

    testWidgets('links that differ only in their query stay separate', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestApp(
          overrides: region(MatureRegionBlur.blur, MatureAccess.allowed),
          child: Column(children: [overlay('a?id=1'), overlay('a?id=2')]),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reveal').first);
      await tester.pumpAndSettle();
      expect(find.text('a?id=1'), findsOneWidget);
      expect(find.text('a?id=2'), findsNothing);
    });

    testWidgets('audio and files are left alone', (tester) async {
      await tester.pumpWidget(
        _buildTestApp(
          overrides: region(MatureRegionBlur.blur, MatureAccess.allowed),
          child: overlay('a', isVisual: false),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('a'), findsOneWidget);
    });

    testWidgets('media stays hidden until the region is known', (tester) async {
      await tester.pumpWidget(
        _buildTestApp(
          overrides: region(MatureRegionBlur.pending, MatureAccess.allowed),
          child: overlay('a'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('a'), findsNothing);
      expect(find.text('Reveal'), findsNothing);
    });

    testWidgets('a minor cannot reveal', (tester) async {
      await tester.pumpWidget(
        _buildTestApp(
          overrides: region(MatureRegionBlur.blur, MatureAccess.minor),
          child: overlay('a'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('a'), findsNothing);
      expect(find.text('Reveal'), findsNothing);
    });

    testWidgets('media shows as usual without the blur', (tester) async {
      await tester.pumpWidget(
        _buildTestApp(
          overrides: region(MatureRegionBlur.none, MatureAccess.allowed),
          child: overlay('a'),
        ),
      );
      await tester.pump();
      expect(find.text('a'), findsOneWidget);
    });
  });
}

class _FixedSensitive extends SensitiveContent {
  _FixedSensitive(this._access, {this.showLocked = true});

  final MatureAccess _access;
  final bool showLocked;

  @override
  SensitiveContentState build() =>
      SensitiveContentState(access: _access, showLocked: showLocked);
}

Widget _buildTestApp({
  required Widget child,
  List<Override> overrides = const [],
}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Scaffold(body: child),
    ),
  );
}
