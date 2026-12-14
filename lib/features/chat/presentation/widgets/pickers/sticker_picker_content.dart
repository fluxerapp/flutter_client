import 'dart:async';

import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/premium/should_show_premium_commerce_provider.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/embed_animated_image.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_category_rail_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker_chrome.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/search_input.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/plutonium_upsell_banner.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_picker_preferences_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/sticker_picker_provider.dart';
import 'package:fluxer_app/features/chat/utils/composer/expression_grid_navigation.dart';
import 'package:fluxer_app/features/emoji/presentation/menus/expression_context_menu.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/organized_guild_list_provider.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/plutonium_upsell/fluxer_plutonium_upsell.dart';
import 'package:fluxer_app/features/ui/search_provider/menu_items.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/gestures/expandable_sheet_gestures.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';
import 'package:fluxer_dart/constants.dart';

const _kDesktopStickerColumns = 4;
const _kMobileStickerColumns = 5;
const _kDesktopStickerCellHeight = 92.0;
const _kMobileStickerCellHeight = 64.0;
const _kDesktopStickerImageSize = 76.0;
const _kMobileStickerImageSize = 64.0;
const _kStickerGridGap = 8.0;
const _kCategoryHeaderHeight = 32.0;
const _kMobileCategoryHeaderHeight = 36.0;
const _kCategoryGap = 8.0;
const _kStickerRequestSize = 160;

typedef OnStickerSelect = void Function(StickerEntry sticker);

class StickerPickerContent extends ConsumerStatefulWidget {
  const StickerPickerContent({
    this.onSelect,
    this.isMobile = false,
    this.searchHorizontalPadding,
    this.searchTopPadding,
    this.searchBottomPadding,
    this.onSearchActivated,
    this.searchFocusNode,
    this.sheetDragHandlers,
    this.searchHeaderDecorator,
    this.gridKeyboard,
    this.channelId,
    this.scrollController,
    super.key,
  });

  final OnStickerSelect? onSelect;
  final bool isMobile;
  final double? searchHorizontalPadding;
  final double? searchTopPadding;
  final double? searchBottomPadding;
  final VoidCallback? onSearchActivated;
  final FocusNode? searchFocusNode;
  final ExpandableSheetDragHandlers? sheetDragHandlers;
  final Widget Function(Widget child)? searchHeaderDecorator;
  final ExpressionGridKeyboard? gridKeyboard;
  final String? channelId;
  final ScrollController? scrollController;

  @override
  ConsumerState<StickerPickerContent> createState() =>
      _StickerPickerContentState();
}

class _StickerPickerData {
  const _StickerPickerData({
    required this.allStickers,
    required this.visibleStickers,
    required this.frecent,
    required this.favoriteStickers,
    required this.collapsedCategories,
    required this.guilds,
    required this.activeGuildId,
    required this.isPremium,
    required this.canUseExternalStickers,
    required this.stickersByGuild,
  });

  final List<StickerEntry> allStickers;
  final List<StickerEntry> visibleStickers;
  final List<StickerEntry> frecent;
  final List<StickerEntry> favoriteStickers;
  final List<String> collapsedCategories;
  final List<Guild> guilds;
  final String? activeGuildId;
  final bool isPremium;
  final bool canUseExternalStickers;
  final Map<Guild, List<StickerEntry>> stickersByGuild;
}

