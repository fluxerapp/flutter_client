import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/collection.dart';
import 'package:fluxer_app/features/favorites/domain/editor_focus.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/library_layout.dart';
import 'package:fluxer_app/features/favorites/domain/library_selection.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/add_link/dialog.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/display/stale_notice.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/editor/form.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/editor/sheet.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/item_menu/menu.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/library/grid_tile.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/library/item_keys.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/library/notice.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/library/row.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/library/toolbar.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/upload/drop_zone.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/upload/pick.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/services/remote_results.dart';
import 'package:fluxer_app/features/favorites/utils/collection.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_section.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';
import 'package:fluxer_dart/export.dart' as sdk;
import 'package:intl/intl.dart';
import 'package:visibility_detector/visibility_detector.dart';

class FavoritesLibrary extends ConsumerStatefulWidget {
  const FavoritesLibrary({required this.selection, super.key});

  final FavoritesLibrarySelection selection;

  @override
  ConsumerState<FavoritesLibrary> createState() => _FavoritesLibraryState();
}

class _FavoritesLibraryState extends ConsumerState<FavoritesLibrary> {
  static const int _kPage = 50;
  static const int _kPagesPerStep = 4;
  static const double _kNarrow = 640;
  static const double _kGridMin = 112;
  static const double _kGridGap = 12;
  static const double _kThumb = 40;

  final TextEditingController _query = TextEditingController();
  late final FavoritesRemoteResults _remote = FavoritesRemoteResults(
    () => ref.read(favoriteItemsRepositoryProvider),
  )..addListener(_onRemoteChanged);
  String _queryText = '';
  sdk.FavoriteKind? _chosenKind;
  FavoriteSort _sort = FavoriteSort.added;
  FavoritesLibraryLayout _layout = FavoritesLibraryLayout.list;
  String? _openKey;
  FavoriteEditorFocus? _focus;
  String? _menuKey;
  int _limit = _kPage;
  bool _retrying = false;
  List<FavoriteItem> _visible = const <FavoriteItem>[];
  ({
    FavoritesCollection collection,
    List<FavoriteItem> remote,
    sdk.FavoriteKind? kind,
    String query,
    FavoriteSort sort,
  })?
  _resultsKey;

  FavoritesLibrarySelection get _selection => widget.selection;

