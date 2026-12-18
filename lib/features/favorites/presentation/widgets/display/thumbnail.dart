import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/gif_selection.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/fluxer_animated_image.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/network_image.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/thumb_hash_placeholder.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/display/kind_glyph.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/utils/gif_targets.dart';
import 'package:fluxer_app/features/favorites/utils/media.dart';
import 'package:fluxer_app/features/settings/providers/preferences/interface_extras_preferences_provider.dart';
import 'package:fluxer_app/features/ui/media/gif_tile_media.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const ColorFilter _kGrayscale = ColorFilter.matrix(<double>[
  0.2126,
  0.7152,
  0.0722,
  0,
  0,
  0.2126,
  0.7152,
  0.0722,
  0,
  0,
  0.2126,
  0.7152,
  0.0722,
  0,
  0,
  0,
  0,
  0,
  1,
  0,
]);

int? _decodeWidth(
  FavoriteItem item,
  Size box,
  double devicePixelRatio, {
  required BoxFit fit,
}) {
  final int? width = item.width;
  final int? height = item.height;
  if (box.isEmpty || !box.isFinite) {
    return null;
  }
  if (width == null || height == null || width <= 0 || height <= 0) {
    return (box.width * devicePixelRatio).round();
  }
  final double scaleX = box.width / width;
  final double scaleY = box.height / height;
  final double scale = fit == BoxFit.cover
      ? (scaleX > scaleY ? scaleX : scaleY)
      : (scaleX < scaleY ? scaleX : scaleY);
  final int target = (width * scale * devicePixelRatio).round();
  return target <= 0 || target >= width ? null : target;
}

class FavoriteThumbnail extends ConsumerWidget {
  const FavoriteThumbnail({
    required this.item,
    required this.canRestore,
    this.hovering = false,
    this.focused = false,
    super.key,
  });

  static const double _kPlaceholderIconSize = 24;
  static const double _kCardIconSize = 32;
  static const double _kLinkIconSize = 20;

  final FavoriteItem item;
  final bool canRestore;
  final bool hovering;
  final bool focused;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final bool animatePicker = ref.watch(
      interfaceExtrasPreferencesProvider.select(
        (InterfaceExtrasState state) =>
            state[InterfaceExtraFlag.animateGifPicker],
      ),
    );
    return ClipRRect(
      borderRadius: context.layout.radiusMd,
      child: ColoredBox(
        color: colors.backgroundSecondary,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) =>
              _buildMedia(
                context,
                constraints.biggest,
                animatePicker,
                () => unawaited(
                  ref
                      .read(favoriteItemsProvider.notifier)
                      .refreshForbiddenUrls(item.id),
                ),
              ),
        ),
      ),
    );
  }

  Widget _buildMedia(
    BuildContext context,
    Size box,
    bool animatePicker,
    VoidCallback onForbidden,
  ) {
    if (item.isUnavailable) {
      return _MissingMedia(item: item, canRestore: canRestore, box: box);
    }
    if (item.kind == sdk.FavoriteKind.link) {
      if (item.proxyUrl != null) {
        return _still(
          context,
          box,
          fit: BoxFit.cover,
          onForbidden: onForbidden,
        );
      }
      return _LinkCard(item: item, iconSize: _kLinkIconSize);
    }
    if (item.kind == sdk.FavoriteKind.audio) {
      return _GlyphCard(item: item, iconSize: _kCardIconSize, showName: true);
    }
    if (item.kind == sdk.FavoriteKind.gif) {
      final GifPickerGif gif = gifPickerGifFromFavorite(item);
      return FluxerGifTileMedia(
        proxySrc: gif.proxySrc,
        sourceUrl: gif.src,
        placeholder: item.placeholder,
        hovered: hovering,
        focused: focused,
        onForbidden: onForbidden,
      );
    }
    final double ratio = MediaQuery.devicePixelRatioOf(context);
    final FavoritePreviewSource preview = favoritePreviewOf(
      item,
      cssWidth: box.width,
      devicePixelRatio: ratio,
    );
    final BoxFit fit = item.kind == sdk.FavoriteKind.sticker
        ? BoxFit.contain
        : BoxFit.cover;
    if (favoriteIsGifPreview(item, preview)) {
      return FluxerAnimatedImage(
        animatedUrl: favoriteTileSrc(
          item,
          cssWidth: box.width,
          devicePixelRatio: ratio,
          animate: true,
        ),
        staticUrl: favoriteTileSrc(
          item,
          cssWidth: box.width,
          devicePixelRatio: ratio,
        ),
        playing: animatePicker || hovering,
        fit: fit,
        placeholder: MediaThumbHashPlaceholder(thumbHash: item.placeholder),
        onForbidden: onForbidden,
      );
    }
    return _still(context, box, fit: fit, onForbidden: onForbidden);
  }

  Widget _still(
    BuildContext context,
    Size box, {
    required BoxFit fit,
    required VoidCallback onForbidden,
  }) {
    final double ratio = MediaQuery.devicePixelRatioOf(context);
    final String src = favoriteTileSrc(
      item,
      cssWidth: box.width,
      devicePixelRatio: ratio,
    );
    final Widget fallback = item.kind == sdk.FavoriteKind.video
        ? _GlyphCard(item: item, iconSize: _kCardIconSize, showName: false)
        : MediaThumbHashPlaceholder(thumbHash: item.placeholder);
    if (src.isEmpty) {
      return fallback;
    }
    return SizedBox.expand(
      child: ChatNetworkImage(
        imageUrl: src,
        fit: fit,
        memCacheWidth: _decodeWidth(item, box, ratio, fit: fit),
        placeholder: MediaThumbHashPlaceholder(thumbHash: item.placeholder),
        errorPlaceholder: fallback,
        onForbidden: onForbidden,
      ),
    );
  }
}

