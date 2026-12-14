// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/emoji_picker_content.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_category_rail_button.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/emoji_picker_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_picker_preferences_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_usage_provider.dart';
import 'package:fluxer_app/features/chat/utils/composer/emoji_picker_rendering_policy.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/guilds/providers/organized_guild_list_provider.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';
import 'package:fluxer_app/shared/utils/emoji/image_cache.dart';
import 'package:fluxer_app/shared/utils/emoji/sprite_sheet.dart';
import 'package:fluxer_dart/constants.dart';

import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/test_l10n.dart';

class _FakeDmViewModel extends DmViewModel {
  @override
  DmViewState build() => const DmViewState(
    conversations: [],
    friendsList: [],
    activeTab: FriendsTab.online,
    searchQuery: '',
  );
}

class _FakeGuildListViewModel extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(
    guilds: [Guild(id: 'g1', name: 'One', ownerId: 'owner')],
  );
}

class _FakeOrganizedGuildList extends OrganizedGuildList {
  @override
  List<GuildNavbarItem> build() => [
    const GuildNavbarGuild(
      guild: Guild(id: 'g1', name: 'One', ownerId: 'owner'),
    ),
  ];
}

class _FakeFavoriteEmojiKeys extends FavoriteEmojiKeys {
  @override
  Future<List<String>> build() => Future.value(const <String>[]);
}

class _FakeCollapsedCategories extends CollapsedEmojiPickerCategories {
  @override
  Future<List<String>> build() => Future.value(const <String>[]);
}

Widget _buildTestApp({
  required Widget child,
  required List<GuildEmojiEntry> allGuildEmojis,
  required List<String> rankedUsageKeys,
}) {
  final colorTheme = buildDarkColorTheme();

  return ProviderScope(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(_database),
      organizedGuildListProvider.overrideWith(_FakeOrganizedGuildList.new),
      activeGuildIdProvider.overrideWithValue('g1'),
      dmViewModelProvider.overrideWith(_FakeDmViewModel.new),
      instanceFeatureEnabledProvider(
        LimitKeys.featureGlobalExpressions,
      ).overrideWithValue(false),
      channelMessagePermissionsProvider(
        'channel-1',
      ).overrideWith((ref) => Future.value(ChannelMessagePermissions.all)),
      allGuildEmojisForPickerProvider.overrideWith(
        (ref) => Stream<List<GuildEmojiEntry>>.value(allGuildEmojis),
      ),
      rankedEmojiUsageKeysProvider(
        EmojiUsageHistory.general,
      ).overrideWithValue(AsyncData<List<String>>(rankedUsageKeys)),
      favoriteEmojiKeysProvider.overrideWith(_FakeFavoriteEmojiKeys.new),
      guildListViewModelProvider.overrideWith(_FakeGuildListViewModel.new),
      guildByIdProvider('g1').overrideWith(
        (ref) => const Guild(id: 'g1', name: 'One', ownerId: 'owner'),
      ),
      collapsedEmojiPickerCategoriesProvider.overrideWith(
        _FakeCollapsedCategories.new,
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
      home: Scaffold(body: Center(child: child)),
    ),
  );
}

final _customEmoji = GuildEmojiEntry(
  id: 'custom-1',
  name: 'party',
  animated: false,
  guildId: 'g1',
);

final _animatedCustomEmoji = GuildEmojiEntry(
  id: 'custom-animated',
  name: 'dance',
  animated: true,
  guildId: 'g1',
);

late FluxerDatabase _database;

