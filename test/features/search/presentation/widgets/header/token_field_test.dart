import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Channel;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/accessibility/providers/effective_motion_preferences_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/popup.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/suggestions/entry.dart';
import 'package:fluxer_app/features/search/presentation/widgets/header/token_field.dart';
import 'package:fluxer_app/features/search/providers/header_provider.dart';
import 'package:fluxer_app/features/search/utils/input_formatters.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/instance_runtime_config_override.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/test_l10n.dart';
import '../../../../../helpers/wide_layout_test_sizes.dart';

const String _channelId = '100000000000000001';
const String _guildId = '200000000000000002';

Future<ProviderContainer> _pumpField(
  WidgetTester tester, {
  String? guildId,
}) async {
  tester.view.physicalSize = kWideTestViewportSize;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final FluxerDatabase database = openTestDatabase();
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        instanceRuntimeConfigOverride(),
        inputModalityOverride(touch: false),
        androidAnimatorDurationDisabledProvider.overrideWith(
          (ref) => Stream<bool>.value(false),
        ),
        fluxerDatabaseProvider.overrideWithValue(database),
        channelByIdProvider(_channelId).overrideWith(
          (ref) => Stream<Channel?>.value(
            const Channel(id: _channelId, guildId: _guildId, name: 'off topic'),
          ),
        ),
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
        home: Scaffold(
          body: Align(
            alignment: Alignment.topCenter,
            child: ChannelHeaderSearchField(
              channelId: _channelId,
              guildId: guildId,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  return ProviderScope.containerOf(
    tester.element(find.byType(ChannelHeaderSearchField)),
  );
}

TextEditingController _controller(WidgetTester tester) =>
    tester.widget<EditableText>(find.byType(EditableText)).controller;

Future<void> _type(WidgetTester tester, String text) async {
  await tester.tap(find.byType(TextField));
  await tester.pump();
  await tester.enterText(find.byType(TextField), text);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

Future<void> _key(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

Iterable<String> _labels(WidgetTester tester) => tester
    .widget<HeaderSearchSuggestionPopup>(
      find.byType(HeaderSearchSuggestionPopup),
    )
    .entries
    .where((HeaderSearchSuggestion entry) => entry.selectable)
    .map((HeaderSearchSuggestion entry) => entry.label);

void main() {
  testWidgets('enter picks the first value suggestion', (
    WidgetTester tester,
  ) async {
    await _pumpField(tester);
    await _type(tester, 'has:');

    expect(_labels(tester).first, testL10n.channelDetailsSearchContentImage);
    await _key(tester, LogicalKeyboardKey.enter);

    expect(_controller(tester).text, 'has:image ');
  });

  testWidgets('offers today, yesterday, now and date words', (
    WidgetTester tester,
  ) async {
    await _pumpField(tester);
    await _type(tester, 'before:');
    expect(_labels(tester), <String>[
      testL10n.channelSearchDateToday,
      testL10n.channelSearchDateYesterday,
      testL10n.channelSearchDateNow,
    ]);

    await _type(tester, 'before:ye');
    expect(_labels(tester).take(2), <String>['yesterday', 'year']);
  });

  testWidgets('plain text falls back to the inline filters', (
    WidgetTester tester,
  ) async {
    await _pumpField(tester);
    await _type(tester, 'zzzz');

    expect(_labels(tester), <String>['from:', 'in:', 'has:', 'mentions:']);
  });

  testWidgets('describes negated filters', (WidgetTester tester) async {
    await _pumpField(tester);
    await _type(tester, '-');

    final HeaderSearchSuggestion exclude = tester
        .widget<HeaderSearchSuggestionPopup>(
          find.byType(HeaderSearchSuggestionPopup),
        )
        .entries
        .firstWhere((HeaderSearchSuggestion entry) => entry.label == '-from:');
    expect(exclude.subtitle, testL10n.channelHeaderSearchFilterDescExcludeUser);
    expect(_labels(tester), contains('-link:'));
    expect(_labels(tester), isNot(contains('-link-from:')));
  });

  testWidgets('backspace removes whole tokens', (WidgetTester tester) async {
    await _pumpField(tester);
    await _type(tester, 'cats has:image');
    await _key(tester, LogicalKeyboardKey.escape);

    await _key(tester, LogicalKeyboardKey.backspace);
    expect(_controller(tester).text, 'cats has:');
    await _key(tester, LogicalKeyboardKey.backspace);
    expect(_controller(tester).text, 'cats ');
  });

  testWidgets('labels the scope button and hides the badge for the default', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final ProviderContainer container = await _pumpField(tester);
    final String label = testL10n.channelHeaderSearchScopeButtonLabel(
      testL10n.channelDetailsSearchScopeCurrentDm,
    );
    expect(find.bySemanticsLabel(label), findsOneWidget);
    expect(find.byType(PositionedDirectional), findsNothing);

    container
        .read(channelHeaderSearchProvider.notifier)
        .setScope(MessageSearchScopeFilter.allDms);
    await tester.pump();
    expect(find.byType(PositionedDirectional), findsOneWidget);
    handle.dispose();
  });

  testWidgets('limits the query length and shows the counter near the end', (
    WidgetTester tester,
  ) async {
    await _pumpField(tester);
    await _type(tester, 'a' * 1800);
    expect(find.byType(FluxerCharacterCounter), findsNothing);

    await _type(tester, 'a' * 3000);
    expect(_controller(tester).text, hasLength(kChannelSearchInputMaxLength));
    expect(find.byType(FluxerCharacterCounter), findsOneWidget);
  });

  testWidgets('announces suggestions and the highlighted position', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await _pumpField(tester);
    await _type(tester, 'has:');
    expect(
      find.bySemanticsLabel(testL10n.channelHeaderSearchSuggestionsLabel),
      findsOneWidget,
    );
    final List<String> announced = tester
        .takeAnnouncements()
        .map((CapturedAccessibilityAnnouncement a) => a.message)
        .toList();
    expect(
      announced,
      contains(
        testL10n.channelHeaderSearchSuggestionsAvailable(
          _labels(tester).length,
        ),
      ),
    );

    await _key(tester, LogicalKeyboardKey.arrowDown);
    expect(
      tester.takeAnnouncements().map(
        (CapturedAccessibilityAnnouncement a) => a.message,
      ),
      contains(
        testL10n.channelHeaderSearchSuggestionPosition(
          2,
          _labels(tester).length,
        ),
      ),
    );
    handle.dispose();
  });

  testWidgets('the search shortcut inserts the current channel', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpField(
      tester,
      guildId: _guildId,
    );
    await tester.pump();
    container
        .read(channelHeaderSearchProvider.notifier)
        .requestOpen(channelId: _channelId, guildId: _guildId);
    await tester.pump();
    await tester.pump();

    expect(_controller(tester).text, 'in:"off topic" ');
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus,
      isTrue,
    );
  });
}