class _LocalCopyPreview extends ConsumerStatefulWidget {
  const _LocalCopyPreview({
    required this.itemId,
    required this.fallback,
    required this.cacheWidth,
  });

  static const double _kMissingOpacity = 0.45;

  final String itemId;
  final Widget fallback;
  final int? cacheWidth;

  @override
  ConsumerState<_LocalCopyPreview> createState() => _LocalCopyPreviewState();
}

class _LocalCopyPreviewState extends ConsumerState<_LocalCopyPreview> {
  late Future<String?> _path = _load();

  Future<String?> _load() =>
      ref.read(favoritesCopiesProvider.notifier).previewPath(widget.itemId);

  @override
  void didUpdateWidget(_LocalCopyPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.itemId != widget.itemId) {
      _path = _load();
    }
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<String?>(
    future: _path,
    builder: (BuildContext context, AsyncSnapshot<String?> snapshot) {
      final String? path = snapshot.data;
      if (path == null) {
        return widget.fallback;
      }
      return SizedBox.expand(
        child: Opacity(
          opacity: _LocalCopyPreview._kMissingOpacity,
          child: ColorFiltered(
            colorFilter: _kGrayscale,
            child: Image.file(
              File(path),
              fit: BoxFit.cover,
              cacheWidth: widget.cacheWidth,
            ),
          ),
        ),
      );
    },
  );
}

class _MissingMedia extends StatelessWidget {
  const _MissingMedia({
    required this.item,
    required this.canRestore,
    required this.box,
  });