  @override
  void initState() {
    super.initState();
    _selection.addListener(_onSelectionChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(ref.read(favoriteItemsProvider.notifier).ensureLoaded());
      }
    });
  }

  @override
  void didUpdateWidget(FavoritesLibrary oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selection != widget.selection) {
      oldWidget.selection.removeListener(_onSelectionChanged);
      widget.selection.addListener(_onSelectionChanged);
      _resultsKey = null;
    }
  }

  @override
  void dispose() {
    _selection.removeListener(_onSelectionChanged);
    _remote
      ..removeListener(_onRemoteChanged)
      ..dispose();
    _query.dispose();
    super.dispose();
  }

  void _onRemoteChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _onSelectionChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _resetLimit() => _limit = _kPage;

  bool get _touch => isTouchPrimaryInput(ref) || !usesDesktopPointerUi(context);

  void _toggleOpen(FavoriteItem item) {
    setState(() {
      _focus = null;
      _openKey = _openKey == item.renderKey ? null : item.renderKey;
    });
  }

  void _openWithFocus(FavoriteItem item, FavoriteEditorFocus focus) {
    if (_touch) {
      unawaited(showFavoriteEditor(context, item, focus: focus));
      return;
    }
    setState(() {
      _openKey = item.renderKey;
      _focus = focus;
    });
  }

  void _activate(FavoriteItem item, {required bool shift}) {
    if (_selection.selecting) {
      _selection.toggle(item, shift: shift);
      return;
    }
    if (_touch) {
      unawaited(showFavoriteEditor(context, item));
      return;
    }
    _toggleOpen(item);
  }

  void _longPress(FavoriteItem item) {
    FluxerHaptics.selection();
    if (_selection.selecting) {
      _selection.toggle(item);
      return;
    }
    setState(() => _openKey = null);
    _selection.start(item);
  }

  void _remove(FavoriteItem item) {
    unawaited(
      ref
          .read(favoriteItemsProvider.notifier)
          .unfavorite(FluxerLocalizations.of(context), item),
    );
  }

  void _menu(FavoriteItem item, {Rect? anchor, Offset? position}) {
    setState(() => _menuKey = item.renderKey);
    unawaited(
      showFavoriteItemMenu(
        context,
        ref,
        item,
        anchorRect: anchor,
        position: position,
        actions: FavoriteItemActions(
          onRename: () => _openWithFocus(item, FavoriteEditorFocus.name),
          onEditTags: () => _openWithFocus(item, FavoriteEditorFocus.tags),
        ),
      ).whenComplete(() {
        if (mounted && _menuKey == item.renderKey) {
          setState(() => _menuKey = null);
        }
      }),
    );
  }

  void _upload() => unawaited(pickFavoriteUploads(context));

  void _toggleSelecting() {
    setState(() => _openKey = null);
    if (_selection.selecting) {
      _selection.stop();
    } else {
      _selection.start();
    }
  }

  void _showMore() {
    if (_limit >= _visible.length) {
      _remote.loadMore();
    }
    setState(() => _limit += _kPage * _kPagesPerStep);
  }

  Future<void> _retry() async {
    setState(() => _retrying = true);
    try {
      await ref.read(favoriteItemsProvider.notifier).retryLoad();
    } finally {
      if (mounted) {
        setState(() => _retrying = false);
      }
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || !_selection.selecting) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      _selection.stop();
      return KeyEventResult.handled;
    }
    final bool command = isMacOsKeybindPlatform
        ? HardwareKeyboard.instance.isMetaPressed
        : HardwareKeyboard.instance.isControlPressed;
    if (command && event.logicalKey == LogicalKeyboardKey.keyA) {
      _selection.selectAllVisible();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  FavoritesLibraryItemActions get _actions => FavoritesLibraryItemActions(
    onActivate: _activate,
    onMenu: _menu,
    onLongPress: _longPress,
    onRename: (FavoriteItem item) =>
        _openWithFocus(item, FavoriteEditorFocus.name),
    onRemove: _remove,
  );

  List<FavoriteItem> _results(
    FavoritesCollection collection,
    sdk.FavoriteKind? kind,
  ) {
    final List<FavoriteItem> remote = _remote.items;
    final ({
      FavoritesCollection collection,
      List<FavoriteItem> remote,
      sdk.FavoriteKind? kind,
      String query,
      FavoriteSort sort,
    })
    key = (
      collection: collection,
      remote: remote,
      kind: kind,
      query: _queryText,
      sort: _sort,
    );
    if (key == _resultsKey) {
      return _visible;
    }
    _resultsKey = key;
    final List<FavoriteItem> known = mergeFavoritesResults(
      collection.items,
      remote,
      removedIds: collection.removedIds,
    );
    final List<FavoriteItem> merged = mergeFavoritesResults(
      filterFavoriteItems(collection.items, kind: kind, query: _queryText),
      remote,
      removedIds: collection.removedIds,
    );
    _visible = _queryText.trim().isNotEmpty
        ? merged
        : sortFavoriteItems(merged, _sort);
    if (_selection.sync(visible: _visible, known: known)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _selection.notifySynced();
      });
    }
    return _visible;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FavoritesCollection collection = ref.watch(favoriteItemsProvider);
    final sdk.FavoriteKind? kind =
        _chosenKind == null || collection.presentKinds.contains(_chosenKind)
        ? _chosenKind
        : null;
    final bool remoteEnabled = !collection.isComplete;
    final String? oldest = collection.oldestHeldId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _remote.update(
          enabled: remoteEnabled,
          query: _queryText,
          kind: kind,
          oldestHeldId: oldest,
        );
      }
    });
    final List<FavoriteItem> visible = _results(collection, kind);
    final bool loaded = collection.status == FavoritesLoadStatus.loaded;
    final bool desktop = usesDesktopPointerUi(context);
    final TextStyle countStyle =
        (desktop
                ? context.textStyles.heading.copyWith(fontSize: 18, height: 1.3)
                : context.textStyles.categoryName)
            .copyWith(
              color: context.colors.textTertiary,
              fontWeight: FontWeight.w500,
            );
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: _onKey,
      child: FluxerSettingsSection(
        sectionId: 'favorites-library',
        title: l10n.favoriteItemsYourFavorites,
        titleAccessory: collection.items.isEmpty
            ? null
            : Text(
                NumberFormat.decimalPattern(
                  l10n.localeName,
                ).format(collection.total),
                style: countStyle,
              ),
        children: <Widget>[
          FavoritesFileDropZone(
            enabled: loaded,
            child: _body(context, l10n, collection, visible, loaded),
          ),
        ],
      ),
    );
  }

  Widget _body(
    BuildContext context,
    FluxerLocalizations l10n,
    FavoritesCollection collection,
    List<FavoriteItem> visible,
    bool loaded,
  ) {
    final bool touch = _touch;
    if (!loaded) {
      if (!collection.loadFailed) {
        return const FavoritesLibraryNotice(
          action: FluxerLoadingSpinner(size: FluxerLoadingSpinnerSize.small),
        );
      }
      return FavoritesLibraryNotice(
        icon: PhosphorIconsFill.warningCircle,
        title: l10n.favoriteItemsLoadFailed,
        action: FluxerButton.secondary(
          label: l10n.favoriteItemsTryAgain,
          size: FluxerButtonSize.small,
          fitContent: true,
          isLoading: _retrying,
          onPressed: _retrying ? null : () => unawaited(_retry()),
        ),
      );
    }
    if (collection.items.isEmpty) {
      return FavoritesLibraryNotice(
        icon: PhosphorIconsFill.star,
        title: l10n.favoriteItemsEmptyTitle,
        text: touch
            ? l10n.favoriteItemsEmptyHintTouch
            : l10n.favoriteItemsEmptyHintDesktop,
        action: FluxerButton.secondary(
          label: l10n.favoriteItemsUploadFiles,
          size: FluxerButtonSize.small,
          fitContent: true,
          onPressed: _upload,
        ),
      );
    }
    final sdk.FavoriteKind? kind =
        _chosenKind == null || collection.presentKinds.contains(_chosenKind)
        ? _chosenKind
        : null;
    final List<FavoriteItem> shown = visible.length > _limit
        ? visible.sublist(0, _limit)
        : visible;
    final bool canLoadMore = visible.length > _limit || !_remote.exhausted;
    final List<Widget> children = <Widget>[
      if (collection.loadFailed)
        const FavoritesStaleNotice(padding: EdgeInsets.only(bottom: 12)),
      FavoritesLibraryToolbar(
        queryController: _query,
        onQuery: (String value) => setState(() {
          _queryText = value;
          _resetLimit();
        }),
        kinds: collection.presentKinds,
        kind: kind,
        onKind: (sdk.FavoriteKind? value) => setState(() {
          _chosenKind = value;
          _resetLimit();
        }),
        sort: _sort,
        onSort: (FavoriteSort value) => setState(() {
          _sort = value;
          _resetLimit();
        }),
        layout: _layout,
        onLayout: (FavoritesLibraryLayout value) =>
            setState(() => _layout = value),
        selecting: _selection.selecting,
        onToggleSelecting: _toggleSelecting,
        onUpload: _upload,
        onAddLink: () => unawaited(showAddFavoriteLinks(context)),
        touch: touch,
      ),
    ];
    if (visible.isEmpty) {
      children.add(
        _remote.pending
            ? const FavoritesLibraryNotice(
                action: FluxerLoadingSpinner(
                  size: FluxerLoadingSpinnerSize.small,
                ),
              )
            : FavoritesLibraryNotice(
                icon: PhosphorIconsBold.magnifyingGlass,
                title: l10n.favoriteItemsNoResults,
                text: kind != null
                    ? l10n.favoriteItemsTryAnotherSearch
                    : l10n.favoriteItemsTryAnotherWord,
              ),
      );
    } else {
      children.add(
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (_layout == FavoritesLibraryLayout.list)
              _list(shown, touch)
            else
              _grid(shown, touch),
            if (canLoadMore)
              VisibilityDetector(
                key: ValueKey<String>('favorites-library-more-${shown.length}'),
                onVisibilityChanged: (VisibilityInfo info) {
                  if (info.visibleFraction > 0 && mounted) {
                    _showMore();
                  }
                },
                child: const SizedBox(height: 1),
              ),
          ],
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: usesDesktopPointerUi(context) ? 16 : context.layout.s3,
      children: children,
    );
  }

  BoxDecoration _listDecoration(BuildContext context) => BoxDecoration(
    color: fluxerFormSurfaceBackground(context),
    borderRadius: context.layout.radiusLg,
    border: Border.all(color: context.colors.backgroundModifierAccent),
  );

  Widget _editor(FavoriteItem item, {required double start}) {
    final layout = context.layout;
    return TweenAnimationBuilder<double>(
      key: ValueKey<String>('favorites-editor-${item.renderKey}'),
      tween: Tween<double>(begin: 0, end: 1),
      duration: context.motion.fast,
      curve: Curves.easeOut,
      builder: (BuildContext context, double t, Widget? child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, (1 - t) * -4),
          child: child,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          start,
          layout.s3,
          layout.s3,
          layout.s4,
        ),
        child: FavoriteItemEditor(
          key: ValueKey<String>(item.renderKey),
          item: item,
          focus: _focus,
          onRemoved: () => setState(() => _openKey = null),
        ),
      ),
    );
  }

  Widget _list(List<FavoriteItem> shown, bool touch) {
    final layout = context.layout;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool narrow = constraints.maxWidth < _kNarrow;
        return Container(
          clipBehavior: Clip.antiAlias,
          decoration: _listDecoration(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              for (int index = 0; index < shown.length; index++)
                _row(
                  shown,
                  index,
                  touch: touch,
                  showTags: !narrow,
                  editorStart: narrow
                      ? layout.s3
                      : layout.s3 + _kThumb + layout.s3,
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _row(
    List<FavoriteItem> shown,
    int index, {
    required bool touch,
    required bool showTags,
    required double editorStart,
  }) {
    final FavoriteItem item = shown[index];
    final bool checked = _selection.contains(item.id);
    final bool previousChecked =
        index > 0 && _selection.contains(shown[index - 1].id);
    final bool open =
        !_selection.selecting && !touch && _openKey == item.renderKey;
    return FavoritesLibraryRow(
      key: ValueKey<String>(item.renderKey),
      item: item,
      open: open,
      menuOpen: _menuKey == item.renderKey,
      selecting: _selection.selecting,
      checked: checked,
      touch: touch,
      showTags: showTags,
      divider: index > 0 && !(checked && previousChecked),
      actions: _actions,
      editor: open
          ? DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: context.colors.backgroundModifierAccent,
                  ),
                ),
              ),
              child: _editor(item, start: editorStart),
            )
          : null,
    );
  }

  Widget _grid(List<FavoriteItem> shown, bool touch) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final int columns = ((width + _kGridGap) / (_kGridMin + _kGridGap))
            .floor()
            .clamp(1, 1 << 20);
        final double tile = (width - _kGridGap * (columns - 1)) / columns;
        final int openIndex = _selection.selecting || touch
            ? -1
            : shown.indexWhere(
                (FavoriteItem item) => item.renderKey == _openKey,
              );
        final List<Widget> rows = <Widget>[];
        for (int start = 0; start < shown.length; start += columns) {
          final int end = start + columns < shown.length
              ? start + columns
              : shown.length;
          rows.add(
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: _kGridGap,
              children: <Widget>[
                for (int index = start; index < end; index++)
                  SizedBox(
                    width: tile,
                    child: FavoritesLibraryTile(
                      key: ValueKey<String>(shown[index].renderKey),
                      item: shown[index],
                      open: index == openIndex,
                      menuOpen: _menuKey == shown[index].renderKey,
                      selecting: _selection.selecting,
                      checked: _selection.contains(shown[index].id),
                      touch: touch,
                      actions: _actions,
                    ),
                  ),
              ],
            ),
          );
          if (openIndex >= start && openIndex < end) {
            rows.add(
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: _listDecoration(context),
                child: _editor(shown[openIndex], start: context.layout.s3),
              ),
            );
          }
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: _kGridGap,
          children: rows,
        );
      },
    );
  }
}