void main() {
  setUp(() {
    _database = openTestDatabase();
  });

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await EmojiRegistry.preload();
  });

  testWidgets(
    'renders a recent custom emoji in the frequently used section when it is available',
    (tester) async {
      await tester.pumpWidget(
        _buildTestApp(
          allGuildEmojis: [_customEmoji],
          rankedUsageKeys: const ['unicode:thumbsup', 'custom:g1:custom-1'],
          child: const SizedBox(
            width: 400,
            height: 400,
            child: EmojiPickerContent(channelId: 'channel-1'),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Frequently used'), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is CachedEmojiImage && widget.emojiId == 'custom-1',
        ),
        findsWidgets,
      );
      await releaseTestWidgetTree(tester);
    },
  );

  testWidgets(
    'hides a recent custom emoji in the frequently used section when it is not available',
    (tester) async {
      await tester.pumpWidget(
        _buildTestApp(
          allGuildEmojis: const <GuildEmojiEntry>[],
          rankedUsageKeys: const ['unicode:thumbsup', 'custom:g1:custom-1'],
          child: const SizedBox(
            width: 400,
            height: 400,
            child: EmojiPickerContent(channelId: 'channel-1'),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Frequently used'), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is CachedEmojiImage && widget.emojiId == 'custom-1',
        ),
        findsNothing,
      );
      await releaseTestWidgetTree(tester);
    },
  );

  testWidgets(
    'mobile picker requests animated custom emoji assets in the grid',
    (tester) async {
      await tester.pumpWidget(
        _buildTestApp(
          allGuildEmojis: [_animatedCustomEmoji],
          rankedUsageKeys: const <String>[],
          child: const SizedBox(
            width: 400,
            height: 400,
            child: EmojiPickerContent(channelId: 'channel-1', isMobile: true),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      final CachedEmojiImage image = tester.widget(
        find.byWidgetPredicate(
          (widget) =>
              widget is CachedEmojiImage && widget.emojiId == 'custom-animated',
        ),
      );
      expect(image.animated, isTrue);
      expect(image.requestSize, kCustomEmojiPickerFetchSize);
      await releaseTestWidgetTree(tester);
    },
  );

  testWidgets('paints unicode sprites at 32 and custom emotes at 40', (
    tester,
  ) async {
    await tester.pumpWidget(
      _buildTestApp(
        allGuildEmojis: [_customEmoji],
        rankedUsageKeys: const <String>[],
        child: const SizedBox(
          width: 400,
          height: 400,
          child: EmojiPickerContent(channelId: 'channel-1'),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    final Iterable<SpriteEmoji> sprites = tester.widgetList<SpriteEmoji>(
      find.byType(SpriteEmoji),
    );
    expect(sprites, isNotEmpty);
    expect(sprites.every((SpriteEmoji sprite) => sprite.size == 32), isTrue);

    final CachedEmojiImage image = tester.widget(
      find.byWidgetPredicate(
        (widget) => widget is CachedEmojiImage && widget.emojiId == 'custom-1',
      ),
    );
    expect(image.size, 40);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('mobile picker paints unicode at 30 and custom emoji at 33', (
    tester,
  ) async {
    await tester.pumpWidget(
      _buildTestApp(
        allGuildEmojis: [_customEmoji],
        rankedUsageKeys: const <String>[],
        child: const SizedBox(
          width: 402,
          height: 400,
          child: EmojiPickerContent(channelId: 'channel-1', isMobile: true),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    final Iterable<SpriteEmoji> sprites = tester.widgetList<SpriteEmoji>(
      find.byType(SpriteEmoji),
    );
    expect(sprites, isNotEmpty);
    expect(
      sprites.every(
        (SpriteEmoji sprite) => sprite.size == kEmojiPickerMobileUnicodeSize,
      ),
      isTrue,
    );
    final CachedEmojiImage image = tester.widget(
      find.byWidgetPredicate(
        (widget) => widget is CachedEmojiImage && widget.emojiId == 'custom-1',
      ),
    );
    expect(image.size, kEmojiPickerMobileCustomSize);
    expect(find.byIcon(PhosphorIconsBold.caretDown), findsNothing);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('long press opens emoji info sheet for custom emoji', (
    tester,
  ) async {
    await tester.pumpWidget(
      _buildTestApp(
        allGuildEmojis: <GuildEmojiEntry>[_customEmoji],
        rankedUsageKeys: const <String>[],
        child: const SizedBox(
          width: 800,
          height: 600,
          child: EmojiPickerContent(channelId: 'channel-1', isMobile: true),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    final Finder emojiCell = find.bySemanticsLabel('party');
    await tester.scrollUntilVisible(
      emojiCell,
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    final Finder pressTarget = find.descendant(
      of: emojiCell,
      matching: find.byType(FluxerGestureDetector),
    );
    expect(pressTarget, findsOneWidget);

    await tester.longPress(pressTarget);
    await tester.pumpAndSettle();

    expect(find.text(':party:'), findsOneWidget);
    expect(find.text(testL10n.emojiInfoCustomGuildDescription), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('category sidebar buttons expose tooltip labels', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _buildTestApp(
        allGuildEmojis: const <GuildEmojiEntry>[],
        rankedUsageKeys: const <String>[],
        child: const SizedBox(
          width: 400,
          height: 400,
          child: EmojiPickerContent(channelId: 'channel-1'),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    final FluxerLocalizations l10n = lookupFluxerLocalizations(
      const Locale('en', 'US'),
    );
    final Finder railButton = find.descendant(
      of: find.byType(ExpressionCategoryRailIconButton),
      matching: find.byWidgetPredicate(
        (Widget widget) =>
            widget is Semantics &&
            widget.properties.label == l10n.emojiCategoryPeople,
      ),
    );
    expect(railButton, findsOneWidget);
    expect(
      tester.getSemantics(railButton),
      isSemantics(
        label: l10n.emojiCategoryPeople,
        isButton: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
    await releaseTestWidgetTree(tester);
  });

  testWidgets('desktop category headers are expandable headings', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _buildTestApp(
        allGuildEmojis: const <GuildEmojiEntry>[],
        rankedUsageKeys: const <String>[],
        child: const SizedBox(
          width: 400,
          height: 400,
          child: EmojiPickerContent(channelId: 'channel-1'),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    final FluxerLocalizations l10n = lookupFluxerLocalizations(
      const Locale('en', 'US'),
    );
    final Finder header = find.byWidgetPredicate(
      (Widget widget) =>
          widget is Semantics &&
          (widget.properties.header ?? false) &&
          widget.properties.label == l10n.emojiCategoryPeople,
    );
    expect(header, findsOneWidget);
    expect(
      tester.getSemantics(header),
      matchesSemantics(
        label: l10n.emojiCategoryPeople,
        isButton: true,
        isHeader: true,
        hasExpandedState: true,
        isExpanded: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
    await releaseTestWidgetTree(tester);
  });

  testWidgets('desktop picker selects the first emoji and keeps the last '
      'hovered one after the pointer leaves', (tester) async {
    String? hovered;
    await tester.pumpWidget(
      _buildTestApp(
        allGuildEmojis: const <GuildEmojiEntry>[],
        rankedUsageKeys: const <String>['unicode:thumbsup'],
        child: SizedBox(
          width: 400,
          height: 400,
          child: EmojiPickerContent(
            channelId: 'channel-1',
            onHoveredEmojiChanged: (String? name) => hovered = name,
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(hovered, 'thumbsup');

    final TestGesture gesture = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
    );
    await gesture.addPointer(location: Offset.zero);
    addTearDown(gesture.removePointer);
    await gesture.moveTo(tester.getCenter(find.byType(SpriteEmoji).at(3)));
    await tester.pump();
    final String? hoveredInGrid = hovered;

    expect(hoveredInGrid, isNot('thumbsup'));

    await gesture.moveTo(Offset.zero);
    await tester.pump();

    expect(hovered, hoveredInGrid);
    await releaseTestWidgetTree(tester);
  });
}