class _StickerPickerContentState extends ConsumerState<StickerPickerContent>
    with ExpressionGridKeyboardBinding<StickerPickerContent> {
  ScrollController? _ownedScrollController;
  final _searchController = TextEditingController();
  String _searchQuery = '';
  StickerEntry? _hoveredSticker;
  List<Guild>? _cachedGuilds;
  String? _cachedActiveGuildId;
  bool? _cachedIsPremium;
  bool? _cachedCanUseExternalStickers;
  List<StickerEntry>? _cachedAllStickers;
  Map<Guild, List<StickerEntry>>? _cachedGroupedStickers;

  ScrollController get _scrollController =>
      widget.scrollController ??
      (_ownedScrollController ??= ScrollController());

  @override
  void initState() {
    super.initState();
    _searchController.addListener(
      () => setState(() => _searchQuery = _searchController.text),
    );
  }

  final ExpressionGridNavigator<StickerEntry> _nav =
      ExpressionGridNavigator<StickerEntry>();
  Map<String, double> _categoryTops = const <String, double>{};
  String _navQuery = '';
  bool _defaultSelectionScheduled = false;

  @override
  ExpressionGridKeyboard? gridKeyboardOf(StickerPickerContent widget) =>
      widget.gridKeyboard;

  @override
  KeyEventResult handleGridKey(KeyEvent event) => _nav.handleKey(
    event,
    scrollController: _scrollController,
    onHighlight: _setHoveredSticker,
    onPick: _selectSticker,
  );

  List<ExpressionGridRow<StickerEntry>> _gridRows(
    List<StickerEntry> stickers,
    double top,
  ) => chunkExpressionGridRows<StickerEntry>(
    stickers,
    columns: _columns,
    top: top,
    rowHeight: _cellHeight,
    rowGap: _kStickerGridGap,
  );

  void _layoutCategories(_StickerPickerData data) {
    final List<ExpressionGridRow<StickerEntry>> rows =
        <ExpressionGridRow<StickerEntry>>[];
    final Map<String, double> tops = <String, double>{};
    double offset = widget.isMobile ? 0 : 4;
    void section(
      String key,
      List<StickerEntry> stickers, {
      String? collapseKey,
    }) {
      if (stickers.isEmpty) {
        return;
      }
      tops[key] = offset;
      if (tops.length > 1 || (!widget.isMobile && key.startsWith('guild-'))) {
        offset += _kCategoryGap;
      }
      offset += _headerHeight;
      if (!data.collapsedCategories.contains(collapseKey ?? key)) {
        rows.addAll(_gridRows(stickers, offset));
        offset += _gridHeightForItemCount(stickers.length);
      }
    }

    section('favorites', data.favoriteStickers);
    section('frequently-used', data.frecent);
    for (final MapEntry<Guild, List<StickerEntry>> entry
        in data.stickersByGuild.entries) {
      section('guild-${entry.key.id}', entry.value, collapseKey: entry.key.id);
    }
    _nav.rows = rows;
    _categoryTops = tops;
  }

  @override
  void dispose() {
    _ownedScrollController?.dispose();
    _searchController.dispose();
    super.dispose();
  }

  int get _columns =>
      widget.isMobile ? _kMobileStickerColumns : _kDesktopStickerColumns;

  double get _cellHeight =>
      widget.isMobile ? _kMobileStickerCellHeight : _kDesktopStickerCellHeight;

  double get _imageSize =>
      widget.isMobile ? _kMobileStickerImageSize : _kDesktopStickerImageSize;

  EdgeInsets get _gridPadding => const EdgeInsets.symmetric(horizontal: 8);

  double get _headerHeight =>
      widget.isMobile ? _kMobileCategoryHeaderHeight : _kCategoryHeaderHeight;

  SliverGridDelegate get _gridDelegate => widget.isMobile
      ? const _FixedTileGridDelegate(
          columns: _kMobileStickerColumns,
          tileExtent: _kMobileStickerImageSize,
          rowGap: _kStickerGridGap,
        )
      : SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: _columns,
          mainAxisExtent: _cellHeight,
          crossAxisSpacing: _kStickerGridGap,
          mainAxisSpacing: _kStickerGridGap,
        );

  double _gridHeightForItemCount(int itemCount) {
    if (itemCount == 0) {
      return 0;
    }
    final rows = (itemCount / _columns).ceil();
    return rows * _cellHeight + (rows - 1) * _kStickerGridGap;
  }

  Map<Guild, List<StickerEntry>> _groupedStickersFor({
    required List<Guild> guilds,
    required String? activeGuildId,
    required bool isPremium,
    required bool canUseExternalStickers,
    required List<StickerEntry> allStickers,
  }) {
    final cached = _cachedGroupedStickers;
    if (cached != null &&
        identical(_cachedGuilds, guilds) &&
        _cachedActiveGuildId == activeGuildId &&
        _cachedIsPremium == isPremium &&
        _cachedCanUseExternalStickers == canUseExternalStickers &&
        identical(_cachedAllStickers, allStickers)) {
      return cached;
    }

    final grouped = guildStickerEntriesForPicker(
      guilds: guilds,
      stickers: allStickers,
      activeGuildId: activeGuildId,
      isPremium: isPremium,
      canUseExternalStickers: canUseExternalStickers,
    );
    _cachedGuilds = guilds;
    _cachedActiveGuildId = activeGuildId;
    _cachedIsPremium = isPremium;
    _cachedCanUseExternalStickers = canUseExternalStickers;
    _cachedAllStickers = allStickers;
    _cachedGroupedStickers = grouped;
    return grouped;
  }

  _StickerPickerData _watchPickerData() {
    final guilds = guildsForExpressionPicker(
      organized: ref.watch(organizedGuildListProvider),
      activeGuildId: ref.watch(contextualGuildIdProvider),
    );
    final activeGuildId = ref.watch(contextualGuildIdProvider);
    final hasGlobalExpressions = ref.watch(
      instanceFeatureEnabledProvider(LimitKeys.featureGlobalExpressions),
    );
    final canUseExternalStickers = _watchCanUseExternalStickers();
    final allStickers =
        ref.watch(allGuildStickersForPickerProvider).value ?? const [];
    final frecent = ref.watch(frecentStickersProvider).value ?? const [];
    final favoriteKeys =
        ref.watch(favoriteStickerKeysProvider).value ?? const <String>[];
    final collapsedCategories =
        ref.watch(collapsedStickerPickerCategoriesProvider).value ??
        const <String>[];
    final stickersByGuild = _groupedStickersFor(
      guilds: guilds,
      activeGuildId: activeGuildId,
      isPremium: hasGlobalExpressions,
      canUseExternalStickers: canUseExternalStickers,
      allStickers: allStickers,
    );
    final visibleStickers = stickersByGuild.values
        .expand((stickers) => stickers)
        .toList(growable: false);
    final visibleStickerIds = visibleStickers
        .map((sticker) => sticker.id)
        .toSet();
    final favoriteStickers = _favoriteStickers(favoriteKeys, visibleStickers);

    return _StickerPickerData(
      allStickers: allStickers,
      visibleStickers: visibleStickers,
      frecent: frecent
          .where((sticker) => visibleStickerIds.contains(sticker.id))
          .toList(growable: false),
      favoriteStickers: favoriteStickers,
      collapsedCategories: collapsedCategories,
      guilds: guilds,
      activeGuildId: activeGuildId,
      isPremium: hasGlobalExpressions,
      canUseExternalStickers: canUseExternalStickers,
      stickersByGuild: stickersByGuild,
    );
  }

  bool _watchCanUseExternalStickers() {
    final channelId = widget.channelId;
    if (channelId == null || channelId.isEmpty) {
      return true;
    }
    return watchChannelMessagePermissionsForComposer(
      ref,
      channelId,
    ).canUseExternalStickers;
  }

  void _scrollToCategory(String category) {
    final double? top = category == 'favorites' ? 0 : _categoryTops[category];
    if (top == null || !_scrollController.hasClients) {
      return;
    }
    _scrollController.animateTo(
      top.clamp(0, _scrollController.position.maxScrollExtent),
      duration: context.motion.panel,
      curve: Curves.easeOut,
    );
  }

  void _selectSticker(StickerEntry sticker) {
    widget.onSelect?.call(sticker);
  }

  List<StickerEntry> _favoriteStickers(
    List<String> favoriteKeys,
    List<StickerEntry> visibleStickers,
  ) {
    if (favoriteKeys.isEmpty) {
      return const <StickerEntry>[];
    }
    final Set<String> favorites = favoriteKeys.toSet();
    return visibleStickers
        .where((sticker) => favorites.contains(sticker.favoriteKey))
        .toList(growable: false);
  }

  void _showStickerActions(StickerEntry sticker) {
    if (!widget.isMobile) {
      return;
    }
    final key = sticker.favoriteKey;
    final favoriteKeys =
        ref.read(favoriteStickerKeysProvider).value ?? const <String>[];
    FluxerHaptics.medium();
    unawaited(
      FluxerBottomSheet.show<void>(
        context,
        builder: (sheetContext, close) => _StickerActionsSheet(
          sticker: sticker,
          isFavorite: favoriteKeys.contains(key),
          pinLabels: ref.read(favoritesEnabledProvider),
          onToggleFavorite: () {
            close();
            unawaited(
              ref.read(favoriteStickerKeysProvider.notifier).toggle(key),
            );
          },
          runOnHost: (SearchProviderHostTask task) {
            close();
            if (mounted) {
              unawaited(task(context));
            }
          },
        ),
      ),
    );
  }

  void _setHoveredSticker(StickerEntry? sticker) {
    if (widget.isMobile || _hoveredSticker == sticker) {
      return;
    }
    setState(() => _hoveredSticker = sticker);
  }

  void _selectHoveredSticker(StickerEntry sticker) {
    _nav.hoveredItem = sticker;
    _setHoveredSticker(sticker);
  }

  void _scheduleDefaultSelection() {
    if (_defaultSelectionScheduled || widget.isMobile) {
      return;
    }
    _defaultSelectionScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _defaultSelectionScheduled = false;
      if (!mounted) {
        return;
      }
      final StickerEntry? sticker = _nav.applyDefaultSelection(
        _searchQuery.trim(),
      );
      if (sticker == null) {
        if (_nav.rows.isEmpty) {
          _setHoveredSticker(null);
        }
        return;
      }
      _setHoveredSticker(sticker);
      final ExpressionGridRow<StickerEntry> row = _nav.rows.first;
      ensureExpressionGridRowVisible(
        _scrollController,
        top: row.top,
        height: row.height,
      );
    });
  }

  bool get _pinnedFavorites => ref.read(favoritesEnabledProvider);

  @override
  Widget build(BuildContext context) {
    ref.watch(favoritesEnabledProvider);
    final colors = context.colors;
    final data = _watchPickerData();

    return Column(
      children: [
        _wrapSearchHeader(
          PickerSearchInput(
            controller: _searchController,
            hintText:
                _hoveredSticker?.name ??
                FluxerLocalizations.of(context).stickerPickerSearchHint,
            horizontalPadding: widget.searchHorizontalPadding ?? 12,
            topPadding: widget.searchTopPadding ?? (widget.isMobile ? 8 : 12),
            bottomPadding:
                widget.searchBottomPadding ?? (widget.isMobile ? 4 : 12),
            focusNode: widget.searchFocusNode,
            onActivated: widget.onSearchActivated,
          ),
        ),
        Expanded(child: _buildBody(context, colors, data)),
      ],
    );
  }

  Widget _buildBody(
    BuildContext context,
    FluxerColorTheme colors,
    _StickerPickerData data,
  ) {
    final Widget body = _buildBodyContent(context, colors, data);
    _scheduleDefaultSelection();
    return body;
  }

  Widget _wrapSearchHeader(Widget child) {
    final Widget Function(Widget child)? decorator =
        widget.searchHeaderDecorator;
    final Widget decorated = decorator == null ? child : decorator(child);
    final ExpandableSheetDragHandlers? handlers = widget.sheetDragHandlers;
    if (handlers == null) {
      return decorated;
    }
    return handlers.wrapChrome(decorated);
  }

  Widget _buildBodyContent(
    BuildContext context,
    FluxerColorTheme colors,
    _StickerPickerData data,
  ) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    if (data.allStickers.isEmpty) {
      _nav.rows = const [];
      return _StickerEmptyState(
        icon: PhosphorIconsDuotone.sticker,
        title: l10n.stickerPickerEmptyNoCommunitiesTitle,
        description: l10n.stickerPickerEmptyNoCommunitiesBody,
      );
    }

    final visibleStickers = data.visibleStickers;
    if (visibleStickers.isEmpty) {
      _nav.rows = const [];
      return _StickerEmptyState(
        icon: PhosphorIconsDuotone.sticker,
        title: l10n.stickerPickerEmptyHereTitle,
        description: l10n.stickerPickerEmptyHereBody,
      );
    }
    if (_navQuery != _searchQuery) {
      _navQuery = _searchQuery;
      _nav.reset();
    }
    if (_searchQuery.trim().isNotEmpty) {
      final List<StickerEntry> results = searchStickerEntries(
        visibleStickers,
        _searchQuery,
      );
      _nav.rows = _gridRows(results, widget.isMobile ? 14 : 0);
      return _buildSearchResults(context, colors, results);
    }
    _layoutCategories(data);

    final content = _buildCategoryGrid(context, colors, data);
    if (widget.isMobile) {
      return Column(
        children: [
          Expanded(child: content),
          _buildMobileCategoryBar(context, colors, data),
        ],
      );
    }

    return Row(
      children: [
        _buildDesktopCategorySidebar(context, colors, data),
        Expanded(
          child: Column(
            children: [
              Expanded(child: content),
              _buildInspector(context, colors),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchResults(
    BuildContext context,
    FluxerColorTheme colors,
    List<StickerEntry> stickers,
  ) {
    if (stickers.isEmpty) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(context);
      return _StickerEmptyState(
        icon: PhosphorIconsDuotone.smileySad,
        title: l10n.stickerPickerNoResultsTitle,
        description: l10n.stickerPickerNoResultsBody,
      );
    }

    return GridView.builder(
      controller: _scrollController,
      padding: _gridPadding.copyWith(top: widget.isMobile ? 14 : 0, bottom: 4),
      gridDelegate: _gridDelegate,
      itemCount: stickers.length,
      itemBuilder: (context, index) =>
          _buildStickerCell(stickers[index], colors),
    );
  }

  Widget _buildCategoryGrid(
    BuildContext context,
    FluxerColorTheme colors,
    _StickerPickerData data,
  ) {
    final favoriteStickers = data.favoriteStickers;
    final guildEntries = data.stickersByGuild.entries.toList();

    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        if (!widget.isMobile)
          const SliverToBoxAdapter(child: SizedBox(height: 4)),
        SliverPadding(
          padding: _gridPadding,
          sliver: SliverToBoxAdapter(child: _buildUpsellBanner(context, data)),
        ),
        if (favoriteStickers.isNotEmpty) ...[
          SliverPadding(
            padding: _gridPadding,
            sliver: SliverToBoxAdapter(
              child: _buildCategoryHeader('favorites', colors),
            ),
          ),
          if (!data.collapsedCategories.contains('favorites'))
            SliverPadding(
              padding: _gridPadding,
              sliver: _buildStickerGridSliver(favoriteStickers, colors),
            ),
        ],
        if (data.frecent.isNotEmpty) ...[
          if (favoriteStickers.isNotEmpty)
            const SliverToBoxAdapter(child: SizedBox(height: _kCategoryGap)),
          SliverPadding(
            padding: _gridPadding,
            sliver: SliverToBoxAdapter(
              child: _buildCategoryHeader('frequently-used', colors),
            ),
          ),
          if (!data.collapsedCategories.contains('frequently-used'))
            SliverPadding(
              padding: _gridPadding,
              sliver: _buildStickerGridSliver(data.frecent, colors),
            ),
        ],
        for (final (int index, MapEntry<Guild, List<StickerEntry>> entry)
            in guildEntries.indexed) ...[
          if (!widget.isMobile ||
              index > 0 ||
              favoriteStickers.isNotEmpty ||
              data.frecent.isNotEmpty)
            const SliverToBoxAdapter(child: SizedBox(height: _kCategoryGap)),
          SliverPadding(
            padding: _gridPadding,
            sliver: SliverToBoxAdapter(
              child: _buildCategoryHeader(
                'guild-${entry.key.id}',
                colors,
                labelOverride: entry.key.name,
                guild: entry.key,
              ),
            ),
          ),
          if (!data.collapsedCategories.contains(entry.key.id))
            SliverPadding(
              padding: _gridPadding,
              sliver: _buildStickerGridSliver(entry.value, colors),
            ),
        ],
        const SliverToBoxAdapter(child: SizedBox(height: 4)),
      ],
    );
  }

  Widget _buildUpsellBanner(BuildContext context, _StickerPickerData data) {
    if (!ref.watch(shouldShowPremiumCommerceProvider)) {
      return const SizedBox.shrink();
    }
    if (data.isPremium || !data.canUseExternalStickers) {
      return const SizedBox.shrink();
    }
    final lockedStickers = lockedGuildStickerEntriesForUpsell(
      guilds: data.guilds,
      stickers: data.allStickers,
      activeGuildId: data.activeGuildId,
      isPremium: data.isPremium,
      canUseExternalStickers: data.canUseExternalStickers,
    );
    if (lockedStickers.isEmpty) {
      return const SizedBox.shrink();
    }
    final lockedGuilds = data.guilds
        .where((guild) => guild.id != data.activeGuildId)
        .toList();
    final dismissed =
        ref.watch(plutoniumUpsellDismissedProvider).value ?? false;
    if (dismissed) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: FluxerPlutoniumUpsell(
        text: l10n.stickerPlutoniumUpsellText(
          l10n.stickerPlutoniumUpsellStickerCount(lockedStickers.length),
          l10n.emojiPlutoniumUpsellCommunity(lockedGuilds.length),
        ),
        onDismiss: () => unawaited(
          ref.read(plutoniumUpsellDismissedProvider.notifier).dismiss(),
        ),
      ),
    );
  }

  SliverGrid _buildStickerGridSliver(
    List<StickerEntry> stickers,
    FluxerColorTheme colors,
  ) => SliverGrid(
    gridDelegate: _gridDelegate,
    delegate: SliverChildBuilderDelegate(
      (context, index) => _buildStickerCell(stickers[index], colors),
      childCount: stickers.length,
      addAutomaticKeepAlives: false,
    ),
  );

  Widget _buildCategoryHeader(
    String category,
    FluxerColorTheme colors, {
    String? labelOverride,
    Guild? guild,
  }) {
    final label =
        labelOverride ??
        (category == 'favorites'
            ? (_pinnedFavorites
                  ? FluxerLocalizations.of(context).favoriteItemsPinned
                  : FluxerLocalizations.of(context).favoritesTitle)
            : FluxerLocalizations.of(context).emojiFrequentlyUsed);
    if (widget.isMobile) {
      return ExpressionSectionHeader(
        label: label,
        height: _kMobileCategoryHeaderHeight,
        textTop: 11,
        horizontalInset: 0,
      );
    }
    final collapsedCategories =
        ref.watch(collapsedStickerPickerCategoriesProvider).value ??
        const <String>[];
    final isCollapsed = collapsedCategories.contains(category);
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
          .read(collapsedStickerPickerCategoriesProvider.notifier)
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
        child: SizedBox(
          height: _kCategoryHeaderHeight,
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

  Widget _buildStickerCell(StickerEntry sticker, FluxerColorTheme colors) {
    final isHovered = _hoveredSticker?.id == sticker.id;
    final Widget child;
    if (sticker.animated) {
      child = EmbedAnimatedImage(
        animatedUrl: sticker.urlForSize(_kStickerRequestSize),
        staticUrl: FluxerMediaUrl.sticker(id: sticker.id),
        useStickerAnimationPreference: true,
        fit: BoxFit.contain,
        placeholder: SizedBox(width: _imageSize, height: _imageSize),
      );
    } else {
      child = CachedNetworkImage(
        imageUrl: sticker.urlForSize(_kStickerRequestSize),
        cacheKey: sticker.cacheKeyForSize(_kStickerRequestSize),
        width: _imageSize,
        height: _imageSize,
        memCacheWidth: _imageSize.toInt(),
        fadeInDuration: Duration.zero,
        fadeOutDuration: Duration.zero,
        fit: BoxFit.contain,
        placeholder: (_, _) => SizedBox(width: _imageSize, height: _imageSize),
        errorBuilder: (_, _, _) => Icon(
          PhosphorIconsDuotone.sticker,
          size: 36,
          color: colors.textTertiaryMuted,
        ),
      );
    }
    final content = ExpressionGridHighlight(
      active: isHovered,
      child: Center(
        child: SizedBox(width: _imageSize, height: _imageSize, child: child),
      ),
    );

    void select() => _selectSticker(sticker);
    void showMenuAt(Offset position) {
      _selectHoveredSticker(sticker);
      unawaited(
        showStickerContextMenu(context, position: position, sticker: sticker),
      );
    }

    final String description = sticker.description.trim();

    return Builder(
      builder: (BuildContext cellContext) {
        void openMenu() {
          if (widget.isMobile) {
            _showStickerActions(sticker);
            return;
          }
          final RenderObject? box = cellContext.findRenderObject();
          if (box is! RenderBox || !box.hasSize) {
            return;
          }
          showMenuAt(box.localToGlobal(box.size.center(Offset.zero)));
        }

        return Semantics(
          button: true,
          label: sticker.name,
          hint: description.isEmpty ? null : description,
          onTap: select,
          onLongPress: openMenu,
          customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
            CustomSemanticsAction(
              label: FluxerLocalizations.of(cellContext).a11yMoreOptions,
            ): openMenu,
          },
          excludeSemantics: true,
          child: FluxerGestureDetector(
            onTap: select,
            onLongPress: () => _showStickerActions(sticker),
            onSecondaryTapUp: widget.isMobile
                ? null
                : (TapUpDetails details) => showMenuAt(details.globalPosition),
            child: widget.isMobile
                ? content
                : MouseRegion(
                    onEnter: (_) => _selectHoveredSticker(sticker),
                    child: content,
                  ),
          ),
        );
      },
    );
  }

  Widget _buildDesktopCategorySidebar(
    BuildContext context,
    FluxerColorTheme colors,
    _StickerPickerData data,
  ) => Container(
    width: 46,
    decoration: BoxDecoration(
      color: colors.backgroundPrimary,
      border: BorderDirectional(
        end: BorderSide(color: colors.backgroundModifierAccent),
      ),
    ),
    child: ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        if (data.favoriteStickers.isNotEmpty)
          ExpressionCategoryRailIconButton(
            icon: _pinnedFavorites
                ? PhosphorIconsFill.pushPin
                : PhosphorIconsFill.star,
            semanticLabel: _pinnedFavorites
                ? FluxerLocalizations.of(context).favoriteItemsPinned
                : FluxerLocalizations.of(context).favoritesTitle,
            onTap: () => _scrollToCategory('favorites'),
          ),
        if (data.frecent.isNotEmpty)
          ExpressionCategoryRailIconButton(
            icon: PhosphorIconsFill.clock,
            semanticLabel: FluxerLocalizations.of(context).emojiFrequentlyUsed,
            onTap: () => _scrollToCategory('frequently-used'),
          ),
        ...data.stickersByGuild.keys.map(
          (guild) => ExpressionCategoryRailGuildButton(
            guild: guild,
            onTap: () => _scrollToCategory('guild-${guild.id}'),
          ),
        ),
      ],
    ),
  );

  Widget _buildMobileCategoryBar(
    BuildContext context,
    FluxerColorTheme colors,
    _StickerPickerData data,
  ) => ExpressionRail(
    child: ListView(
      scrollDirection: Axis.horizontal,
      itemExtent: kExpressionRailPitch,
      padding: const EdgeInsets.symmetric(
        horizontal: kExpressionRailSidePadding,
      ),
      children: [
        if (data.favoriteStickers.isNotEmpty)
          ExpressionRailButton(
            label: _pinnedFavorites
                ? FluxerLocalizations.of(context).favoriteItemsPinned
                : FluxerLocalizations.of(context).favoritesTitle,
            icon: _pinnedFavorites
                ? PhosphorIconsFill.pushPin
                : PhosphorIconsFill.star,
            onTap: () => _scrollToCategory('favorites'),
          ),
        if (data.frecent.isNotEmpty)
          ExpressionRailButton(
            label: FluxerLocalizations.of(context).emojiFrequentlyUsed,
            icon: PhosphorIconsFill.clock,
            onTap: () => _scrollToCategory('frequently-used'),
          ),
        ...data.stickersByGuild.keys.map(
          (guild) => ExpressionRailButton(
            label: guild.name,
            image: ExpressionGuildIcon(
              guild: guild,
              size: kExpressionRailGuildIconSize,
            ),
            onTap: () => _scrollToCategory('guild-${guild.id}'),
          ),
        ),
      ],
    ),
  );

  Widget _buildInspector(BuildContext context, FluxerColorTheme colors) {
    final sticker = _hoveredSticker;
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: colors.backgroundPrimary,
        border: Border(top: BorderSide(color: colors.backgroundModifierAccent)),
      ),
      child: Row(
        children: [
          if (sticker != null) ...[
            CachedNetworkImage(
              imageUrl: sticker.urlForSize(_kStickerRequestSize),
              cacheKey: sticker.cacheKeyForSize(_kStickerRequestSize),
              width: 32,
              height: 32,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                ':${sticker.name}:',
                style: context.textStyles.bodySmall.copyWith(
                  color: colors.textPrimary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StickerEmptyState extends StatelessWidget {
  const _StickerEmptyState({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PhosphorIcon(
              icon,
              size: 42,
              color: colors.textPrimaryMuted.withValues(alpha: 0.7),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.textStyles.channelName.copyWith(
                color: colors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              textAlign: TextAlign.center,
              style: context.textStyles.bodySmall.copyWith(
                color: colors.textPrimaryMuted.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FixedTileGridDelegate extends SliverGridDelegate {
  const _FixedTileGridDelegate({
    required this.columns,
    required this.tileExtent,
    required this.rowGap,
  });

  final int columns;
  final double tileExtent;
  final double rowGap;

  @override
  SliverGridLayout getLayout(SliverConstraints constraints) {
    final double stride = columns <= 1
        ? tileExtent
        : (constraints.crossAxisExtent - tileExtent) / (columns - 1);
    return SliverGridRegularTileLayout(
      crossAxisCount: columns,
      mainAxisStride: tileExtent + rowGap,
      crossAxisStride: stride,
      childMainAxisExtent: tileExtent,
      childCrossAxisExtent: tileExtent,
      reverseCrossAxis: axisDirectionIsReversed(constraints.crossAxisDirection),
    );
  }

  @override
  bool shouldRelayout(_FixedTileGridDelegate oldDelegate) =>
      oldDelegate.columns != columns ||
      oldDelegate.tileExtent != tileExtent ||
      oldDelegate.rowGap != rowGap;
}

const double _kStickerSheetPreviewSize = 160;

class _StickerActionsSheet extends ConsumerWidget {
  const _StickerActionsSheet({
    required this.sticker,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.runOnHost,
    this.pinLabels = false,
  });

  static const int _kReverseSearchSize = 320;

  final StickerEntry sticker;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final SearchProviderHostRunner runOnHost;
  final bool pinLabels;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<Widget> reverseSearchItems = buildSearchProviderSheetItems(
      mode: SearchProviderMode.image,
      category: ref.watch(
        advancedPreferencesProvider.select(
          (AdvancedPreferencesState state) => state.searchEngines.reverseImage,
        ),
      ),
      defaultLabel: l10n.chatMediaReverseImageSearch,
      icon: PhosphorIconsBold.magnifyingGlass,
      query: sticker.urlForSize(_kReverseSearchSize),
      runOnHost: runOnHost,
    );
    final int requestSize =
        (_kStickerSheetPreviewSize * MediaQuery.devicePixelRatioOf(context))
            .round();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: SizedBox.square(
              dimension: _kStickerSheetPreviewSize,
              child: sticker.animated
                  ? EmbedAnimatedImage(
                      animatedUrl: sticker.urlForSize(requestSize),
                      staticUrl: FluxerMediaUrl.sticker(id: sticker.id),
                      useStickerAnimationPreference: true,
                      fit: BoxFit.contain,
                      placeholder: const SizedBox.shrink(),
                    )
                  : CachedNetworkImage(
                      imageUrl: sticker.urlForSize(requestSize),
                      cacheKey: sticker.cacheKeyForSize(requestSize),
                      memCacheWidth: requestSize,
                      fit: BoxFit.contain,
                      fadeInDuration: Duration.zero,
                      fadeOutDuration: Duration.zero,
                    ),
            ),
          ),
          const SizedBox(height: 12),
          Semantics(
            header: true,
            label: sticker.name,
            excludeSemantics: true,
            child: Text(
              ':${sticker.name}:',
              textAlign: TextAlign.center,
              style: context.textStyles.heading.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: context.colors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (isFavorite)
            FluxerButton.secondary(
              label: pinLabels
                  ? l10n.stickerMenuUnpinFromTop
                  : l10n.favoritesRemoveFromFavorites,
              size: FluxerButtonSize.small,
              onPressed: onToggleFavorite,
            )
          else
            FluxerButton.primary(
              label: pinLabels
                  ? l10n.stickerMenuPinToTop
                  : l10n.favoritesAddToFavorites,
              size: FluxerButtonSize.small,
              onPressed: onToggleFavorite,
            ),
          if (reverseSearchItems.isNotEmpty) ...[
            const SizedBox(height: 16),
            FluxerMenuGroup(children: reverseSearchItems),
          ],
        ],
      ),
    );
  }
}
