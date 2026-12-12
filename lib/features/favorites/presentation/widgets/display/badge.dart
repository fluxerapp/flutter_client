import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/utils/labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/export.dart' as sdk;

String _durationLabel(double seconds) {
  final int total = seconds.round();
  final int hours = total ~/ 3600;
  final int minutes = (total % 3600) ~/ 60;
  final String secs = (total % 60).toString().padLeft(2, '0');
  return hours > 0
      ? '$hours:${minutes.toString().padLeft(2, '0')}:$secs'
      : '$minutes:$secs';
}

class FavoriteBadge extends StatelessWidget {
  const FavoriteBadge({required this.item, this.showGif = true, super.key});

  static const double _kInset = 4;
  static const double _kIconSize = 12;
  static const Color _kBackground = Color.fromRGBO(0, 0, 0, 0.8);

  final FavoriteItem item;
  final bool showGif;

  @override
  Widget build(BuildContext context) {
    if (item.isUnavailable) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<Widget> children;
    if (item.kind == sdk.FavoriteKind.gif && showGif) {
      children = <Widget>[_label(context, l10n.favoriteItemsKindGif)];
    } else if (item.kind == sdk.FavoriteKind.link && item.proxyUrl != null) {
      final String? host = favoriteHost(item.source.url ?? item.url);
      children = <Widget>[
        const PhosphorIcon(
          PhosphorIconsBold.link,
          size: _kIconSize,
          color: Colors.white,
        ),
        if (host != null) Flexible(child: _label(context, host)),
      ];
    } else if (item.kind == sdk.FavoriteKind.video) {
      final double? duration = item.duration;
      children = <Widget>[
        const PhosphorIcon(
          PhosphorIconsFill.play,
          size: _kIconSize,
          color: Colors.white,
        ),
        if (duration != null && duration > 0)
          _label(context, _durationLabel(duration)),
      ];
    } else {
      return const SizedBox.shrink();
    }
    return PositionedDirectional(
      top: _kInset,
      start: _kInset,
      end: _kInset,
      child: ExcludeSemantics(
        child: Align(
          alignment: AlignmentDirectional.topStart,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: _kBackground,
              borderRadius: context.layout.radiusSm,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 4,
                children: children,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(BuildContext context, String text) => Text(
    text,
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: context.textStyles.smallText.copyWith(
      color: Colors.white,
      fontSize: 12,
      fontWeight: FontWeight.w600,
      height: 16 / 12,
      letterSpacing: 0,
    ),
  );
}
