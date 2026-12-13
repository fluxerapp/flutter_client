import 'dart:async';
import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/synced_preferences/usage_frecency.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_category_rail_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker_chrome.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/plutonium_upsell_banner.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/emoji_picker_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_picker_preferences_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_usage_provider.dart';
import 'package:fluxer_app/features/chat/utils/composer/emoji_picker_layout_index.dart';
import 'package:fluxer_app/features/chat/utils/composer/emoji_picker_precache.dart';
import 'package:fluxer_app/features/chat/utils/composer/emoji_picker_rendering_policy.dart';
import 'package:fluxer_app/features/chat/utils/composer/emoji_picker_visibility.dart';
import 'package:fluxer_app/features/chat/utils/composer/expression_grid_navigation.dart';
import 'package:fluxer_app/features/emoji/domain/emoji_info_data.dart';
import 'package:fluxer_app/features/emoji/presentation/menus/expression_context_menu.dart';
import 'package:fluxer_app/features/emoji/presentation/sheets/emoji_info_bottom_sheet.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/organized_guild_list_provider.dart';
import 'package:fluxer_app/features/ui/emoji_picker/expression_picker_geometry.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_search.dart';
import 'package:fluxer_app/shared/utils/emoji/image_cache.dart';
import 'package:fluxer_app/shared/utils/emoji/sprite_sheet.dart';
import 'package:fluxer_dart/constants.dart';

const _kGridColumns = 9;
const _kMobileGridColumns = 9;
const _kUnicodeEmojiSize = 32.0;
const _kCustomEmojiSize = 40.0;
const int _kCustomEmojiRequestSize = kCustomEmojiPickerFetchSize;

const Map<String, IconData> _kCategoryIcons = {
  'people': PhosphorIconsFill.smiley,
  'nature': PhosphorIconsFill.leaf,
  'food': PhosphorIconsFill.bowlFood,
  'activity': PhosphorIconsFill.gameController,
  'travel': PhosphorIconsFill.bicycle,
  'objects': PhosphorIconsFill.magnet,
  'symbols': PhosphorIconsFill.heart,
  'flags': PhosphorIconsFill.flag,
};

String _categoryLabel(String category, FluxerLocalizations l10n) =>
    switch (category) {
      'people' => l10n.emojiCategoryPeople,
      'nature' => l10n.emojiCategoryNature,
      'food' => l10n.emojiCategoryFood,
      'activity' => l10n.emojiCategoryActivity,
      'travel' => l10n.emojiCategoryTravel,
      'objects' => l10n.emojiCategoryObjects,
      'symbols' => l10n.emojiCategorySymbols,
      'flags' => l10n.emojiCategoryFlags,
      _ => category,
    };

typedef OnEmojiSelect = void Function(String name, String surrogates);

class EmojiPickerContent extends ConsumerStatefulWidget {
  const EmojiPickerContent({
    this.onSelect,
    this.onHoveredEmojiChanged,
    this.searchQuery = '',
    this.skinTone = '',
    this.isMobile = false,
    this.channelId,
    this.roleIconGuildId,
    this.usageHistory = EmojiUsageHistory.general,
    this.scrollController,
    this.onBackspace,
    this.gridKeyboard,
    this.columnsFromWidth = false,
    super.key,
  });

  final OnEmojiSelect? onSelect;
  final ExpressionGridKeyboard? gridKeyboard;
  final bool columnsFromWidth;
  final VoidCallback? onBackspace;
  final ValueChanged<String?>? onHoveredEmojiChanged;
  final String searchQuery;
  final String skinTone;
  final bool isMobile;
  final String? channelId;
  final String? roleIconGuildId;
  final EmojiUsageHistory usageHistory;
  final ScrollController? scrollController;

  @override
  ConsumerState<EmojiPickerContent> createState() => _EmojiPickerContentState();
}

class _EmojiPickerData {
  const _EmojiPickerData({
    required this.guilds,
    required this.activeGuildId,
    required this.isPremium,
    required this.canUseExternalEmojis,
    required this.allGuildEmojis,
    required this.frecent,
    required this.favoriteItems,
    required this.collapsedCategories,
    required this.guildEmojisByGuild,
  });

  final List<Guild> guilds;
  final String? activeGuildId;
  final bool isPremium;
  final bool canUseExternalEmojis;
  final List<GuildEmojiEntry> allGuildEmojis;
  final List<FrecentEmojiItem> frecent;
  final List<_FavoriteEmojiItem> favoriteItems;
  final List<String> collapsedCategories;
  final Map<Guild, List<GuildEmojiEntry>> guildEmojisByGuild;
}

sealed class _FavoriteEmojiItem {
  const _FavoriteEmojiItem();
}

class _FavoriteUnicodeEmojiItem extends _FavoriteEmojiItem {
  const _FavoriteUnicodeEmojiItem(this.emoji);

  final EmojiEntry emoji;
}

class _FavoriteCustomEmojiItem extends _FavoriteEmojiItem {
  const _FavoriteCustomEmojiItem(this.emoji);

  final GuildEmojiEntry emoji;
}

@immutable
class _HoverState {
  const _HoverState({this.name, this.customEmoji});

  final String? name;
  final GuildEmojiEntry? customEmoji;

  @override
  bool operator ==(Object other) =>
      other is _HoverState &&
      other.name == name &&
      identical(other.customEmoji, customEmoji);

  @override
  int get hashCode => Object.hash(name, customEmoji);
}

