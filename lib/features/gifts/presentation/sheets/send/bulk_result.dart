import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class GiftBulkResultView extends StatelessWidget {
  const GiftBulkResultView({
    required this.urls,
    required this.requested,
    super.key,
  });

  static const double _kListMaxHeight = 196;
  static const double _kLineHeight = 28;
  static const EdgeInsets _kListPadding = EdgeInsets.symmetric(
    horizontal: 14,
    vertical: 6,
  );

  final List<String> urls;
  final int requested;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    final TextStyle linkStyle = textStyles.bodySmall.copyWith(
      fontSize: 14,
      height: _kLineHeight / 14,
      color: colors.textPrimary,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: layout.s3,
      children: <Widget>[
        if (urls.length < requested)
          Text(
            urls.isEmpty
                ? l10n.giftSendNoGiftsReady
                : l10n.giftSendFewerReady(requested),
            style: textStyles.bodySmall.copyWith(color: colors.textSecondary),
          ),
        if (urls.isNotEmpty)
          Container(
            constraints: const BoxConstraints(maxHeight: _kListMaxHeight),
            decoration: BoxDecoration(
              color: fluxerFormSurfaceBackground(context),
              borderRadius: layout.radiusLg,
              border: Border.all(color: colors.backgroundModifierAccent),
            ),
            child: SelectionArea(
              child: ListView.builder(
                shrinkWrap: true,
                padding: _kListPadding,
                itemCount: urls.length,
                itemExtent: _kLineHeight,
                itemBuilder: (BuildContext context, int index) => Text(
                  urls[index],
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: linkStyle,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
