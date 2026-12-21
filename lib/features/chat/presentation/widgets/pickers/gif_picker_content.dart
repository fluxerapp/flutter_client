import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/l10n/api_locale.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/gif_selection.dart';
import 'package:fluxer_app/features/chat/domain/picker_grid_metrics.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_segmented_tabs.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/search_input.dart';
import 'package:fluxer_app/features/chat/providers/pickers/gif_provider.dart';
import 'package:fluxer_app/features/chat/utils/media/gif_category_grid_layout.dart';
import 'package:fluxer_app/features/chat/utils/media/gif_preview_playback_policy.dart';
import 'package:fluxer_app/features/chat/utils/media/gif_share_id.dart';
import 'package:fluxer_app/features/chat/utils/media/klipy_utils.dart';
import 'package:fluxer_app/features/chat/utils/media/tenor_utils.dart';
import 'package:fluxer_app/features/favorites/domain/collection.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/selection.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/toggle_provider.dart';
import 'package:fluxer_app/features/favorites/utils/gif_targets.dart';
import 'package:fluxer_app/features/favorites/utils/provider_gifs.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/media/gif_tile_media.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/gestures/expandable_sheet_gestures.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const _kSearchDebounce = Duration(milliseconds: 400);
const _kMaxSearchLength = 100;
const _kMasonryCacheExtent = 700.0;
const _kGifCategoryPressHold = Duration(milliseconds: 60);
const Color _kGifCategoryPressDim = Color.fromRGBO(0, 0, 0, 0.42);
const Color _kGifFavoritesTileOverlay = Color.fromRGBO(76, 70, 218, 0.6);
const Color _kGifFavoritesTileHoverOverlay = Color.fromRGBO(76, 70, 218, 0.8);
const Color _kGifFavoritesEmptyTileOverlay = Color.fromRGBO(76, 70, 218, 1);
const double _kCategoryTileAspectRatio = 200 / 96;
const double _kCompactCategoryTileAspectRatio = 189 / 82;
const double _kCompactCategoryTileBreakpoint = 600;
const _kSkeletonTileCount = 12;
const List<double> _kSkeletonAspectRatios = <double>[
  1,
  1.78,
  0.8,
  1.33,
  1.5,
  0.75,
];

class _PickerGridMetricsScope extends InheritedWidget {
  const _PickerGridMetricsScope({required this.metrics, required super.child});

  final PickerGridMetrics metrics;

  static PickerGridMetrics of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<_PickerGridMetricsScope>()
          ?.metrics ??
      PickerGridMetrics.gif;

  @override
  bool updateShouldNotify(_PickerGridMetricsScope oldWidget) =>
      oldWidget.metrics != metrics;
}

enum _GifPickerView { landing, trending, favorites }

class _GifFavoriteLookup {
  const _GifFavoriteLookup(this.favoriteItems);

  final FavoritesCollection favoriteItems;

  bool isFavorite(GifPickerGif gif) =>
      favoriteItems.findByKeys(gifPickerFavoriteTarget(gif).keys) != null;
}

class GifPickerContent extends ConsumerStatefulWidget {
  const GifPickerContent({
    required this.onClose,
    this.onGifSelect,
    this.searchHorizontalPadding,
    this.searchTopPadding,
    this.searchBottomPadding,
    this.onSearchActivated,
    this.searchFocusNode,
    this.sheetDragHandlers,
    this.searchHeaderDecorator,
    this.desktopPopout = false,
    this.scrollController,
    this.onFavoriteItemSelect,
    this.onOpenFavorites,
    super.key,
  });

  final ValueChanged<FavoriteItemSelection>? onFavoriteItemSelect;
  final VoidCallback? onOpenFavorites;
  final VoidCallback onClose;
  final ValueChanged<FluxerSelectedGif>? onGifSelect;
  final double? searchHorizontalPadding;
  final double? searchTopPadding;
  final double? searchBottomPadding;
  final VoidCallback? onSearchActivated;
  final FocusNode? searchFocusNode;
  final ExpandableSheetDragHandlers? sheetDragHandlers;
  final Widget Function(Widget child)? searchHeaderDecorator;
  final bool desktopPopout;
  final ScrollController? scrollController;

  @override
  ConsumerState<GifPickerContent> createState() => _GifPickerContentState();
}