class _EmojiPickerContentState extends ConsumerState<EmojiPickerContent>
    with ExpressionGridKeyboardBinding<EmojiPickerContent> {
  ScrollController? _ownedScrollController;
  final _hoverState = ValueNotifier<_HoverState>(const _HoverState());
  final _visibilityNotifier = ValueNotifier<EmojiPickerVisibilityState>(
    const EmojiPickerVisibilityState(),
  );
  final _categoryKeys = <String, GlobalKey>{};
  final _categoryButtonKeys = <String, GlobalKey>{};

  ScrollController get _scrollController =>
      widget.scrollController ??
      (_ownedScrollController ??= ScrollController());

  var _isFirstFrameSettled = false;
  var _didSchedulePrefetch = false;
  var _cancelPrefetch = false;
  var _scrollSettled = true;
  Timer? _scrollSettleTimer;
  double _viewportHeight = 0;
  EmojiPickerLayoutIndex? _layoutIndex;
  List<GuildEmojiEntry>? _searchCustomResults;
  final Set<String> _prefetchedAheadIds = <String>{};
  String? _lastEnsuredCategoryKey;

  static List<Guild>? _cachedGuilds;
  static String? _cachedActiveGuildId;
  static bool? _cachedIsPremium;
  static bool? _cachedCanUseExternalEmojis;
  static List<GuildEmojiEntry>? _cachedAllGuildEmojis;
  static Map<Guild, List<GuildEmojiEntry>>? _cachedGroupedEmojis;
  static List<String>? _cachedFavoriteKeys;
  static Map<Guild, List<GuildEmojiEntry>>? _cachedFavoriteGuildEmojisByGuild;
  static List<_FavoriteEmojiItem>? _cachedFavoriteItems;
  static List<GuildNavbarItem>? _cachedOrganizedItems;
  static String? _cachedPickerGuildsActiveId;
  static List<Guild>? _cachedPickerGuilds;
  static List<String>? _cachedRankedUsageKeys;
  List<String>? _pinnedRanking;
  Map<String, String> _customDisplayNames = const {};
  ({
    String query,
    UsageRanking ranking,
    Map<Guild, List<GuildEmojiEntry>> guildEmojisByGuild,
    ({List<EmojiEntry> unicode, List<GuildEmojiEntry> custom}) results,
  })?
  _cachedSearch;
  static List<String>? _cachedCollapsedSource;
  static Map<Guild, List<GuildEmojiEntry>>? _cachedCollapsedGuilds;
  static List<String>? _cachedCollapsedSectionKeys;
  static Map<Guild, List<GuildEmojiEntry>>? _cachedFrecentSource;
  static List<FrecentEmojiItem>? _cachedFrecent;
  static Map<String, List<EmojiEntry>>? _cachedFrecentUnicode;
  static Map<String, List<EmojiEntry>>? _cachedFavoriteUnicode;
  static List<_FavoriteEmojiItem>? _cachedLayoutFavorites;
  static List<FrecentEmojiItem>? _cachedLayoutFrecent;
  static Map<Guild, List<GuildEmojiEntry>>? _cachedLayoutGuildEmojis;
  static List<String>? _cachedLayoutCollapsed;
  static Map<String, List<EmojiEntry>>? _cachedLayoutUnicode;
  static int? _cachedLayoutColumns;
  static EmojiPickerGridMetrics? _cachedLayoutMetrics;
  static bool? _cachedLayoutIncludeUpsell;
  static EmojiPickerLayoutIndex? _cachedLayoutIndex;

  late final int _upsellPreviewSeed;
  int _widthColumns = _kGridColumns;
  final ExpressionGridNavigator<Object> _nav =
      ExpressionGridNavigator<Object>();
  EmojiPickerLayoutIndex? _navRowsSource;
  bool _defaultSelectionScheduled = false;

  @override
  void initState() {
    super.initState();
    _upsellPreviewSeed = Random().nextInt(0x7fffffff);
    _preloadSkinToneSpriteSheet();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() => _isFirstFrameSettled = true);
      }
    });
    _scrollController.addListener(_handleEmojiPickerScroll);
  }

  void _handleEmojiPickerScroll() {
    _scrollSettled = false;
    _scrollSettleTimer?.cancel();
    _scrollSettleTimer = Timer(kEmojiPickerScrollSettleDelay, () {
      if (!mounted) {
        return;
      }
      _scrollSettled = true;
      _syncPickerVisibility();
      _prefetchAhead();
    });
    _syncPickerVisibility();
  }

  @override
  void didUpdateWidget(covariant EmojiPickerContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.skinTone != widget.skinTone) {
      _preloadSkinToneSpriteSheet();
    }
    if (oldWidget.searchQuery != widget.searchQuery) {
      _nav.reset();
    }
  }

  @override
  ExpressionGridKeyboard? gridKeyboardOf(EmojiPickerContent widget) =>
      widget.gridKeyboard;

  @override
  KeyEventResult handleGridKey(KeyEvent event) => _nav.handleKey(
    event,
    scrollController: _scrollController,
    onHighlight: _highlightNavItem,
    onPick: _pickNavItem,
  );

  void _selectHoveredItem(Object item) {
    _nav.hoveredItem = item;
    _highlightNavItem(item);
  }

  void _scheduleDefaultSelection() {
    if (_defaultSelectionScheduled ||
        !emojiPickerUsesHoverTracking(isMobile: widget.isMobile)) {
      return;
    }
    _defaultSelectionScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _defaultSelectionScheduled = false;
      if (!mounted) {
        return;
      }
      final Object? item = _nav.applyDefaultSelection(widget.searchQuery);
      if (item == null) {
        if (_nav.rows.isEmpty && _hoverState.value != const _HoverState()) {
          _setHoveredEmoji(null);
        }
        return;
      }
      _highlightNavItem(item);
      final ExpressionGridRow<Object> row = _nav.rows.first;
      ensureExpressionGridRowVisible(
        _scrollController,
        top: row.top,
        height: row.height,
      );
    });
  }

  void _highlightNavItem(Object item) {
    if (item is GuildEmojiEntry) {
      _setHoveredEmoji(_displayNameOf(item), customEmoji: item);
    } else if (item is EmojiEntry) {
      _setHoveredEmoji(item.primaryName);
    }
  }

  void _pickNavItem(Object item) {
    if (item is GuildEmojiEntry) {
      _onCustomEmojiSelected(item);
    } else if (item is EmojiEntry) {
      _onEmojiSelected(item);
    }
  }

  List<ExpressionGridRow<Object>> _navRowsForLayout(
    EmojiPickerLayoutIndex index,
  ) {
    final List<ExpressionGridRow<Object>> rows = <ExpressionGridRow<Object>>[];
    for (var i = 0; i < index.entries.length; i++) {
      final EmojiPickerLayoutEntry entry = index.entries[i];
      final List<Object>? items = switch (entry) {
        EmojiPickerCustomEmojiRowEntry(:final emojis) => emojis,
        EmojiPickerUnicodeEmojiRowEntry(:final emojis) => emojis,
        EmojiPickerFavoriteEmojiRowEntry(:final items) => <Object>[
          for (final EmojiPickerFavoriteRowItem item in items)
            switch (item) {
              EmojiPickerFavoriteUnicodeRowItem(:final emoji) => emoji,
              EmojiPickerFavoriteCustomRowItem(:final emoji) => emoji,
            },
        ],
        EmojiPickerFrecentEmojiRowEntry(:final items) => <Object>[
          for (final FrecentEmojiItem item in items)
            switch (item) {
              FrecentUnicodeEmoji(:final emoji) => emoji,
              FrecentCustomEmoji(:final emoji) => emoji,
            },
        ],
        _ => null,
      };
      if (items == null || items.isEmpty) {
        continue;
      }
      rows.add(
        ExpressionGridRow<Object>(
          top: index.entryTop(i),
          height: entry.height,
          items: items,
        ),
      );
    }
    return rows;
  }

  void _preloadSkinToneSpriteSheet() {
    unawaited(EmojiSpriteSheet.preload());
    if (widget.skinTone.isNotEmpty) {
      unawaited(EmojiSpriteSheet.preload(skinTone: widget.skinTone));
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleEmojiPickerScroll);
    _scrollSettleTimer?.cancel();
    _cancelPrefetch = true;
    _visibilityNotifier.dispose();
    _ownedScrollController?.dispose();
    _hoverState.dispose();
    super.dispose();
  }

  int get _columns => widget.isMobile
      ? _kMobileGridColumns
      : widget.columnsFromWidth
      ? _widthColumns
      : _kGridColumns;

  EmojiPickerGridMetrics get _metrics => widget.isMobile
      ? EmojiPickerGridMetrics.mobile
      : EmojiPickerGridMetrics.standard;

  double get _rowHeight => _metrics.rowHeight;

  double get _unicodeEmojiSize =>
      widget.isMobile ? kEmojiPickerMobileUnicodeSize : _kUnicodeEmojiSize;

  double get _customEmojiSize =>
      widget.isMobile ? kEmojiPickerMobileCustomSize : _kCustomEmojiSize;

  double get _gridHorizontalPadding =>
      widget.isMobile ? kEmojiPickerMobileHorizontalPadding : 8;

  void _setHoveredEmoji(String? name, {GuildEmojiEntry? customEmoji}) {
    _hoverState.value = _HoverState(name: name, customEmoji: customEmoji);
    widget.onHoveredEmojiChanged?.call(name);
  }

  GlobalKey _keyForCategoryButton(String category) =>
      _categoryButtonKeys.putIfAbsent(
        category,
        () => GlobalKey(debugLabel: 'emoji-cat-btn-$category'),
      );

  GlobalKey _keyForCategory(String category) => _categoryKeys.putIfAbsent(
    category,
    () => GlobalKey(debugLabel: 'emoji-cat-$category'),
  );

  Map<Guild, List<GuildEmojiEntry>> _groupedEmojisFor({
    required List<Guild> guilds,
    required String? activeGuildId,
    required bool isPremium,
    required bool canUseExternalEmojis,
    required List<GuildEmojiEntry> allGuildEmojis,
  }) {
    final cached = _cachedGroupedEmojis;
    if (cached != null &&
        identical(_cachedGuilds, guilds) &&
        _cachedActiveGuildId == activeGuildId &&
        _cachedIsPremium == isPremium &&
        _cachedCanUseExternalEmojis == canUseExternalEmojis &&
        identical(_cachedAllGuildEmojis, allGuildEmojis)) {
      return cached;
    }
    final grouped = guildEmojiEntriesForPicker(
      guilds: guilds,
      emojis: allGuildEmojis,
      activeGuildId: activeGuildId,
      isPremium: isPremium,
      canUseExternalEmojis: canUseExternalEmojis,
    );
    _cachedGuilds = guilds;
    _cachedActiveGuildId = activeGuildId;
    _cachedIsPremium = isPremium;
    _cachedCanUseExternalEmojis = canUseExternalEmojis;
    _cachedAllGuildEmojis = allGuildEmojis;
    _cachedGroupedEmojis = grouped;
    return grouped;
  }

  List<Guild> _guildsFor({
    required List<GuildNavbarItem> organized,
    required String? activeGuildId,
  }) {
    final cached = _cachedPickerGuilds;
    if (cached != null &&
        identical(_cachedOrganizedItems, organized) &&
        _cachedPickerGuildsActiveId == activeGuildId) {
      return cached;
    }
    final guilds = guildsForExpressionPicker(
      organized: organized,
      activeGuildId: activeGuildId,
    );
    _cachedOrganizedItems = organized;
    _cachedPickerGuildsActiveId = activeGuildId;
    _cachedPickerGuilds = guilds;
    return guilds;
  }

  List<FrecentEmojiItem> _frecentFor({
    required List<String> rankedUsageKeys,
    required Map<Guild, List<GuildEmojiEntry>> guildEmojisByGuild,
  }) {
    final unicodeCategories = EmojiRegistry.categories;
    final cached = _cachedFrecent;
    if (cached != null &&
        identical(_cachedFrecentUnicode, unicodeCategories) &&
        identical(_cachedRankedUsageKeys, rankedUsageKeys) &&
        identical(_cachedFrecentSource, guildEmojisByGuild)) {
      return cached;
    }
    final customEmojisById = <String, GuildEmojiEntry>{
      for (final GuildEmojiEntry emoji in guildEmojisByGuild.values.expand(
        (emojis) => emojis,
      ))
        emoji.id: emoji,
    };
    final frecent = buildPickerFrecentEmojis(
      rankedUsageKeys: rankedUsageKeys,
      availableCustomEmojisById: customEmojisById,
    );
    _cachedFrecentUnicode = unicodeCategories;
    _cachedRankedUsageKeys = rankedUsageKeys;
    _cachedFrecentSource = guildEmojisByGuild;
    _cachedFrecent = frecent;
    return frecent;
  }

  String _displaySurrogatesFor(EmojiEntry emoji) {
    if (widget.skinTone.isNotEmpty && emoji.hasDiversity) {
      return EmojiRegistry.resolveSkinToneSurrogates(emoji, widget.skinTone);
    }
    return emoji.surrogates;
  }

  void _onEmojiSelected(EmojiEntry emoji) {
    final surrogates = _displaySurrogatesFor(emoji);
    widget.onSelect?.call(emoji.primaryName, surrogates);
  }

  void _onCustomEmojiSelected(GuildEmojiEntry emoji) {
    widget.onSelect?.call(_displayNameOf(emoji), emoji.markdown);
  }

  String _displayNameOf(GuildEmojiEntry emoji) =>
      customEmojiDisplayName(emoji, _customDisplayNames);

  ({List<EmojiEntry> unicode, List<GuildEmojiEntry> custom}) _searchResults(
    _EmojiPickerData data,
  ) {
    final String query = normalizeEmojiSearchQuery(widget.searchQuery);
    final UsageRanking ranking =
        ref.watch(emojiUsageRankingProvider(widget.usageHistory)).value ??
        UsageRanking.empty;
    final cached = _cachedSearch;
    if (cached != null &&
        cached.query == query &&
        identical(cached.ranking, ranking) &&
        identical(cached.guildEmojisByGuild, data.guildEmojisByGuild)) {
      return cached.results;
    }
    final results = (
      unicode: searchEmojis(
        EmojiRegistry.allEmojis,
        query: query,
        names: (EmojiEntry e) => e.names,
        namesLower: (EmojiEntry e) => e.namesLower,
        keywordsLower: (EmojiEntry e) => e.keywordsLower,
        usageScore: (EmojiEntry e) =>
            emojiUsageScoreForKey(ranking, unicodeEmojiFavoriteKey(e)),
      ),
      custom: searchEmojis(
        data.guildEmojisByGuild.values.expand((e) => e),
        query: query,
        names: (GuildEmojiEntry e) => <String>[_displayNameOf(e)],
        namesLower: (GuildEmojiEntry e) => <String>[
          _displayNameOf(e).toLowerCase(),
        ],
        usageScore: (GuildEmojiEntry e) =>
            emojiUsageScoreForKey(ranking, e.favoriteKey),
      ),
    );
    _cachedSearch = (
      query: query,
      ranking: ranking,
      guildEmojisByGuild: data.guildEmojisByGuild,
      results: results,
    );
    return results;
  }

  List<String> _pinnedRankedUsageKeys({required bool watch}) {
    final List<String>? pinned = _pinnedRanking;
    if (pinned != null) {
      return pinned;
    }
    final provider = rankedEmojiUsageKeysProvider(widget.usageHistory);
    final AsyncValue<List<String>> ranking = watch
        ? ref.watch(provider)
        : ref.read(provider);
    final List<String>? value = ranking.value;
    if (value == null) {
      return const <String>[];
    }
    return _pinnedRanking = value;
  }

  List<String> _collapsedSectionKeys(
    List<String> collapsed,
    Map<Guild, List<GuildEmojiEntry>> guildEmojisByGuild,
  ) {
    final cached = _cachedCollapsedSectionKeys;
    if (cached != null &&
        identical(_cachedCollapsedSource, collapsed) &&
        identical(_cachedCollapsedGuilds, guildEmojisByGuild)) {
      return cached;
    }
    final Set<String> guildIds = {
      for (final Guild guild in guildEmojisByGuild.keys) guild.id,
    };
    final List<String> keys = [
      for (final String id in collapsed)
        if (guildIds.contains(id)) 'guild-$id' else id,
    ];
    _cachedCollapsedSource = collapsed;
    _cachedCollapsedGuilds = guildEmojisByGuild;
    _cachedCollapsedSectionKeys = keys;
    return keys;
  }

  void _showEmojiMenu(EmojiInfoData emoji, TapUpDetails details) {
    unawaited(
      showEmojiContextMenu(
        context,
        position: details.globalPosition,
        emoji: emoji,
      ),
    );
  }

  void _showUnicodeEmojiActions(EmojiEntry emoji) {
    if (!widget.isMobile) {
      return;
    }
    openEmojiInfoBottomSheet(
      context,
      emoji: EmojiInfoData.fromEmojiEntry(emoji),
    );
  }

  void _showCustomEmojiActions(GuildEmojiEntry emoji) {
    if (!widget.isMobile) {
      return;
    }
    openEmojiInfoBottomSheet(
      context,
      emoji: EmojiInfoData.fromGuildEmoji(emoji),
    );
  }

  _EmojiPickerData _watchPickerData() {
    ref.watch(emojiRegistryLoadedProvider);
    final String? roleIconGuildId = widget.roleIconGuildId;
    final String? activeGuildId =
        roleIconGuildId ?? resolveGuildIdForChannel(ref, widget.channelId);
    final guilds = roleIconGuildId != null
        ? _guildsFor(
            organized: ref.watch(organizedGuildListProvider),
            activeGuildId: roleIconGuildId,
          ).where((Guild guild) => guild.id == roleIconGuildId).toList()
        : _guildsFor(
            organized: ref.watch(organizedGuildListProvider),
            activeGuildId: activeGuildId,
          );
    final bool hasGlobalExpressions = ref.watch(
      instanceFeatureEnabledProvider(LimitKeys.featureGlobalExpressions),
    );
    final canUseExternalEmojis = _watchCanUseExternalEmojis();
    final allGuildEmojis =
        ref.watch(allGuildEmojisForPickerProvider).value ?? const [];
    _customDisplayNames = buildCustomEmojiDisplayNames(
      emojis: allGuildEmojis,
      guildIds: [for (final Guild guild in guilds) guild.id],
      activeGuildId: activeGuildId,
      reservedNamesLower: EmojiRegistry.reservedNamesLower,
    );
    final favoriteKeys =
        ref.watch(favoriteEmojiKeysProvider).value ?? const <String>[];
    final guildEmojisByGuild = _groupedEmojisFor(
      guilds: guilds,
      activeGuildId: activeGuildId,
      isPremium: hasGlobalExpressions,
      canUseExternalEmojis: canUseExternalEmojis,
      allGuildEmojis: allGuildEmojis,
    );
    final collapsedCategories = widget.isMobile
        ? const <String>[]
        : _collapsedSectionKeys(
            ref.watch(collapsedEmojiPickerCategoriesProvider).value ??
                const <String>[],
            guildEmojisByGuild,
          );
    final rankedUsageKeys = _pinnedRankedUsageKeys(watch: true);
    final frecent = roleIconGuildId != null
        ? const <FrecentEmojiItem>[]
        : _frecentFor(
            rankedUsageKeys: rankedUsageKeys,
            guildEmojisByGuild: guildEmojisByGuild,
          );
    final favoriteItems = roleIconGuildId != null
        ? const <_FavoriteEmojiItem>[]
        : _favoriteEmojiItems(favoriteKeys, guildEmojisByGuild);

    return _EmojiPickerData(
      guilds: guilds,
      activeGuildId: activeGuildId,
      isPremium: hasGlobalExpressions,
      canUseExternalEmojis: canUseExternalEmojis,
      allGuildEmojis: allGuildEmojis,
      frecent: frecent,
      favoriteItems: favoriteItems,
      collapsedCategories: collapsedCategories,
      guildEmojisByGuild: guildEmojisByGuild,
    );
  }

  bool _watchCanUseExternalEmojis() {
    final channelId = widget.channelId;
    if (channelId == null || channelId.isEmpty) {
      return true;
    }
    return watchChannelMessagePermissionsForComposer(
      ref,
      channelId,
    ).canUseExternalEmojis;
  }

  List<_FavoriteEmojiItem> _favoriteEmojiItems(
    List<String> favoriteKeys,
    Map<Guild, List<GuildEmojiEntry>> guildEmojisByGuild,
  ) {
    final unicodeCategories = EmojiRegistry.categories;
    final cached = _cachedFavoriteItems;
    if (cached != null &&
        identical(_cachedFavoriteUnicode, unicodeCategories) &&
        identical(_cachedFavoriteKeys, favoriteKeys) &&
        identical(_cachedFavoriteGuildEmojisByGuild, guildEmojisByGuild)) {
      return cached;
    }
    _cachedFavoriteUnicode = unicodeCategories;

    if (favoriteKeys.isEmpty) {
      _cachedFavoriteKeys = favoriteKeys;
      _cachedFavoriteGuildEmojisByGuild = guildEmojisByGuild;
      _cachedFavoriteItems = const <_FavoriteEmojiItem>[];
      return const <_FavoriteEmojiItem>[];
    }
    final Set<String> favorites = favoriteKeys.toSet();
    final items = <_FavoriteEmojiItem>[
      for (final EmojiEntry emoji in EmojiRegistry.allEmojis)
        if (favorites.contains(unicodeEmojiFavoriteKey(emoji)))
          _FavoriteUnicodeEmojiItem(emoji),
      for (final GuildEmojiEntry emoji in guildEmojisByGuild.values.expand(
        (entry) => entry,
      ))
        if (favorites.contains(emoji.favoriteKey))
          _FavoriteCustomEmojiItem(emoji),
    ];
    _cachedFavoriteKeys = favoriteKeys;
    _cachedFavoriteGuildEmojisByGuild = guildEmojisByGuild;
    _cachedFavoriteItems = items;
    return items;
  }

  List<EmojiPickerFavoriteRowItem> _favoriteRowItems(
    List<_FavoriteEmojiItem> items,
  ) {
    return items
        .map(
          (item) => switch (item) {
            _FavoriteUnicodeEmojiItem(:final emoji) =>
              EmojiPickerFavoriteUnicodeRowItem(emoji),
            _FavoriteCustomEmojiItem(:final emoji) =>
              EmojiPickerFavoriteCustomRowItem(emoji),
          },
        )
        .toList(growable: false);
  }

  List<MapEntry<String, List<GuildEmojiEntry>>> _guildSections(
    _EmojiPickerData data,
  ) {
    return data.guildEmojisByGuild.entries
        .map((entry) => MapEntry('guild-${entry.key.id}', entry.value))
        .toList(growable: false);
  }

  List<GuildEmojiEntry> _customEmojisFromFavorites(
    List<_FavoriteEmojiItem> items,
  ) {
    return items
        .whereType<_FavoriteCustomEmojiItem>()
        .map((item) => item.emoji)
        .toList(growable: false);
  }

  List<GuildEmojiEntry> _customEmojisFromFrecent(List<FrecentEmojiItem> items) {
    return items
        .whereType<FrecentCustomEmoji>()
        .map((item) => item.emoji)
        .toList(growable: false);
  }

  EmojiPickerLayoutIndex _buildLayoutIndex({
    required _EmojiPickerData data,
    required bool includeUpsell,
  }) {
    final unicodeCategories = EmojiRegistry.categories;
    final cached = _cachedLayoutIndex;
    if (cached != null &&
        identical(_cachedLayoutUnicode, unicodeCategories) &&
        identical(_cachedLayoutFavorites, data.favoriteItems) &&
        identical(_cachedLayoutFrecent, data.frecent) &&
        identical(_cachedLayoutGuildEmojis, data.guildEmojisByGuild) &&
        identical(_cachedLayoutCollapsed, data.collapsedCategories) &&
        _cachedLayoutColumns == _columns &&
        identical(_cachedLayoutMetrics, _metrics) &&
        _cachedLayoutIncludeUpsell == includeUpsell) {
      return cached;
    }
    final index = buildEmojiPickerLayoutIndex(
      unicodeCategories: unicodeCategories,
      favoriteItems: _favoriteRowItems(data.favoriteItems),
      frecentItems: data.frecent,
      guildSections: _guildSections(data),
      collapsedCategories: data.collapsedCategories,
      columns: _columns,
      includeUpsell: includeUpsell,
      metrics: _metrics,
    );
    _cachedLayoutUnicode = unicodeCategories;
    _cachedLayoutFavorites = data.favoriteItems;
    _cachedLayoutFrecent = data.frecent;
    _cachedLayoutGuildEmojis = data.guildEmojisByGuild;
    _cachedLayoutCollapsed = data.collapsedCategories;
    _cachedLayoutColumns = _columns;
    _cachedLayoutMetrics = _metrics;
    _cachedLayoutIncludeUpsell = includeUpsell;
    _cachedLayoutIndex = index;
    return index;
  }

  void _schedulePrefetch(_EmojiPickerData data) {
    if (_didSchedulePrefetch) {
      return;
    }
    _didSchedulePrefetch = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) {
        return;
      }
      await prefetchEmojiPickerForGuildContext(
        context: context,
        allGuildEmojis: data.allGuildEmojis,
        activeGuildId: data.activeGuildId,
        favoriteCustomEmojis: _customEmojisFromFavorites(data.favoriteItems),
        frecentCustomEmojis: _customEmojisFromFrecent(data.frecent),
        isMobile: widget.isMobile,
        isCancelled: () => _cancelPrefetch,
      );
    });
  }

  void _trackEmojiGrid({
    required double viewportHeight,
    EmojiPickerLayoutIndex? layoutIndex,
    List<GuildEmojiEntry>? searchCustomResults,
  }) {
    _viewportHeight = viewportHeight;
    _layoutIndex = layoutIndex;
    _searchCustomResults = searchCustomResults;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _syncPickerVisibility();
      }
    });
  }

  bool get _isScrollSettled => _scrollSettled;

  void _syncPickerVisibility() {
    if (!_scrollController.hasClients || _viewportHeight <= 0) {
      return;
    }
    final double scrollOffset = _scrollController.offset;
    final bool scrollSettled = _isScrollSettled;
    final int maxAnimated = emojiPickerMaxAnimatedEmojis(
      columns: _columns,
      viewportHeight: _viewportHeight,
      cellSize: _rowHeight,
    );
    final Set<String> animatedIds = _searchCustomResults != null
        ? animatedCustomEmojiIdsForSearchGrid(
            customResults: _searchCustomResults!,
            columns: _columns,
            scrollOffset: scrollOffset,
            viewportHeight: _viewportHeight,
            maxAnimated: maxAnimated,
            scrollSettled: scrollSettled,
            verticalPadding: widget.isMobile ? 12 : 4,
            rowHeight: _rowHeight,
          )
        : _layoutIndex?.animatedCustomEmojiIds(
                scrollOffset: scrollOffset,
                viewportHeight: _viewportHeight,
                maxAnimated: maxAnimated,
                scrollSettled: scrollSettled,
              ) ??
              const <String>{};
    final String? activeCategoryKey = _searchCustomResults == null
        ? _layoutIndex?.activeCategoryKey(scrollOffset)
        : null;
    final EmojiPickerVisibilityState next = EmojiPickerVisibilityState(
      animatedCustomEmojiIds: animatedIds,
      activeCategoryKey: activeCategoryKey,
    );
    if (next == _visibilityNotifier.value) {
      return;
    }
    _visibilityNotifier.value = next;
    _ensureActiveCategoryVisible(activeCategoryKey);
  }

  void _ensureActiveCategoryVisible(String? categoryKey) {
    if (!widget.isMobile || categoryKey == null) {
      return;
    }
    if (_lastEnsuredCategoryKey == categoryKey) {
      return;
    }
    _lastEnsuredCategoryKey = categoryKey;
    final BuildContext? buttonContext =
        _categoryButtonKeys[categoryKey]?.currentContext;
    if (buttonContext == null) {
      _lastEnsuredCategoryKey = null;
      return;
    }
    Scrollable.ensureVisible(
      buttonContext,
      duration: context.motion.normal,
      alignment: 0.5,
      curve: Curves.easeOut,
    );
  }

  void _prefetchAhead() {
    if (!mounted || _layoutIndex == null || _searchCustomResults != null) {
      return;
    }
    final List<GuildEmojiEntry> ahead = _layoutIndex!
        .customEmojisAhead(
          scrollOffset: _scrollController.offset,
          viewportHeight: _viewportHeight,
          count: kEmojiPickerScrollAheadCount,
        )
        .where((GuildEmojiEntry emoji) => _prefetchedAheadIds.add(emoji.id))
        .toList(growable: false);
    if (ahead.isEmpty) {
      return;
    }
    unawaited(
      prefetchEmojiPickerCustomEmojis(
        context: context,
        emojis: ahead,
        prefetchAnimated: emojiPickerPrefetchAnimatedUrls(
          isMobile: widget.isMobile,
        ),
        isCancelled: () => _cancelPrefetch,
        limit: ahead.length,
      ),
    );
  }

  void _scrollToCategory(String category) {
    _lastEnsuredCategoryKey = category;
    if (!_scrollController.hasClients) {
      return;
    }
    final double? top = _layoutIndex?.headerTop(category);
    if (top == null) {
      return;
    }
    final ScrollPosition position = _scrollController.position;
    final double target = top.clamp(0.0, position.maxScrollExtent);
    if (MediaQuery.disableAnimationsOf(context)) {
      _scrollController.jumpTo(target);
      return;
    }
    _scrollController.animateTo(
      target,
      duration: context.motion.panel,
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(favoritesEnabledProvider);
    final colors = context.colors;
    final data = _watchPickerData();
    _schedulePrefetch(data);

    if (widget.isMobile) {
      return Column(
        children: [
          Expanded(
            child: RepaintBoundary(
              child: _buildEmojiGrid(context, colors, data),
            ),
          ),
          _buildMobileCategoryBar(context, colors, data),
        ],
      );
    }

    return Row(
      children: [
        _buildDesktopCategorySidebar(context, colors, data),
        Expanded(
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              if (widget.columnsFromWidth) {
                _widthColumns = expressionPickerGridColumns(
                  constraints.maxWidth - _gridHorizontalPadding * 2,
                );
              }
              return Column(
                children: [
                  Expanded(
                    child: RepaintBoundary(
                      child: _buildEmojiGrid(context, colors, data),
                    ),
                  ),
                  if (widget.roleIconGuildId == null)
                    _buildInspector(context, colors),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildUpsellBanner(BuildContext context, _EmojiPickerData data) {
    final lockedGuilds = data.guilds
        .where((guild) => guild.id != data.activeGuildId)
        .toList();
    if (lockedGuilds.isEmpty) {
      return const SizedBox.shrink();
    }
    final allLockedEmojis = lockedGuildEmojiEntriesForUpsell(
      guilds: data.guilds,
      emojis: data.allGuildEmojis,
      activeGuildId: data.activeGuildId,
      isPremium: data.isPremium,
      canUseExternalEmojis: data.canUseExternalEmojis,
    );
    if (allLockedEmojis.isEmpty) {
      return const SizedBox.shrink();
    }
    final previewEmojis = pickRandomItems<GuildEmojiEntry>(
      allLockedEmojis,
      4,
      _upsellPreviewSeed,
    );
    return PlutoniumUpsellBanner(
      lockedEmojiCount: allLockedEmojis.length,
      lockedGuilds: lockedGuilds,
      previewEmojis: previewEmojis,
    );
  }

  Widget _buildEmojiGrid(
    BuildContext context,
    FluxerColorTheme colors,
    _EmojiPickerData data,
  ) {
    final Widget grid = widget.searchQuery.isNotEmpty
        ? _buildSearchResults(context, colors, data)
        : _buildCategoryGrid(context, colors, data);
    return EmojiPickerVisibilityScope(
      notifier: _visibilityNotifier,
      child: grid,
    );
  }

  Widget _buildSearchResults(
    BuildContext context,
    FluxerColorTheme colors,
    _EmojiPickerData data,
  ) {
    final ({List<EmojiEntry> unicode, List<GuildEmojiEntry> custom}) results =
        _searchResults(data);
    final List<EmojiEntry> unicodeResults = results.unicode;
    final List<GuildEmojiEntry> customResults = results.custom;

    if (unicodeResults.isEmpty && customResults.isEmpty) {
      _navRowsSource = null;
      _nav.rows = const [];
      _scheduleDefaultSelection();
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PhosphorIcon(
              PhosphorIconsDuotone.smileySad,
              size: 42,
              color: colors.textPrimaryMuted.withValues(alpha: 0.7),
            ),
            const SizedBox(height: 8),
            Text(
              FluxerLocalizations.of(context).emojiSearchEmpty,
              style: context.textStyles.bodySmall.copyWith(
                color: colors.textPrimaryMuted.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      );
    }

    final totalCount = customResults.length + unicodeResults.length;
    _navRowsSource = null;
    _nav.rows = chunkExpressionGridRows<Object>(
      <Object>[...customResults, ...unicodeResults],
      columns: _columns,
      top: widget.isMobile ? 12 : 4,
      rowHeight: _rowHeight,
    );
    _scheduleDefaultSelection();
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        _trackEmojiGrid(
          viewportHeight: constraints.maxHeight,
          searchCustomResults: customResults,
        );
        return GridView.builder(
          scrollCacheExtent: ScrollCacheExtent.pixels(
            _isFirstFrameSettled
                ? emojiPickerCacheExtent(rowHeight: _rowHeight)
                : 0,
          ),
          controller: _scrollController,
          addAutomaticKeepAlives: false,
          padding: EdgeInsets.fromLTRB(
            _gridHorizontalPadding,
            widget.isMobile ? 12 : 4,
            _gridHorizontalPadding,
            4,
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: _columns,
            mainAxisExtent: _rowHeight,
          ),
          itemCount: totalCount,
          itemBuilder: (context, i) {
            if (i < customResults.length) {
              return _buildCustomEmojiCell(customResults[i], colors);
            }
            return _buildEmojiCell(
              unicodeResults[i - customResults.length],
              colors,
            );
          },
        );
      },
    );
  }

  Widget _buildCategoryGrid(
    BuildContext context,
    FluxerColorTheme colors,
    _EmojiPickerData data,
  ) {
    final shouldBuildUpsell = emojiPickerShouldBuildUpsell(
      isPremium: data.isPremium,
      hasSearchQuery: widget.searchQuery.isNotEmpty,
      isFirstFrameSettled: _isFirstFrameSettled,
    );
    final EmojiPickerLayoutIndex layoutIndex = _buildLayoutIndex(
      data: data,
      includeUpsell: shouldBuildUpsell,
    );
    if (!identical(_navRowsSource, layoutIndex)) {
      _navRowsSource = layoutIndex;
      _nav.rows = _navRowsForLayout(layoutIndex);
    }
    _scheduleDefaultSelection();

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        _trackEmojiGrid(
          viewportHeight: constraints.maxHeight,
          layoutIndex: layoutIndex,
        );
        return CustomScrollView(
          scrollCacheExtent: ScrollCacheExtent.pixels(
            _isFirstFrameSettled
                ? emojiPickerCacheExtent(rowHeight: _rowHeight)
                : 0,
          ),
          controller: _scrollController,
          slivers: [
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: _gridHorizontalPadding),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) => _buildLayoutEntry(
                    context,
                    layoutIndex.entries[index],
                    colors,
                    data,
                    shouldBuildUpsell: shouldBuildUpsell,
                  ),
                  childCount: layoutIndex.entries.length,
                  addAutomaticKeepAlives: false,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLayoutEntry(
    BuildContext context,
    EmojiPickerLayoutEntry entry,
    FluxerColorTheme colors,
    _EmojiPickerData data, {
    required bool shouldBuildUpsell,
  }) {
    return switch (entry) {
      EmojiPickerTopPaddingEntry(:final height) => SizedBox(height: height),
      EmojiPickerUpsellEntry() =>
        shouldBuildUpsell
            ? _buildUpsellBanner(context, data)
            : const SizedBox.shrink(),
      EmojiPickerSectionGapEntry(:final height) => SizedBox(height: height),
      EmojiPickerSectionHeaderEntry(:final categoryKey, :final height) =>
        KeyedSubtree(
          key: _keyForCategory(categoryKey),
          child: widget.isMobile
              ? _buildMobileCategoryHeader(
                  categoryKey,
                  height: height,
                  labelOverride: _headerLabelOverride(categoryKey, data),
                )
              : _buildCategoryHeader(
                  categoryKey,
                  colors,
                  data.collapsedCategories,
                  labelOverride: _headerLabelOverride(categoryKey, data),
                  guild: _headerGuild(categoryKey, data),
                ),
        ),
      EmojiPickerCustomEmojiRowEntry(:final emojis, :final height) => SizedBox(
        height: height,
        child: Row(
          children: [
            for (final GuildEmojiEntry emoji in emojis)
              Expanded(child: _buildCustomEmojiCell(emoji, colors)),
            for (var index = emojis.length; index < _columns; index++)
              const Expanded(child: SizedBox.shrink()),
          ],
        ),
      ),
      EmojiPickerUnicodeEmojiRowEntry(:final emojis, :final height) => SizedBox(
        height: height,
        child: Row(
          children: [
            for (final EmojiEntry emoji in emojis)
              Expanded(child: _buildEmojiCell(emoji, colors)),
            for (var index = emojis.length; index < _columns; index++)
              const Expanded(child: SizedBox.shrink()),
          ],
        ),
      ),
      EmojiPickerFavoriteEmojiRowEntry(:final items, :final height) => SizedBox(
        height: height,
        child: Row(
          children: [
            for (final EmojiPickerFavoriteRowItem item in items)
              Expanded(child: _buildFavoriteRowCell(item, colors)),
            for (var index = items.length; index < _columns; index++)
              const Expanded(child: SizedBox.shrink()),
          ],
        ),
      ),
      EmojiPickerFrecentEmojiRowEntry(:final items, :final height) => SizedBox(
        height: height,
        child: Row(
          children: [
            for (final FrecentEmojiItem item in items)
              Expanded(child: _buildFrecentRowCell(item, colors)),
            for (var index = items.length; index < _columns; index++)
              const Expanded(child: SizedBox.shrink()),
          ],
        ),
      ),
    };
  }

  String? _headerLabelOverride(String categoryKey, _EmojiPickerData data) {
    if (!categoryKey.startsWith('guild-')) {
      return null;
    }
    final String guildId = categoryKey.substring('guild-'.length);
    for (final MapEntry<Guild, List<GuildEmojiEntry>> entry
        in data.guildEmojisByGuild.entries) {
      if (entry.key.id == guildId) {
        return entry.key.name;
      }
    }
    return null;
  }

  Guild? _headerGuild(String categoryKey, _EmojiPickerData data) {
    if (!categoryKey.startsWith('guild-')) {
      return null;
    }
    final String guildId = categoryKey.substring('guild-'.length);
    for (final Guild guild in data.guildEmojisByGuild.keys) {
      if (guild.id == guildId) {
        return guild;
      }
    }
    return null;
  }

  Widget _buildFavoriteRowCell(
    EmojiPickerFavoriteRowItem item,
    FluxerColorTheme colors,
  ) {
    return switch (item) {
      EmojiPickerFavoriteUnicodeRowItem(:final emoji) => _buildEmojiCell(
        emoji,
        colors,
      ),
      EmojiPickerFavoriteCustomRowItem(:final emoji) => _buildCustomEmojiCell(
        emoji,
        colors,
      ),
    };
  }

  Widget _buildFrecentRowCell(FrecentEmojiItem item, FluxerColorTheme colors) {
    return switch (item) {
      FrecentUnicodeEmoji(:final emoji) => _buildEmojiCell(emoji, colors),
      FrecentCustomEmoji(:final emoji) => _buildCustomEmojiCell(emoji, colors),
    };
  }

  bool get _pinnedFavorites => ref.read(favoritesEnabledProvider);

  String _sectionLabel(String category, {String? labelOverride}) {
    final l10n = FluxerLocalizations.of(context);
    return labelOverride ??
        switch (category) {
          'favorites' =>
            _pinnedFavorites ? l10n.favoriteItemsPinned : l10n.favoritesTitle,
          'frequently-used' => l10n.emojiFrequentlyUsed,
          _ => _categoryLabel(category, l10n),
        };
  }

  Widget _buildMobileCategoryHeader(
    String category, {
    required double height,
    String? labelOverride,
  }) {
    return ExpressionSectionHeader(
      label: _sectionLabel(category, labelOverride: labelOverride),
      height: height,
      textTop: 9,
      horizontalInset: 5.5,
    );
  }

  Widget _buildCategoryHeader(
    String category,
    FluxerColorTheme colors,
    List<String> collapsedCategories, {
    String? labelOverride,
    Guild? guild,
  }) {
    final isCollapsed = collapsedCategories.contains(category);
    final label = _sectionLabel(category, labelOverride: labelOverride);
    final leadingIcon = guild != null
        ? ExpressionGuildIcon(guild: guild, size: 16)
        : category == 'favorites'
        ? PhosphorIcon(
            _pinnedFavorites
                ? PhosphorIconsFill.pushPin
                : PhosphorIconsFill.star,
            size: 16,
            color: colors.textPrimaryMuted,
          )
        : category == 'frequently-used'
        ? PhosphorIcon(
            PhosphorIconsFill.clock,
            size: 16,
            color: colors.textPrimaryMuted,
          )
        : null;

    void toggle() => unawaited(
      ref
          .read(collapsedEmojiPickerCategoriesProvider.notifier)
          .toggle(category),
    );

    return Semantics(
      button: true,
      header: true,
      expanded: !isCollapsed,
      label: label,
      onTap: toggle,
      excludeSemantics: true,
      child: FluxerGestureDetector(
        onTap: toggle,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              if (leadingIcon != null) ...[
                leadingIcon,
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: context.textStyles.categoryName.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.textPrimaryMuted,
                ),
              ),
              const SizedBox(width: 8),
              AnimatedRotation(
                turns: !isCollapsed
                    ? 0
                    : Directionality.of(context) == TextDirection.rtl
                    ? 0.25
                    : -0.25,
                duration: context.motion.panel,
                child: PhosphorIcon(
                  PhosphorIconsBold.caretDown,
                  size: 12,
                  color: colors.textPrimaryMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmojiCell(EmojiEntry emoji, FluxerColorTheme colors) {
    final hasTone = widget.skinTone.isNotEmpty && emoji.hasDiversity;
    final usesHover = emojiPickerUsesHoverTracking(isMobile: widget.isMobile);
    final String surrogates = hasTone
        ? EmojiRegistry.resolveSkinToneSurrogates(emoji, widget.skinTone)
        : emoji.surrogates;
    final sprite = hasTone
        ? SpriteEmoji(
            emoji: surrogates,
            index: emoji.spriteIndex,
            diversityIndex: emoji.diversityIndex,
            size: _unicodeEmojiSize,
            skinTone: widget.skinTone,
          )
        : SpriteEmoji(
            emoji: emoji.surrogates,
            index: emoji.spriteIndex,
            size: _unicodeEmojiSize,
          );

    if (!usesHover) {
      return _PressableEmojiCell(
        semanticLabel: surrogates,
        onTap: () => _onEmojiSelected(emoji),
        onLongPress: () => _showUnicodeEmojiActions(emoji),
        child: Center(child: sprite),
      );
    }

    void select() => _selectHoveredItem(emoji);
    return _PressableEmojiCell(
      semanticLabel: surrogates,
      onTap: () => _onEmojiSelected(emoji),
      onLongPress: () => _showUnicodeEmojiActions(emoji),
      onSecondaryTapUp: (TapUpDetails details) {
        select();
        _showEmojiMenu(EmojiInfoData.fromEmojiEntry(emoji), details);
      },
      child: MouseRegion(
        onEnter: (_) => select(),
        child: ValueListenableBuilder<_HoverState>(
          valueListenable: _hoverState,
          builder: (context, state, child) => _EmojiCellHighlight(
            active:
                state.name == emoji.primaryName && state.customEmoji == null,
            child: child!,
          ),
          child: Center(child: sprite),
        ),
      ),
    );
  }

  Widget _buildCustomEmojiImage(
    GuildEmojiEntry emoji,
    FluxerColorTheme colors, {
    required bool animate,
  }) {
    return CachedEmojiImage(
      key: ValueKey(emoji.id),
      emojiId: emoji.id,
      animated: widget.isMobile && emoji.animated,
      isInView: widget.isMobile && emoji.animated ? animate : null,
      requestSize: _kCustomEmojiRequestSize,
      size: _customEmojiSize,
      errorBuilder: (ctx) => SizedBox(
        width: _customEmojiSize,
        height: _customEmojiSize,
        child: Center(
          child: PhosphorIcon(
            PhosphorIconsBold.imageBroken,
            size: _customEmojiSize * 0.55,
            color: colors.textTertiary,
          ),
        ),
      ),
    );
  }

  Widget _buildCustomEmojiCell(GuildEmojiEntry emoji, FluxerColorTheme colors) {
    final usesHover = emojiPickerUsesHoverTracking(isMobile: widget.isMobile);
    final bool trackAnimation = widget.isMobile && emoji.animated;
    final Widget image = trackAnimation
        ? ListenableBuilder(
            listenable: _visibilityNotifier,
            builder: (BuildContext context, Widget? _) {
              final bool animate = EmojiPickerVisibilityScope.shouldAnimate(
                context,
                emoji.id,
              );
              return _buildCustomEmojiImage(emoji, colors, animate: animate);
            },
          )
        : _buildCustomEmojiImage(emoji, colors, animate: false);

    if (!usesHover) {
      return _PressableEmojiCell(
        semanticLabel: _displayNameOf(emoji),
        onTap: () => _onCustomEmojiSelected(emoji),
        onLongPress: () => _showCustomEmojiActions(emoji),
        child: Center(child: image),
      );
    }

    void select() => _selectHoveredItem(emoji);
    return _PressableEmojiCell(
      semanticLabel: _displayNameOf(emoji),
      onTap: () => _onCustomEmojiSelected(emoji),
      onLongPress: () => _showCustomEmojiActions(emoji),
      onSecondaryTapUp: (TapUpDetails details) {
        select();
        _showEmojiMenu(EmojiInfoData.fromGuildEmoji(emoji), details);
      },
      child: MouseRegion(
        onEnter: (_) => select(),
        child: ValueListenableBuilder<_HoverState>(
          valueListenable: _hoverState,
          builder: (context, state, child) => _EmojiCellHighlight(
            active: state.customEmoji?.id == emoji.id,
            child: child!,
          ),
          child: Center(child: image),
        ),
      ),
    );
  }

  Widget _buildDesktopCategorySidebar(
    BuildContext context,
    FluxerColorTheme colors,
    _EmojiPickerData data,
  ) {
    final l10n = FluxerLocalizations.of(context);

    return Container(
      width: 46,
      decoration: BoxDecoration(
        color: colors.backgroundPrimary,
        border: BorderDirectional(
          end: BorderSide(color: colors.backgroundModifierAccent),
        ),
      ),
      child: ListenableBuilder(
        listenable: _visibilityNotifier,
        builder: (BuildContext context, Widget? _) {
          final String? activeCategory =
              _visibilityNotifier.value.activeCategoryKey;
          return ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              if (data.favoriteItems.isNotEmpty)
                ExpressionCategoryRailIconButton(
                  key: _keyForCategoryButton('favorites'),
                  icon: _pinnedFavorites
                      ? PhosphorIconsFill.pushPin
                      : PhosphorIconsFill.star,
                  tooltip: _pinnedFavorites
                      ? l10n.favoriteItemsPinned
                      : l10n.favoritesTitle,
                  selected: activeCategory == 'favorites',
                  onTap: () => _scrollToCategory('favorites'),
                ),
              if (data.frecent.isNotEmpty)
                ExpressionCategoryRailIconButton(
                  key: _keyForCategoryButton('frequently-used'),
                  icon: PhosphorIconsFill.clock,
                  tooltip: l10n.emojiFrequentlyUsed,
                  selected: activeCategory == 'frequently-used',
                  onTap: () => _scrollToCategory('frequently-used'),
                ),
              ...data.guildEmojisByGuild.keys.map(
                (Guild guild) => ExpressionCategoryRailGuildButton(
                  key: _keyForCategoryButton('guild-${guild.id}'),
                  guild: guild,
                  selected: activeCategory == 'guild-${guild.id}',
                  onTap: () => _scrollToCategory('guild-${guild.id}'),
                ),
              ),
              ...kEmojiCategoryOrder.map((String cat) {
                final IconData? icon = _kCategoryIcons[cat];
                if (icon == null) {
                  return const SizedBox.shrink();
                }
                return ExpressionCategoryRailIconButton(
                  key: _keyForCategoryButton(cat),
                  icon: icon,
                  tooltip: _categoryLabel(cat, l10n),
                  selected: activeCategory == cat,
                  onTap: () => _scrollToCategory(cat),
                );
              }),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMobileCategoryBar(
    BuildContext context,
    FluxerColorTheme colors,
    _EmojiPickerData data,
  ) {
    final l10n = FluxerLocalizations.of(context);
    final VoidCallback? onBackspace = widget.onBackspace;

    return ExpressionRail(
      child: Row(
        children: <Widget>[
          Expanded(
            child: ListenableBuilder(
              listenable: _visibilityNotifier,
              builder: (BuildContext context, Widget? _) {
                final String? activeCategory =
                    _visibilityNotifier.value.activeCategoryKey;
                return ListView(
                  scrollDirection: Axis.horizontal,
                  itemExtent: kExpressionRailPitch,
                  padding: const EdgeInsets.symmetric(
                    horizontal: kExpressionRailSidePadding,
                  ),
                  children: [
                    if (data.favoriteItems.isNotEmpty)
                      ExpressionRailButton(
                        key: _keyForCategoryButton('favorites'),
                        label: _pinnedFavorites
                            ? l10n.favoriteItemsPinned
                            : l10n.favoritesTitle,
                        icon: _pinnedFavorites
                            ? PhosphorIconsFill.pushPin
                            : PhosphorIconsFill.star,
                        isActive: activeCategory == 'favorites',
                        onTap: () => _scrollToCategory('favorites'),
                      ),
                    if (data.frecent.isNotEmpty)
                      ExpressionRailButton(
                        key: _keyForCategoryButton('frequently-used'),
                        label: l10n.emojiFrequentlyUsed,
                        icon: PhosphorIconsFill.clock,
                        isActive: activeCategory == 'frequently-used',
                        onTap: () => _scrollToCategory('frequently-used'),
                      ),
                    ...data.guildEmojisByGuild.keys.map(
                      (Guild guild) => ExpressionRailButton(
                        key: _keyForCategoryButton('guild-${guild.id}'),
                        label: guild.name,
                        image: ExpressionGuildIcon(
                          guild: guild,
                          size: kExpressionRailGuildIconSize,
                        ),
                        isActive: activeCategory == 'guild-${guild.id}',
                        onTap: () => _scrollToCategory('guild-${guild.id}'),
                      ),
                    ),
                    for (final String cat in kEmojiCategoryOrder)
                      if (_kCategoryIcons[cat] case final IconData icon)
                        ExpressionRailButton(
                          key: _keyForCategoryButton(cat),
                          label: _categoryLabel(cat, l10n),
                          icon: icon,
                          isActive: activeCategory == cat,
                          onTap: () => _scrollToCategory(cat),
                        ),
                  ],
                );
              },
            ),
          ),
          if (onBackspace != null)
            _MobileBackspaceButton(onPressed: onBackspace),
        ],
      ),
    );
  }

  Widget _buildInspector(BuildContext context, FluxerColorTheme colors) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: colors.backgroundPrimary,
        border: Border(top: BorderSide(color: colors.backgroundModifierAccent)),
      ),
      child: ValueListenableBuilder<_HoverState>(
        valueListenable: _hoverState,
        builder: (context, state, _) {
          final customEmoji = state.customEmoji;
          if (customEmoji != null) {
            return Row(
              children: [
                CachedEmojiImage(
                  emojiId: customEmoji.id,
                  animated: customEmoji.animated,
                  pauseWhenOffscreen: false,
                  requestSize: _kCustomEmojiRequestSize,
                  size: 32,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    ':${_displayNameOf(customEmoji)}:',
                    style: context.textStyles.bodySmall.copyWith(
                      color: colors.textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            );
          }

          final name = state.name;
          final emoji = name != null ? EmojiRegistry.entryByName(name) : null;
          if (emoji == null) {
            return const SizedBox.shrink();
          }
          final hasTone = widget.skinTone.isNotEmpty && emoji.hasDiversity;

          return Row(
            children: [
              if (hasTone)
                SpriteEmoji(
                  emoji: EmojiRegistry.resolveSkinToneSurrogates(
                    emoji,
                    widget.skinTone,
                  ),
                  index: emoji.spriteIndex,
                  diversityIndex: emoji.diversityIndex,
                  size: 32,
                  skinTone: widget.skinTone,
                )
              else
                SpriteEmoji(
                  emoji: emoji.surrogates,
                  index: emoji.spriteIndex,
                  size: 32,
                ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  ':${emoji.primaryName}:',
                  style: context.textStyles.bodySmall.copyWith(
                    color: colors.textPrimary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _EmojiCellHighlight extends StatelessWidget {
  const _EmojiCellHighlight({required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  Widget build(BuildContext context) => Center(
    child: AspectRatio(
      aspectRatio: 1,
      child: ExpressionGridHighlight(active: active, child: child),
    ),
  );
}

class _PressableEmojiCell extends StatefulWidget {
  const _PressableEmojiCell({
    required this.child,
    this.semanticLabel,
    this.onTap,
    this.onLongPress,
    this.onSecondaryTapUp,
  });

  final Widget child;
  final String? semanticLabel;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final GestureTapUpCallback? onSecondaryTapUp;

  @override
  State<_PressableEmojiCell> createState() => _PressableEmojiCellState();
}

class _PressableEmojiCellState extends State<_PressableEmojiCell> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    if (_isPressed == value) {
      return;
    }
    setState(() => _isPressed = value);
  }

  void _handleTapDown(TapDownDetails details) => _setPressed(true);

  void _handleTapUp(TapUpDetails details) => _setPressed(false);

  void _handleTapCancel() => _setPressed(false);

  void _handleLongPress() {
    _setPressed(false);
    widget.onLongPress?.call();
  }

  void _openContextMenuAtCenter() {
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return;
    }
    final Offset local = box.size.center(Offset.zero);
    widget.onSecondaryTapUp?.call(
      TapUpDetails(
        kind: PointerDeviceKind.mouse,
        localPosition: local,
        globalPosition: box.localToGlobal(local),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget cell = FluxerGestureDetector(
      key: widget.key,
      onTap: widget.onTap,
      onLongPress: widget.onLongPress == null ? null : _handleLongPress,
      onSecondaryTapUp: widget.onSecondaryTapUp,
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: AnimatedOpacity(
        duration: _isPressed
            ? Duration.zero
            : const Duration(milliseconds: 120),
        opacity: _isPressed ? 0.5 : 1,
        child: widget.child,
      ),
    );
    if (widget.semanticLabel == null) {
      return cell;
    }
    final VoidCallback? menu = widget.onSecondaryTapUp != null
        ? _openContextMenuAtCenter
        : widget.onLongPress;
    return Semantics(
      button: true,
      label: widget.semanticLabel,
      onTap: widget.onTap,
      onLongPress: menu,
      customSemanticsActions: menu == null
          ? null
          : <CustomSemanticsAction, VoidCallback>{
              CustomSemanticsAction(
                label: FluxerLocalizations.of(context).a11yMoreOptions,
              ): menu,
            },
      excludeSemantics: true,
      child: cell,
    );
  }
}

class _MobileBackspaceButton extends StatelessWidget {
  const _MobileBackspaceButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: MaterialLocalizations.of(context).deleteButtonTooltip,
      child: FluxerGestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: SizedBox(
          width: 50,
          height: kExpressionRailHeight,
          child: Center(
            child: PhosphorIcon(
              PhosphorIconsFill.backspace,
              size: kExpressionRailGlyphSize,
              color: expressionRailIdleIconColor(context),
            ),
          ),
        ),
      ),
    );
  }
}