  final FavoriteItem item;
  final bool canRestore;
  final Size box;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final Widget placeholder = Padding(
      padding: EdgeInsets.all(context.layout.s2),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: context.layout.s1,
          children: <Widget>[
            PhosphorIcon(
              PhosphorIconsFill.imageBroken,
              size: FavoriteThumbnail._kPlaceholderIconSize,
              color: colors.textPrimaryMuted,
            ),
            if (!canRestore)
              Flexible(
                child: Text(
                  FluxerLocalizations.of(context).favoriteItemsFileMissing,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.smallText.copyWith(
                    color: colors.textPrimaryMuted,
                    fontWeight: FontWeight.w500,
                    height: 16 / 12,
                    letterSpacing: 0,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
    if (!canRestore || !item.contentType.startsWith('image/')) {
      return placeholder;
    }
    return _LocalCopyPreview(
      itemId: item.id,
      fallback: placeholder,
      cacheWidth: _decodeWidth(
        item,
        box,
        MediaQuery.devicePixelRatioOf(context),
        fit: BoxFit.cover,
      ),
    );
  }
}

class _GlyphCard extends StatelessWidget {
  const _GlyphCard({
    required this.item,
    required this.iconSize,
    required this.showName,
  });

  final FavoriteItem item;
  final double iconSize;
  final bool showName;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: layout.radiusMd,
        border: Border.all(color: colors.backgroundModifierAccent),
      ),
      child: ColoredBox(
        color: colors.backgroundTertiary,
        child: Padding(
          padding: EdgeInsets.all(layout.s2),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: layout.s2,
              children: <Widget>[
                FavoriteKindGlyph(
                  item: item,
                  size: iconSize,
                  color: colors.textPrimaryMuted,
                ),
                if (showName)
                  Flexible(
                    child: Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: context.textStyles.smallText.copyWith(
                        color: colors.textPrimary,
                        height: 16 / 12,
                        letterSpacing: 0,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LinkCard extends StatelessWidget {
  const _LinkCard({required this.item, required this.iconSize});

  final FavoriteItem item;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: layout.radiusMd,
        border: Border.all(color: colors.backgroundModifierAccent),
      ),
      child: ColoredBox(
        color: colors.backgroundSecondary,
        child: Padding(
          padding: EdgeInsets.all(layout.s2),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: layout.s1,
            children: <Widget>[
              PhosphorIcon(
                PhosphorIconsBold.link,
                size: iconSize,
                color: colors.textPrimaryMuted,
              ),
              Flexible(
                child: Text(
                  item.name,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.smallText.copyWith(
                    color: colors.textPrimary,
                    height: 16 / 12,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FavoriteThumb extends ConsumerWidget {
  const FavoriteThumb({
    required this.item,
    required this.size,
    required this.glyphSize,
    this.borderRadius,
    this.background,
    super.key,
  });

  final FavoriteItem item;
  final double size;
  final double glyphSize;
  final BorderRadius? borderRadius;
  final Color? background;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final bool canRestore = ref.watch(
      favoritesCopiesProvider.select(
        (FavoritesCopiesState state) => state.canRestore(item),
      ),
    );
    final double ratio = MediaQuery.devicePixelRatioOf(context);
    final int? decodeWidth = _decodeWidth(
      item,
      Size.square(size),
      ratio,
      fit: BoxFit.cover,
    );
    final String? src = favoriteThumbUrl(
      item,
      cssWidth: size,
      devicePixelRatio: ratio,
    );
    final Widget glyph = Center(
      child: FavoriteKindGlyph(
        item: item,
        size: glyphSize,
        color: colors.textPrimaryMuted,
      ),
    );
    Widget? image;
    if (canRestore && item.contentType.startsWith('image/')) {
      image = _LocalCopyPreview(
        itemId: item.id,
        fallback: const SizedBox.shrink(),
        cacheWidth: decodeWidth,
      );
    } else if (src != null) {
      image = ChatNetworkImage(
        imageUrl: src,
        fit: BoxFit.cover,
        memCacheWidth: decodeWidth,
        placeholder: MediaThumbHashPlaceholder(thumbHash: item.placeholder),
        onForbidden: () => unawaited(
          ref
              .read(favoriteItemsProvider.notifier)
              .refreshForbiddenUrls(item.id),
        ),
      );
    }
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: ClipRRect(
          borderRadius: borderRadius ?? context.layout.radiusSm,
          child: ColoredBox(
            color: background ?? colors.backgroundSecondary,
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[glyph, ?image],
            ),
          ),
        ),
      ),
    );
  }
}