class _GifPickerContentState extends ConsumerState<GifPickerContent> {
  final _searchController = TextEditingController();
  Timer? _searchDebounce;
  String _debouncedQuery = '';
  _GifPickerView _view = _GifPickerView.landing;
  bool _favoritesMenuOpen = false;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final FavoriteItemsNotifier favorites = ref.read(
        favoriteItemsProvider.notifier,
      );
      unawaited(
        ref.read(favoriteItemsProvider).loadFailed
            ? favorites.retryLoad()
            : favorites.ensureLoaded(),
      );
    });
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    super.dispose();
  }

  Widget? _gifAttributionLabel(
    BuildContext context,
    GifProviderKind? provider,
  ) {
    final ({bool attributionRequired, String? displayName}) gif = ref.watch(
      instanceRuntimeConfigProvider.select(
        (InstanceRuntimeConfig config) => (
          attributionRequired: config.gifAttributionRequired,
          displayName: config.gifDisplayName,
        ),
      ),
    );
    final String? label = gif.displayName;
    if (!gif.attributionRequired ||
        provider == GifProviderKind.klipy ||
        label == null) {
      return null;
    }
    return _PoweredByLabel(label);
  }

  void _onSearchChanged() {
    final nextQuery = _searchController.text.trim();
    _searchDebounce?.cancel();

    if (nextQuery.isEmpty) {
      if (_debouncedQuery.isEmpty && _view == _GifPickerView.landing) {
        setState(() {});
        return;
      }
      setState(() {
        _debouncedQuery = '';
        _view = _GifPickerView.landing;
      });
      return;
    }

    setState(() => _view = _GifPickerView.landing);
    _searchDebounce = Timer(_kSearchDebounce, () {
      if (!mounted) {
        return;
      }
      setState(() => _debouncedQuery = nextQuery);
    });
  }

  void _flushSearch(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return;
    }
    _searchDebounce?.cancel();
    setState(() {
      _debouncedQuery = trimmed;
      _view = _GifPickerView.landing;
    });
  }

  void _setSearchTerm(String term) {
    _searchDebounce?.cancel();
    final limited = term.length > _kMaxSearchLength
        ? term.substring(0, _kMaxSearchLength)
        : term;
    _searchController.value = TextEditingValue(
      text: limited,
      selection: TextSelection.collapsed(offset: limited.length),
    );
    setState(() {
      _debouncedQuery = limited.trim();
      _view = _GifPickerView.landing;
    });
    widget.sheetDragHandlers?.expand?.call();
  }

  void _showTrending() {
    _searchDebounce?.cancel();
    _searchController.clear();
    setState(() {
      _debouncedQuery = '';
      _view = _GifPickerView.trending;
    });
    widget.sheetDragHandlers?.expand?.call();
  }

  void _goToLanding() {
    _searchDebounce?.cancel();
    _searchController.clear();
    setState(() {
      _debouncedQuery = '';
      _view = _GifPickerView.landing;
    });
  }

  void _onFavoritesTileTap() {
    _searchDebounce?.cancel();
    _searchController.clear();
    setState(() {
      _debouncedQuery = '';
      _view = _GifPickerView.favorites;
    });
    widget.sheetDragHandlers?.expand?.call();
  }

  @override
  Widget build(BuildContext context) {
    final locale = apiLocaleFromFlutterLocale(Localizations.localeOf(context));
    final provider = ref.watch(activeGifProviderProvider).value;

    return ColoredBox(
      key: const ValueKey<String>('gif-picker-content-surface'),
      color: widget.desktopPopout
          ? context.colors.backgroundPrimary
          : context.colors.chatInputBackground,
      child: Column(
        children: [
          _buildHeader(context, provider),
          Expanded(
            child: _PickerGridMetricsScope(
              metrics: widget.desktopPopout
                  ? PickerGridMetrics.popout
                  : PickerGridMetrics.gif,
              child: _buildBody(context, locale),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, GifProviderKind? provider) {
    final l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;

    if (_view != _GifPickerView.landing) {
      return _wrapSearchHeader(
        SizedBox(
          height: 56,
          child: Row(
            children: [
              FluxerTappable(
                onTap: _goToLanding,
                minSize: const Size(40, 44),
                semanticLabel: l10n.back,
                excludeChildSemantics: true,
                builder: (context, states) => Padding(
                  padding: const EdgeInsetsDirectional.only(start: 16, end: 10),
                  child: PhosphorIcon(
                    PhosphorIconsBold.caretLeft,
                    size: 16,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    _headerTitle(l10n, provider),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.channelName.copyWith(
                      color: colors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              if (_view == _GifPickerView.favorites)
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    end: PickerSearchAddonButton.endInset(context),
                  ),
                  child: PickerSearchAddonButton(
                    icon: PhosphorIconsBold.dotsThree,
                    label: l10n.gifPickerFavoriteGifOptions,
                    hasPopup: true,
                    active: _favoritesMenuOpen,
                    onPressed: (Rect anchor) =>
                        unawaited(_openFavoriteGifsMenu(anchor, provider)),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    return _wrapSearchHeader(
      PickerSearchInput(
        controller: _searchController,
        hintText: switch (provider) {
          GifProviderKind.klipy => l10n.gifPickerSearchKlipy,
          GifProviderKind.tenor => l10n.gifPickerSearchTenor,
          null => l10n.gifPickerSearch,
        },
        rightCustomElement: _gifAttributionLabel(context, provider),
        horizontalPadding: widget.searchHorizontalPadding ?? layout.s4,
        topPadding: widget.searchTopPadding ?? layout.s3,
        bottomPadding: math.max(
          widget.searchBottomPadding ?? layout.s3,
          layout.s2,
        ),
        onSubmitted: _flushSearch,
        focusNode: widget.searchFocusNode,
        onActivated: widget.onSearchActivated,
      ),
    );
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

  bool get _providerGifsOnly =>
      ref.watch(deviceFlagProvider(LocalSettingKeys.favoritesGifsProviderOnly));

  String _headerTitle(FluxerLocalizations l10n, GifProviderKind? provider) {
    if (_view == _GifPickerView.trending) {
      return l10n.gifPickerTrending;
    }
    return _providerGifsOnly && provider != null
        ? l10n.gifPickerFavoriteProviderGifs(provider.displayName)
        : l10n.gifPickerFavorites;
  }

  Future<void> _openFavoriteGifsMenu(
    Rect anchor,
    GifProviderKind? provider,
  ) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoidCallback? openFavorites = widget.onOpenFavorites;
    setState(() => _favoritesMenuOpen = true);
    await FluxerActionMenu.showReactive(
      context,
      position: anchor.bottomRight,
      anchorRect: anchor,
      placement: FluxerDesktopPlacement.belowEnd,
      sheetTitle: l10n.gifPickerFavoriteGifOptions,
      builder: (BuildContext _, WidgetRef menuRef, VoidCallback close) {
        final NotifierProvider<DeviceFlagSetting, bool> providerOnly =
            deviceFlagProvider(LocalSettingKeys.favoritesGifsProviderOnly);
        return fluxerMenuGroups(<List<Widget>>[
          if (openFavorites != null)
            <Widget>[
              FluxerMenuItem(
                label: l10n.favoriteItemsOpenFavorites,
                icon: PhosphorIconsFill.star,
                onPressed: () {
                  close();
                  openFavorites();
                },
              ),
            ],
          if (provider != null)
            <Widget>[
              FluxerMenuCheckboxItem(
                label: l10n.gifPickerProviderGifsOnly(provider.displayName),
                isChecked: menuRef.watch(providerOnly),
                onPressed: menuRef.read(providerOnly.notifier).toggle,
              ),
            ],
        ]);
      },
    );
    if (mounted) {
      setState(() => _favoritesMenuOpen = false);
    }
  }

  Widget _buildBody(BuildContext context, sdk.Locale locale) {
    final FavoritesCollection favoriteItems = ref.watch(favoriteItemsProvider);
    final List<FavoriteItem> favoriteGifs = favoriteItems.items
        .where((FavoriteItem item) => item.kind == sdk.FavoriteKind.gif)
        .toList(growable: false);
    final bool providerOnly = _providerGifsOnly;
    final List<FavoriteItem> shownGifs = providerOnly
        ? favoriteGifs.where(isProviderGif).toList(growable: false)
        : favoriteGifs;
    final FavoriteItem? newestFavoriteGif = shownGifs.firstOrNull;
    final favoriteLookup = _GifFavoriteLookup(favoriteItems);
    if (_view == _GifPickerView.favorites) {
      final Map<GifPickerGif, FavoriteItem> byGif =
          <GifPickerGif, FavoriteItem>{
            for (final FavoriteItem item in shownGifs)
              gifPickerGifFromFavorite(item): item,
          };
      if (byGif.isEmpty) {
        final l10n = FluxerLocalizations.of(context);
        final bool loadFailed =
            favoriteItems.loadFailed && !favoriteItems.isLoaded;
        if (loadFailed) {
          return _GifEmptyState(
            title: l10n.gifPickerLoadFailedTitle,
            description: l10n.gifPickerLoadFailedBody,
          );
        }
        if (!favoriteItems.isLoaded || favoriteItems.state?.ready == false) {
          return const _GifLoadingState();
        }
        final GifProviderKind? provider = ref
            .watch(activeGifProviderProvider)
            .value;
        if (providerOnly && favoriteGifs.isNotEmpty && provider != null) {
          return _GifEmptyState(
            title: l10n.gifPickerNoFavoriteProviderGifs(provider.displayName),
            description: l10n.gifPickerTurnOffProviderGifsOnly(
              provider.displayName,
            ),
          );
        }
        return _GifEmptyState(
          title: l10n.gifPickerFavoritesEmptyTitle,
          description: l10n.gifPickerFavoritesEmptyDescription,
        );
      }
      return _GifGrid(
        scrollController: widget.scrollController,
        gifs: byGif.keys.toList(),
        onGifTap: (GifPickerGif gif) => _selectFavoriteItem(byGif[gif]!),
        isGifFavorite: favoriteLookup.isFavorite,
        onGifLongPress: (gif) => _showGifActions(gif, favoriteLookup),
      );
    }
    if (_view == _GifPickerView.trending) {
      final trending = ref.watch(gifTrendingProvider(locale));
      return _AsyncGifGrid(
        scrollController: widget.scrollController,
        gifs: trending,
        onGifTap: (gif) => _selectGif(gif, locale),
        isGifFavorite: favoriteLookup.isFavorite,
        onGifLongPress: (gif) => _showGifActions(gif, favoriteLookup),
      );
    }

    final rawQuery = _searchController.text.trim();
    if (rawQuery.isNotEmpty) {
      final searchIsPending = rawQuery != _debouncedQuery;
      return searchIsPending || _debouncedQuery.isEmpty
          ? const _GifLoadingState()
          : _AsyncGifGrid(
              scrollController: widget.scrollController,
              gifs: ref.watch(
                gifSearchProvider((query: _debouncedQuery, locale: locale)),
              ),
              emptyTitle: FluxerLocalizations.of(
                context,
              ).gifPickerNoResultsTitle,
              emptyDescription: FluxerLocalizations.of(
                context,
              ).gifPickerNoResultsDescription,
              onGifTap: (gif) => _selectGif(gif, locale),
              isGifFavorite: favoriteLookup.isFavorite,
              onGifLongPress: (gif) => _showGifActions(gif, favoriteLookup),
            );
    }

    final featured = ref.watch(gifFeaturedProvider(locale));
    return featured.when(
      data: (data) => _FeaturedGifLanding(
        scrollController: widget.scrollController,
        featured: data,
        favoritePreview: newestFavoriteGif == null
            ? null
            : gifPickerGifFromFavorite(newestFavoriteGif),
        onFavoritesTap: _onFavoritesTileTap,
        onTrendingTap: _showTrending,
        onCategoryTap: _setSearchTerm,
      ),
      error: (_, _) => _GifEmptyState(
        title: FluxerLocalizations.of(context).gifPickerLoadFailedTitle,
        description: FluxerLocalizations.of(context).gifPickerLoadFailedBody,
      ),
      loading: () => const _GifLoadingState(),
    );
  }

  void _selectFavoriteItem(FavoriteItem item) {
    final bool autoSend =
        ref.read(chatPreferencesProvider).autoSendKlipyGifs &&
        !HardwareKeyboard.instance.isShiftPressed;
    widget.onFavoriteItemSelect?.call(
      FavoriteItemSelection(item: item, autoSend: autoSend),
    );
    if (autoSend) {
      widget.onClose();
    }
  }

  void _selectGif(GifPickerGif gif, sdk.Locale locale) {
    final shareId = gifShareId(gif);
    final query = _searchController.text.trim();
    if (shareId.isNotEmpty) {
      unawaited(
        ref
            .read(gifRepositoryProvider)
            .registerShare(
              provider: gif.provider,
              id: shareId,
              query: query,
              locale: locale,
            ),
      );
    }

    final shiftPressed = HardwareKeyboard.instance.isShiftPressed;
    final autoSend =
        ref.read(chatPreferencesProvider).autoSendKlipyGifs && !shiftPressed;
    final shareUrl = switch (gif.provider) {
      GifProviderKind.klipy => resolveKlipyShareUrl(
        url: gif.url,
        fallbackSlug: shareId,
      ),
      GifProviderKind.tenor =>
        shareId.isEmpty ? gif.url : buildTenorShareUrl(shareId),
    };

    widget.onGifSelect?.call(
      FluxerSelectedGif(url: shareUrl, autoSend: autoSend),
    );

    if (!shiftPressed) {
      widget.onClose();
    }
  }

  void _showGifActions(GifPickerGif gif, _GifFavoriteLookup favoriteLookup) {
    FluxerHaptics.medium();
    unawaited(
      FluxerBottomSheet.show<void>(
        context,
        builder: (sheetContext, close) => _GifActionsSheet(
          gif: gif,
          isFavorite: favoriteLookup.isFavorite(gif),
          onToggleFavorite: () {
            close();
            _toggleGifFavorite(gif);
          },
          onCopyLink: () {
            close();
            unawaited(copyToClipboard(context: context, value: gif.url));
          },
        ),
      ),
    );
  }

  void _toggleGifFavorite(GifPickerGif gif) {
    toggleFavoriteTarget(
      ref,
      FluxerLocalizations.of(context),
      gifPickerFavoriteTarget(gif),
    );
  }
}

class _FeaturedGifLanding extends StatelessWidget {
  const _FeaturedGifLanding({
    required this.featured,
    required this.onTrendingTap,
    required this.onCategoryTap,
    required this.onFavoritesTap,
    this.favoritePreview,
    this.scrollController,
  });

  final GifPickerFeatured featured;
  final GifPickerGif? favoritePreview;
  final VoidCallback onFavoritesTap;
  final VoidCallback onTrendingTap;
  final ValueChanged<String> onCategoryTap;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    final l10n = FluxerLocalizations.of(context);
    final categories = <_GifCategoryData>[
      _GifCategoryData(
        title: l10n.gifPickerFavorites,
        previewUrl: _bestPreviewUrl(favoritePreview),
        sourceUrl: _bestSourceUrl(favoritePreview),
        icon: PhosphorIconsFill.star,
        overlayColor: favoritePreview == null
            ? _kGifFavoritesEmptyTileOverlay
            : _kGifFavoritesTileOverlay,
        hoverOverlayColor: favoritePreview == null
            ? _kGifFavoritesEmptyTileOverlay
            : _kGifFavoritesTileHoverOverlay,
        onTap: onFavoritesTap,
      ),
      _GifCategoryData(
        title: l10n.gifPickerTrending,
        previewUrl: _bestPreviewUrl(
          featured.gifs.isEmpty ? null : featured.gifs.first,
        ),
        sourceUrl: _bestSourceUrl(
          featured.gifs.isEmpty ? null : featured.gifs.first,
        ),
        icon: PhosphorIconsFill.trendUp,
        onTap: onTrendingTap,
      ),
      ...featured.categories.map(
        (category) => _GifCategoryData(
          title: category.name,
          previewUrl: category.proxySrc.isNotEmpty
              ? category.proxySrc
              : category.src,
          sourceUrl: category.src,
          onTap: () => onCategoryTap(category.name),
        ),
      ),
    ];

    return _CategoryGrid(
      scrollController: scrollController,
      categories: categories,
    );
  }

  static String _bestPreviewUrl(GifPickerGif? gif) {
    if (gif == null) {
      return '';
    }
    if (gif.proxySrc.isNotEmpty) {
      return gif.proxySrc;
    }
    if (gif.src.isNotEmpty) {
      return gif.src;
    }
    return gif.url;
  }

  static String _bestSourceUrl(GifPickerGif? gif) {
    if (gif == null) {
      return '';
    }
    if (gif.src.isNotEmpty) {
      return gif.src;
    }
    return gif.url;
  }
}

class _AsyncGifGrid extends StatelessWidget {
  const _AsyncGifGrid({
    required this.gifs,
    required this.onGifTap,
    required this.isGifFavorite,
    required this.onGifLongPress,
    this.scrollController,
    this.emptyTitle,
    this.emptyDescription,
  });

  final AsyncValue<List<GifPickerGif>> gifs;
  final ValueChanged<GifPickerGif> onGifTap;
  final bool Function(GifPickerGif gif) isGifFavorite;
  final ValueChanged<GifPickerGif> onGifLongPress;
  final ScrollController? scrollController;
  final String? emptyTitle;
  final String? emptyDescription;

  @override
  Widget build(BuildContext context) => gifs.when(
    data: (items) {
      if (items.isEmpty) {
        return _GifEmptyState(
          title:
              emptyTitle ??
              FluxerLocalizations.of(context).gifPickerNoResultsTitle,
          description:
              emptyDescription ??
              FluxerLocalizations.of(context).gifPickerNoResultsDescription,
        );
      }
      return _GifGrid(
        scrollController: scrollController,
        gifs: items,
        onGifTap: onGifTap,
        isGifFavorite: isGifFavorite,
        onGifLongPress: onGifLongPress,
      );
    },
    error: (_, _) => _GifEmptyState(
      title: FluxerLocalizations.of(context).gifPickerLoadFailedTitle,
      description: FluxerLocalizations.of(context).gifPickerLoadFailedBody,
    ),
    loading: () => const _GifLoadingState(),
  );
}

class _GifGrid extends StatelessWidget {
  const _GifGrid({
    required this.gifs,
    required this.onGifTap,
    required this.isGifFavorite,
    required this.onGifLongPress,
    this.scrollController,
  });

  final List<GifPickerGif> gifs;
  final ValueChanged<GifPickerGif> onGifTap;
  final bool Function(GifPickerGif gif) isGifFavorite;
  final ValueChanged<GifPickerGif> onGifLongPress;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) => _VirtualMasonryGrid(
    scrollController: scrollController,
    items: List<Object>.from(gifs),
    aspectRatioFor: (item) {
      final gif = item as GifPickerGif;
      return _aspectRatioFromDimensions(gif.width, gif.height);
    },
    itemKeyFor: (item) {
      final gif = item as GifPickerGif;
      return '${gif.provider.name}:${gif.id}:${gif.url}';
    },
    itemBuilder: (context, item, {required isAnimatedImagePlaybackAllowed}) {
      final gif = item as GifPickerGif;
      final title = gif.title.trim().isEmpty
          ? parseKlipyTitleFromUrl(gif.url)
          : gif.title;
      return _GifTile(
        title: title,
        previewUrl: gif.proxySrc.isNotEmpty ? gif.proxySrc : gif.src,
        sourceUrl: gif.src,
        placeholder: gif.placeholder,
        allowAnimatedImagePlayback: isAnimatedImagePlaybackAllowed,
        isFavorite: isGifFavorite(gif),
        onTap: () => onGifTap(gif),
        onLongPress: () => onGifLongPress(gif),
      );
    },
  );
}

class _CategoryGrid extends StatefulWidget {
  const _CategoryGrid({required this.categories, this.scrollController});

  final List<_GifCategoryData> categories;
  final ScrollController? scrollController;

  @override
  State<_CategoryGrid> createState() => _CategoryGridState();
}

class _CategoryGridState extends State<_CategoryGrid> {
  ScrollController? _ownedScrollController;
  var _scrollUpdateScheduled = false;
  int? _pressedIndex;
  Timer? _pressTimer;

  ScrollController get _scrollController =>
      widget.scrollController ??
      (_ownedScrollController ??= ScrollController());

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scheduleScrollUpdate);
  }

  @override
  void dispose() {
    _pressTimer?.cancel();
    _scrollController.removeListener(_scheduleScrollUpdate);
    if (widget.scrollController == null) {
      _ownedScrollController?.dispose();
    }
    super.dispose();
  }

  void _onCategoryTap(int index) {
    if (_pressedIndex != null) {
      return;
    }
    final VoidCallback onTap = widget.categories[index].onTap;
    setState(() => _pressedIndex = index);
    _pressTimer = Timer(_kGifCategoryPressHold, () {
      onTap();
      if (mounted) {
        setState(() => _pressedIndex = null);
      }
    });
  }

  void _scheduleScrollUpdate() {
    if (_scrollUpdateScheduled) {
      return;
    }

    _scrollUpdateScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollUpdateScheduled = false;
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final PickerGridMetrics metrics = _PickerGridMetricsScope.of(context);
    final gap = metrics.gap;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width <= 0) {
          return const SizedBox.shrink();
        }

        final columnCount = metrics.columnsFor(width, maxColumns: 4);
        final tileWidth = metrics.laneWidth(width, columnCount);
        final tileHeight = tileWidth / _categoryTileAspectRatioFor(context);
        final viewportHeight = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : MediaQuery.sizeOf(context).height;
        final scrollOffset =
            (_scrollController.hasClients ? _scrollController.offset : 0.0) -
            metrics.top;
        final visibleIndexes = visibleGifCategoryIndexes(
          itemCount: widget.categories.length,
          columnCount: columnCount,
          tileHeight: tileHeight,
          gap: gap,
          scrollOffset: scrollOffset,
          viewportHeight: viewportHeight,
        );
        final animatedImagePlaybackIndexes = _allowedCategoryPreviewIndexes(
          tileHeight: tileHeight,
          columnCount: columnCount,
          metrics: metrics,
          scrollOffset: scrollOffset,
          viewportHeight: viewportHeight,
        );
        final contentHeight =
            metrics.top +
            gifCategoryGridContentHeight(
              itemCount: widget.categories.length,
              columnCount: columnCount,
              tileHeight: tileHeight,
              gap: gap,
              bottomPadding: metrics.padding,
            );

        return SingleChildScrollView(
          controller: _scrollController,
          child: SizedBox(
            height: contentHeight,
            child: Stack(
              children: [
                for (final index in visibleIndexes)
                  _buildPositionedCategoryTile(
                    metrics: metrics,
                    index: index,
                    tileWidth: tileWidth,
                    tileHeight: tileHeight,
                    columnCount: columnCount,
                    allowAnimatedImagePlayback: animatedImagePlaybackIndexes
                        .contains(index),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPositionedCategoryTile({
    required PickerGridMetrics metrics,
    required int index,
    required double tileWidth,
    required double tileHeight,
    required int columnCount,
    required bool allowAnimatedImagePlayback,
  }) {
    final category = widget.categories[index];
    final row = index ~/ columnCount;
    final column = index % columnCount;
    final top = metrics.top + row * (tileHeight + metrics.gap);
    final left = metrics.laneLeft(column, tileWidth);

    return PositionedDirectional(
      key: ValueKey<String>('${category.title}:${category.previewUrl}'),
      start: left,
      top: top,
      width: tileWidth,
      height: tileHeight,
      child: RepaintBoundary(
        child: _GifTile(
          title: category.title,
          previewUrl: category.previewUrl,
          sourceUrl: category.sourceUrl,
          icon: category.icon,
          isCategory: true,
          categoryOverlayColor: category.overlayColor,
          categoryHoverOverlayColor: category.hoverOverlayColor,
          allowAnimatedImagePlayback: allowAnimatedImagePlayback,
          dimmed: index == _pressedIndex,
          onTap: () => _onCategoryTap(index),
        ),
      ),
    );
  }

  Set<int> _allowedCategoryPreviewIndexes({
    required double tileHeight,
    required int columnCount,
    required PickerGridMetrics metrics,
    required double scrollOffset,
    required double viewportHeight,
  }) {
    final rowStride = tileHeight + metrics.gap;
    final viewportBottom = scrollOffset + viewportHeight;

    return visibleGifPreviewIndexes(
      candidates: _categoryPreviewCandidates(
        tileHeight: tileHeight,
        rowStride: rowStride,
        columnCount: columnCount,
      ),
      viewportTop: scrollOffset,
      viewportBottom: viewportBottom,
    );
  }

  Iterable<GifPreviewPlaybackCandidate> _categoryPreviewCandidates({
    required double tileHeight,
    required double rowStride,
    required int columnCount,
  }) sync* {
    for (var index = 0; index < widget.categories.length; index++) {
      final category = widget.categories[index];
      if (category.previewUrl.isEmpty && category.sourceUrl.isEmpty) {
        continue;
      }
      final top = (index ~/ columnCount) * rowStride;
      yield GifPreviewPlaybackCandidate(
        index: index,
        top: top,
        bottom: top + tileHeight,
      );
    }
  }
}

class _VirtualMasonryGrid extends StatefulWidget {
  const _VirtualMasonryGrid({
    required this.items,
    required this.aspectRatioFor,
    required this.itemKeyFor,
    required this.itemBuilder,
    this.scrollController,
    super.key,
  });

  final List<Object> items;
  final double Function(Object item) aspectRatioFor;
  final String Function(Object item) itemKeyFor;
  final Widget Function(
    BuildContext context,
    Object item, {
    required bool isAnimatedImagePlaybackAllowed,
  })
  itemBuilder;
  final ScrollController? scrollController;

  @override
  State<_VirtualMasonryGrid> createState() => _VirtualMasonryGridState();
}

class _VirtualMasonryGridState extends State<_VirtualMasonryGrid> {
  ScrollController? _ownedScrollController;
  var _itemsVersion = 0;
  int? _layoutItemsVersion;
  double? _layoutColumnWidth;
  int? _layoutColumnCount;
  PickerGridMetrics? _layoutMetrics;
  List<_MasonryPosition> _layoutPositions = const <_MasonryPosition>[];
  var _layoutContentHeight = 0.0;
  var _scrollUpdateScheduled = false;

  ScrollController get _scrollController =>
      widget.scrollController ??
      (_ownedScrollController ??= ScrollController());

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scheduleScrollUpdate);
  }

  @override
  void didUpdateWidget(_VirtualMasonryGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_sameItems(oldWidget, widget)) {
      _itemsVersion++;
      _invalidateLayoutCache();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _scrollController.hasClients) {
          _scrollController.jumpTo(0);
        }
      });
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scheduleScrollUpdate);
    if (widget.scrollController == null) {
      _ownedScrollController?.dispose();
    }
    super.dispose();
  }

  void _scheduleScrollUpdate() {
    if (_scrollUpdateScheduled) {
      return;
    }

    _scrollUpdateScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollUpdateScheduled = false;
      if (mounted) {
        setState(() {});
      }
    });
  }

  bool _sameItems(_VirtualMasonryGrid previous, _VirtualMasonryGrid next) {
    if (previous.items.length != next.items.length) {
      return false;
    }
    for (var i = 0; i < previous.items.length; i++) {
      final previousItem = previous.items[i];
      final nextItem = next.items[i];
      if (previous.itemKeyFor(previousItem) != next.itemKeyFor(nextItem)) {
        return false;
      }
      if (previous.aspectRatioFor(previousItem) !=
          next.aspectRatioFor(nextItem)) {
        return false;
      }
    }
    return true;
  }

  void _invalidateLayoutCache() {
    _layoutItemsVersion = null;
    _layoutPositions = const <_MasonryPosition>[];
    _layoutContentHeight = 0;
  }

  @override
  Widget build(BuildContext context) {
    final PickerGridMetrics metrics = _PickerGridMetricsScope.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width <= 0) {
          return const SizedBox.shrink();
        }

        final columnCount = metrics.columnsFor(width, maxColumns: 4);
        final columnWidth = metrics.laneWidth(width, columnCount);
        final positions = _positionsForLayout(
          columnWidth: columnWidth,
          columnCount: columnCount,
          metrics: metrics,
        );
        final contentHeight = _layoutContentHeight;
        final scrollOffset = _scrollController.hasClients
            ? _scrollController.offset
            : 0.0;
        final viewportHeight = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : MediaQuery.sizeOf(context).height;
        final visibleTop = scrollOffset - _kMasonryCacheExtent;
        final visibleBottom =
            scrollOffset + viewportHeight + _kMasonryCacheExtent;
        final visiblePositions = positions
            .where(
              (position) =>
                  position.bottom >= visibleTop &&
                  position.top <= visibleBottom,
            )
            .toList(growable: false);
        final viewportBottom = scrollOffset + viewportHeight;
        final animatedImagePlaybackIndexes = _allowedAnimatedImageIndexes(
          positions: positions,
          viewportTop: scrollOffset,
          viewportBottom: viewportBottom,
        );

        return SingleChildScrollView(
          controller: _scrollController,
          child: SizedBox(
            height: contentHeight,
            child: Stack(
              children: [
                for (final position in visiblePositions)
                  PositionedDirectional(
                    key: ValueKey<String>(
                      widget.itemKeyFor(widget.items[position.index]),
                    ),
                    start: position.left,
                    top: position.top,
                    width: position.width,
                    height: position.height,
                    child: widget.itemBuilder(
                      context,
                      widget.items[position.index],
                      isAnimatedImagePlaybackAllowed:
                          animatedImagePlaybackIndexes.contains(position.index),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Set<int> _allowedAnimatedImageIndexes({
    required List<_MasonryPosition> positions,
    required double viewportTop,
    required double viewportBottom,
  }) => visibleGifPreviewIndexes(
    candidates: _playbackCandidatesForPositions(positions).where((candidate) {
      final item = widget.items[candidate.index];
      return _isAnimatedImagePlaybackCandidate(item);
    }),
    viewportTop: viewportTop,
    viewportBottom: viewportBottom,
  );

  Iterable<GifPreviewPlaybackCandidate> _playbackCandidatesForPositions(
    List<_MasonryPosition> positions,
  ) => positions.map(
    (position) => GifPreviewPlaybackCandidate(
      index: position.index,
      top: position.top,
      bottom: position.bottom,
    ),
  );

  bool _isAnimatedImagePlaybackCandidate(Object item) => item is GifPickerGif;

  List<_MasonryPosition> _positionsForLayout({
    required double columnWidth,
    required int columnCount,
    required PickerGridMetrics metrics,
  }) {
    if (_layoutItemsVersion == _itemsVersion &&
        _layoutColumnWidth == columnWidth &&
        _layoutColumnCount == columnCount &&
        _layoutMetrics == metrics) {
      return _layoutPositions;
    }

    final positions = _computeMasonryPositions(
      columnWidth: columnWidth,
      columnCount: columnCount,
      metrics: metrics,
    );
    _layoutItemsVersion = _itemsVersion;
    _layoutColumnWidth = columnWidth;
    _layoutColumnCount = columnCount;
    _layoutMetrics = metrics;
    _layoutPositions = positions;
    _layoutContentHeight = positions.isEmpty
        ? 0.0
        : positions.map((p) => p.bottom).reduce((a, b) => a > b ? a : b) +
              metrics.padding;
    return positions;
  }

  List<_MasonryPosition> _computeMasonryPositions({
    required double columnWidth,
    required int columnCount,
    required PickerGridMetrics metrics,
  }) {
    final double gap = metrics.gap;
    final columnHeights = List<double>.filled(columnCount, metrics.top);
    final positions = <_MasonryPosition>[];

    for (var i = 0; i < widget.items.length; i++) {
      var column = 0;
      for (var j = 1; j < columnHeights.length; j++) {
        if (columnHeights[j] < columnHeights[column]) {
          column = j;
        }
      }

      final aspectRatio = widget.aspectRatioFor(widget.items[i]);
      final itemHeight = aspectRatio > 0
          ? columnWidth / aspectRatio
          : columnWidth;
      final left = metrics.laneLeft(column, columnWidth);
      final top = columnHeights[column];
      positions.add(
        _MasonryPosition(
          index: i,
          left: left,
          top: top,
          width: columnWidth,
          height: itemHeight,
        ),
      );
      columnHeights[column] += itemHeight + gap;
    }

    return positions;
  }
}

double _categoryTileAspectRatioFor(BuildContext context) {
  final screenSize = MediaQuery.sizeOf(context);
  if (screenSize.shortestSide < _kCompactCategoryTileBreakpoint) {
    return _kCompactCategoryTileAspectRatio;
  }
  return _kCategoryTileAspectRatio;
}

class _MasonryPosition {
  const _MasonryPosition({
    required this.index,
    required this.left,
    required this.top,
    required this.width,
    required this.height,
  });

  final int index;
  final double left;
  final double top;
  final double width;
  final double height;

  double get bottom => top + height;
}

class _GifCategoryData {
  const _GifCategoryData({
    required this.title,
    required this.previewUrl,
    required this.sourceUrl,
    required this.onTap,
    this.icon,
    this.overlayColor,
    this.hoverOverlayColor,
  });

  final String title;
  final String previewUrl;
  final String sourceUrl;
  final VoidCallback onTap;
  final IconData? icon;
  final Color? overlayColor;
  final Color? hoverOverlayColor;
}

class _GifTile extends StatelessWidget {
  const _GifTile({
    required this.title,
    required this.previewUrl,
    required this.sourceUrl,
    required this.onTap,
    this.placeholder,
    this.onLongPress,
    this.icon,
    this.isCategory = false,
    this.categoryOverlayColor,
    this.categoryHoverOverlayColor,
    this.isFavorite = false,
    this.allowAnimatedImagePlayback = true,
    this.dimmed = false,
  });

  static const double _kDesktopRadius = 6;
  static const double _kBorderWidth = 1;
  static const double _kDesktopTitleSize = 16;
  static const double _kDesktopIconSize = 20;
  static const double _kDesktopTitleGap = 4;
  static const double _kTouchTitleSize = 15;
  static const double _kTouchIconSize = 16;
  static const double _kTouchTitleGap = 6;

  final String title;
  final String previewUrl;
  final String sourceUrl;
  final String? placeholder;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final IconData? icon;
  final bool isCategory;
  final Color? categoryOverlayColor;
  final Color? categoryHoverOverlayColor;
  final bool isFavorite;
  final bool allowAnimatedImagePlayback;
  final bool dimmed;

  Color _overlayColor({required bool isLight, required bool highlighted}) {
    final Color? custom = highlighted
        ? categoryHoverOverlayColor ?? categoryOverlayColor
        : categoryOverlayColor;
    if (custom != null) {
      return custom;
    }
    if (isCategory) {
      if (highlighted) {
        return isLight
            ? const Color.fromRGBO(255, 255, 255, 0.36)
            : const Color.fromRGBO(0, 0, 0, 0.5);
      }
      return isLight
          ? const Color.fromRGBO(255, 255, 255, 0.56)
          : const Color.fromRGBO(0, 0, 0, 0.6);
    }
    if (highlighted) {
      return isLight
          ? const Color.fromRGBO(255, 255, 255, 0.04)
          : const Color.fromRGBO(0, 0, 0, 0.04);
    }
    return isLight
        ? const Color.fromRGBO(255, 255, 255, 0.16)
        : const Color.fromRGBO(0, 0, 0, 0.18);
  }

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    final colors = context.colors;
    final isLight = Theme.of(context).brightness == Brightness.light;
    final bool desktop = usesDesktopPointerUi(context);
    final BorderRadius outerRadius = desktop
        ? BorderRadius.circular(_kDesktopRadius)
        : layout.radiusSm;
    final BorderRadius innerRadius =
        outerRadius - BorderRadius.circular(_kBorderWidth);

    final VoidCallback? longPress = onLongPress;
    return FluxerTappable(
      onTap: onTap,
      onLongPress: longPress,
      semanticLabel: !isCategory && isFavorite
          ? FluxerLocalizations.of(context).pickerA11yFavoritedItem(title)
          : title,
      customSemanticsActions: longPress == null
          ? null
          : <CustomSemanticsAction, VoidCallback>{
              CustomSemanticsAction(
                label: FluxerLocalizations.of(context).a11yMoreOptions,
              ): longPress,
            },
      excludeChildSemantics: true,
      focusRingRadius: outerRadius,
      builder: (context, states) {
        final bool hovered = states.contains(WidgetState.hovered);
        final bool focused = states.contains(WidgetState.focused);
        final bool highlighted = desktop && (hovered || focused);
        final Color overlayColor = _overlayColor(
          isLight: isLight,
          highlighted: highlighted,
        );
        final textColor = categoryOverlayColor != null
            ? Colors.white
            : isCategory && isLight
            ? colors.textPrimary
            : Colors.white;

        return Container(
          padding: const EdgeInsets.all(_kBorderWidth),
          decoration: BoxDecoration(
            color: colors.backgroundSecondary,
            borderRadius: outerRadius,
            border: Border.all(
              color: highlighted
                  ? colors.brandPrimaryLight
                  : hovered
                  ? colors.backgroundModifierAccentFocus
                  : Colors.transparent,
            ),
          ),
          child: ClipRRect(
            borderRadius: innerRadius,
            child: Stack(
              fit: StackFit.expand,
              children: [
                FluxerGifTileMedia(
                  proxySrc: previewUrl,
                  sourceUrl: sourceUrl,
                  placeholder: placeholder,
                  hovered: hovered,
                  focused: focused,
                  inViewport: allowAnimatedImagePlayback,
                ),
                ColoredBox(color: overlayColor),
                if (isCategory)
                  Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: layout.s2),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: desktop ? _kDesktopTitleGap : _kTouchTitleGap,
                        children: [
                          if (icon != null)
                            PhosphorIcon(
                              icon!,
                              size: desktop
                                  ? _kDesktopIconSize
                                  : _kTouchIconSize,
                              color: textColor,
                            ),
                          Flexible(
                            child: Text(
                              title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: context.textStyles.channelName.copyWith(
                                color: textColor,
                                fontSize: desktop
                                    ? _kDesktopTitleSize
                                    : _kTouchTitleSize,
                                fontWeight: FontWeight.w600,
                                height: 1,
                                shadows: isLight
                                    ? null
                                    : const [
                                        Shadow(
                                          offset: Offset(0, 1),
                                          blurRadius: 1,
                                        ),
                                      ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (dimmed) const ColoredBox(color: _kGifCategoryPressDim),
                if (!isCategory && isFavorite)
                  PositionedDirectional(
                    top: layout.s2,
                    end: layout.s2,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.62),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(layout.s1),
                        child: const PhosphorIcon(
                          PhosphorIconsFill.star,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

double _aspectRatioFromDimensions(int width, int height) {
  if (width <= 0 || height <= 0) {
    return 1;
  }
  return width / height;
}

class _GifLoadingState extends StatelessWidget {
  const _GifLoadingState();

  @override
  Widget build(BuildContext context) => const _GifSkeletonGrid();
}

class _GifSkeletonGrid extends StatelessWidget {
  const _GifSkeletonGrid();

  @override
  Widget build(BuildContext context) => _VirtualMasonryGrid(
    key: const ValueKey<String>('gif-picker-skeleton-grid'),
    items: List<Object>.generate(_kSkeletonTileCount, _GifSkeletonItem.new),
    aspectRatioFor: (item) =>
        _kSkeletonAspectRatios[(item as _GifSkeletonItem).index %
            _kSkeletonAspectRatios.length],
    itemKeyFor: (item) => 'gif-skeleton-${(item as _GifSkeletonItem).index}',
    itemBuilder: (context, item, {required isAnimatedImagePlaybackAllowed}) {
      return _GifSkeletonTile(index: (item as _GifSkeletonItem).index);
    },
  );
}

class _GifSkeletonItem {
  const _GifSkeletonItem(this.index);

  final int index;
}

class _GifSkeletonTile extends StatelessWidget {
  const _GifSkeletonTile({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    return DecoratedBox(
      key: ValueKey<String>('gif-picker-skeleton-tile-$index'),
      decoration: BoxDecoration(
        color: expressionTabsTrackColor(context),
        borderRadius: layout.radiusSm,
      ),
    );
  }
}

class _GifEmptyState extends StatelessWidget {
  const _GifEmptyState({required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(layout.s4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PhosphorIcon(
              PhosphorIconsBold.smileySad,
              size: 42,
              color: colors.textTertiary,
            ),
            SizedBox(height: layout.s2),
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.textStyles.channelName.copyWith(
                color: colors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: layout.s1),
            Text(
              description,
              textAlign: TextAlign.center,
              style: context.textStyles.bodySmall.copyWith(
                color: colors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PoweredByLabel extends StatelessWidget {
  const _PoweredByLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Text(
      label,
      style: context.textStyles.smallText.copyWith(
        color: colors.textTertiary,
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
      ),
    );
  }
}

class _GifActionsSheet extends StatelessWidget {
  const _GifActionsSheet({
    required this.gif,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onCopyLink,
  });

  final GifPickerGif gif;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final VoidCallback onCopyLink;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final double maxPreviewHeight = MediaQuery.sizeOf(context).height * 0.5;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxPreviewHeight),
            child: AspectRatio(
              aspectRatio: _aspectRatioFromDimensions(gif.width, gif.height),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: FluxerGifTileMedia(
                  proxySrc: gif.proxySrc,
                  sourceUrl: gif.src,
                  placeholder: gif.placeholder,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (isFavorite)
            FluxerButton.secondary(
              label: l10n.favoriteItemsRemoveFromFavorites,
              size: FluxerButtonSize.small,
              onPressed: onToggleFavorite,
            )
          else
            FluxerButton.primary(
              label: l10n.favoriteItemsAddToFavorites,
              size: FluxerButtonSize.small,
              onPressed: onToggleFavorite,
            ),
          if (gif.url.isNotEmpty) ...[
            const SizedBox(height: 8),
            FluxerButton.secondary(
              label: l10n.mediaViewerCopyLink,
              size: FluxerButtonSize.small,
              onPressed: onCopyLink,
            ),
          ],
        ],
      ),
    );
  }
}
