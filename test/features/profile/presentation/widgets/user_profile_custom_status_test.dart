import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/profile/domain/custom_status_utils.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/user_profile_custom_status.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_image_cache.dart';
import 'package:fluxer_dart/export.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../../helpers/core_test_provider_overrides.dart';
import '../../../../helpers/test_l10n.dart';

Widget buildTestApp(Widget child) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: coreTestProviderOverrides(),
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

void main() {
  setUp(() {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  tearDown(() {
    VisibilityDetectorController.instance.updateInterval = const Duration(
      milliseconds: 500,
    );
  });

  group('UserProfileCustomStatus', () {
    testWidgets('renders nothing for null', (tester) async {
      await tester.pumpWidget(
        buildTestApp(const UserProfileCustomStatus(text: null)),
      );
      expect(find.byType(Text), findsNothing);
    });

    testWidgets('renders nothing for empty', (tester) async {
      await tester.pumpWidget(
        buildTestApp(const UserProfileCustomStatus(text: '')),
      );
      expect(find.byType(Text), findsNothing);
    });

    testWidgets('renders text when set', (tester) async {
      await tester.pumpWidget(
        buildTestApp(const UserProfileCustomStatus(text: 'Coding')),
      );
      expect(find.text('Coding'), findsOneWidget);
    });

    testWidgets('shows a long status without clamping it', (tester) async {
      const String status =
          'Writing a status that runs all the way out to the character '
          'limit so the whole thing stays readable after it is saved.';
      await tester.pumpWidget(
        buildTestApp(const UserProfileCustomStatus(text: status)),
      );
      final Text text = tester.widget<Text>(find.byType(Text));
      expect(text.maxLines, isNull);
      expect(text.overflow, isNot(TextOverflow.ellipsis));
    });

    testWidgets('renders custom emoji for emoji-only stored status', (
      tester,
    ) async {
      final String stored = serializeCustomStatus(
        const CustomStatusResponse(emojiId: '123456789', emojiAnimated: true),
      )!;
      await tester.pumpWidget(
        buildTestApp(UserProfileCustomStatus(text: stored)),
      );
      await tester.pump();
      expect(find.byType(CachedEmojiImage), findsOneWidget);
      expect(find.byType(Text), findsNothing);
    });
  });
}
