import 'dart:async';

import 'package:cross_file/cross_file.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/providers/upload_provider.dart';
import 'package:fluxer_app/features/ui/painter/dashed_border_painter.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

final Set<GlobalKey> _zones = <GlobalKey>{};

bool isOverFavoritesDropZone(Offset globalPosition) {
  for (final GlobalKey key in _zones) {
    final RenderObject? box = key.currentContext?.findRenderObject();
    if (box is RenderBox && box.hasSize && box.attached) {
      final Offset local = box.globalToLocal(globalPosition);
      if (box.size.width > 0 && (Offset.zero & box.size).contains(local)) {
        return true;
      }
    }
  }
  return false;
}

class FavoritesFileDropZone extends ConsumerStatefulWidget {
  const FavoritesFileDropZone({
    required this.child,
    this.enabled = true,
    this.inset = EdgeInsets.zero,
    super.key,
  });

  final Widget child;
  final bool enabled;
  final EdgeInsets inset;

  @override
  ConsumerState<FavoritesFileDropZone> createState() =>
      _FavoritesFileDropZoneState();
}

class _FavoritesFileDropZoneState extends ConsumerState<FavoritesFileDropZone> {
  static const double _kRadius = 8;
  static const double _kIconSize = 40;
  static const double _kFontSize = 14;
  static const double _kLineHeight = 20;
  static const double _kSurfaceAlpha = 0.92;

  final GlobalKey _zoneKey = GlobalKey(debugLabel: 'favorites-drop-zone');
  bool _dragging = false;

  bool get _active => widget.enabled && isFluxerDesktopOs;

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(FavoritesFileDropZone oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  @override
  void dispose() {
    _zones.remove(_zoneKey);
    super.dispose();
  }

  void _sync() {
    if (_active) {
      _zones.add(_zoneKey);
    } else {
      _zones.remove(_zoneKey);
      _dragging = false;
    }
  }

  void _setDragging(bool value) {
    if (value != _dragging && mounted) {
      setState(() => _dragging = value);
    }
  }

  void _drop(DropDoneDetails details) {
    _setDragging(false);
    if (details.files.isEmpty) {
      return;
    }
    unawaited(
      ref.read(favoritesUploadProvider.notifier).addXFiles(
        FluxerLocalizations.of(context),
        <XFile>[for (final DropItem item in details.files) item],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget content = KeyedSubtree(key: _zoneKey, child: widget.child);
    if (!_active) {
      return content;
    }
    return DropTarget(
      onDragEntered: (_) => _setDragging(true),
      onDragExited: (_) => _setDragging(false),
      onDragDone: _drop,
      child: Stack(
        children: <Widget>[
          content,
          if (_dragging)
            Positioned.fill(
              child: Padding(
                padding: widget.inset,
                child: IgnorePointer(child: _overlay(context)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _overlay(BuildContext context) {
    final colors = context.colors;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Semantics(
      liveRegion: true,
      label: l10n.favoriteItemsDropToAdd,
      excludeSemantics: true,
      child: CustomPaint(
        foregroundPainter: DashedBorderPainter(
          color: colors.textPrimaryMuted,
          shape: DashedBorderShape.roundedRectangle,
          borderRadius: _kRadius,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.backgroundTertiary.withValues(alpha: _kSurfaceAlpha),
            borderRadius: const BorderRadius.all(Radius.circular(_kRadius)),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: context.layout.s2,
              children: <Widget>[
                Icon(
                  PhosphorIconsFill.fileArrowUp,
                  size: _kIconSize,
                  color: colors.textPrimaryMuted,
                ),
                Text(
                  l10n.favoriteItemsDropToAdd,
                  textAlign: TextAlign.center,
                  style: context.textStyles.bodyMedium.copyWith(
                    color: colors.textPrimary,
                    fontSize: _kFontSize,
                    height: _kLineHeight / _kFontSize,
                    fontWeight: FontWeight.w600,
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
