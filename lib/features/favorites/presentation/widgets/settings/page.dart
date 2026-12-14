import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/library_selection.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/library/browser.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/library/select_bar.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/settings/copies_section.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/settings/display_section.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/settings/notices.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/settings/transfer_section.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/services/transfer.dart';
import 'package:fluxer_app/features/favorites/utils/navigation.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/wide_settings_content_layout.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_link_handler.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class FavoritesSettingsPage extends ConsumerStatefulWidget {
  const FavoritesSettingsPage({this.scrollController, super.key});

  final ScrollController? scrollController;

  @override
  ConsumerState<FavoritesSettingsPage> createState() =>
      _FavoritesSettingsPageState();
}

class _FavoritesSettingsPageState extends ConsumerState<FavoritesSettingsPage> {
  static const double _kSelectBarRoom = 88;
  static const double _kBarSlide = 8;

  final FavoritesLibrarySelection _selection = FavoritesLibrarySelection();
  bool _selecting = false;

  @override
  void initState() {
    super.initState();
    _selection.addListener(_onSelection);
  }

  @override
  void dispose() {
    _selection
      ..removeListener(_onSelection)
      ..dispose();
    super.dispose();
  }

  void _onSelection() {
    if (mounted && _selection.selecting != _selecting) {
      setState(() => _selecting = _selection.selecting);
    }
  }

  Future<void> _removeSelected() async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<FavoriteItem> items = _selection.selectedItems;
    final List<String> failed = await ref
        .read(favoriteItemsProvider.notifier)
        .unfavoriteMany(l10n, items);
    if (mounted) {
      _selection.replace(failed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool copiesAvailable = ref.watch(
      favoritesCopiesProvider.select(
        (FavoritesCopiesState state) => state.available,
      ),
    );
    final bool hasNotices = ref.watch(
      favoritesCopiesHasNoticesProvider(isMobileLayout(context)),
    );
    final bool showHelp = !ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.selfHosted),
    );
    final bool touch =
        isTouchPrimaryInput(ref) || !usesDesktopPointerUi(context);
    final bool selecting = _selecting;
    final EdgeInsets padding = settingsScrollPadding(context);
    return Stack(
      children: <Widget>[
        SingleChildScrollView(
          controller: widget.scrollController,
          padding: padding.copyWith(
            bottom: padding.bottom + (selecting ? _kSelectBarRoom : 0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              if (copiesAvailable) const FavoritesSettingsNotices(),
              FavoritesDisplaySection(isFirst: !hasNotices),
              if (copiesAvailable) const FavoritesCopiesSection(),
              const FavoritesTransferSection(),
              if (showHelp)
                Padding(
                  padding: EdgeInsets.only(
                    bottom: usesDesktopPointerUi(context)
                        ? 0
                        : context.layout.s6,
                  ),
                  child: const _HowItWorks(),
                ),
              FavoritesLibrary(selection: _selection),
            ],
          ),
        ),
        if (selecting)
          Positioned(
            left: 0,
            right: 0,
            bottom: -1,
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: 1),
              duration: context.motion.fast,
              curve: Curves.easeOut,
              builder: (BuildContext context, double t, Widget? child) =>
                  Opacity(
                    opacity: t,
                    child: Transform.translate(
                      offset: Offset(0, (1 - t) * _kBarSlide),
                      child: child,
                    ),
                  ),
              child: FavoritesSelectBar(
                selection: _selection,
                touch: touch,
                onExport: () => unawaited(
                  exportFavorites(context, items: _selection.selectedItems),
                ),
                onRemove: () => unawaited(_removeSelected()),
              ),
            ),
          ),
      ],
    );
  }
}

class _HowItWorks extends StatelessWidget {
  const _HowItWorks();

  static const double _kIconSize = 16;
  static const double _kGap = 6;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final String url = favoritesHelpUrl();
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: FluxerTappable(
        onTap: () => unawaited(handleExternalLinkTap(context, url)),
        link: true,
        linkUrl: Uri.tryParse(url),
        button: false,
        semanticLabel: l10n.favoriteItemsHowItWorks,
        excludeChildSemantics: true,
        builder: (BuildContext context, Set<WidgetState> states) {
          final bool hovered = states.contains(WidgetState.hovered);
          return Row(
            mainAxisSize: MainAxisSize.min,
            spacing: _kGap,
            children: <Widget>[
              PhosphorIcon(
                PhosphorIconsFill.question,
                size: _kIconSize,
                color: colors.textLink,
              ),
              Text(
                l10n.favoriteItemsHowItWorks,
                style: context.textStyles.bodyMedium.copyWith(
                  color: colors.textLink,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 20 / 14,
                  decoration: hovered
                      ? TextDecoration.underline
                      : TextDecoration.none,
                  decorationColor: colors.textLink,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
