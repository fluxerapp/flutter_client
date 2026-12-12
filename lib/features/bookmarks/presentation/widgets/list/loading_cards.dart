import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class BookmarksLoadingCards extends StatelessWidget {
  const BookmarksLoadingCards({
    required this.mobile,
    required this.maxWidth,
    super.key,
  });

  final bool mobile;
  final double? maxWidth;

  static const List<List<double>> _kLineFractions = <List<double>>[
    <double>[0.92, 0.64],
    <double>[0.78],
    <double>[0.86, 0.40],
  ];
  static const List<double> _kHeaderLineWidths = <double>[96, 128, 96];
  static const double _kLineHeight = 12;
  static const double _kAuthorLineWidth = 112;
  static const double _kHeaderIconSize = 32;
  static const double _kAvatarSize = 40;
  static const double _kHeaderGap = 10;
  static const double _kHeaderPaddingVertical = 10;
  static const double _kDesktopHeaderInset = 17;
  static const double _kMobileHeaderInset = 4;
  static const double _kCardGap = 16;
  static const double _kCardPaddingVertical = 12;
  static const double _kCardPaddingHorizontal = 16;
  static const double _kLinesGap = 8;
  static const double _kLinesTopPadding = 2;
  static const double _kDesktopPadding = 12;
  static const double _kMobilePadding = 16;
  static const double _kGroupGap = 16;
  static const double _kDesktopCardGap = 8;
  static const double _kMobileCardGap = 12;
  static const double _kDesktopRadius = 8;
  static const double _kMobileRadius = 14;
  static const double _kOpacity = 0.45;

  @override
  Widget build(BuildContext context) {
    final double? maxWidth = this.maxWidth;
    final Widget content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (int index = 0; index < _kLineFractions.length; index++)
          _group(context, index),
      ],
    );
    return Semantics(
      label: FluxerLocalizations.of(context).uiLoading,
      liveRegion: true,
      child: ExcludeSemantics(
        child: ClipRect(
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: mobile ? _kMobilePadding : _kDesktopPadding,
            ),
            child: maxWidth == null
                ? content
                : Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: maxWidth),
                      child: content,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Widget _group(BuildContext context, int index) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.only(bottom: _kGroupGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: mobile ? _kMobileHeaderInset : _kDesktopHeaderInset,
              top: _kHeaderPaddingVertical,
              bottom: _kHeaderPaddingVertical,
            ),
            child: Row(
              spacing: _kHeaderGap,
              children: <Widget>[
                _shape(
                  context,
                  width: _kHeaderIconSize,
                  height: _kHeaderIconSize,
                  circle: true,
                ),
                _shape(
                  context,
                  width: _kHeaderLineWidths[index],
                  height: _kLineHeight,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              bottom: mobile ? _kMobileCardGap : _kDesktopCardGap,
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  mobile ? _kMobileRadius : _kDesktopRadius,
                ),
                border: mobile
                    ? null
                    : Border.all(color: colors.backgroundHeaderSecondary),
              ),
              padding: const EdgeInsets.symmetric(
                vertical: _kCardPaddingVertical,
                horizontal: _kCardPaddingHorizontal,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: _kCardGap,
                children: <Widget>[
                  _shape(
                    context,
                    width: _kAvatarSize,
                    height: _kAvatarSize,
                    circle: true,
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: _kLinesTopPadding),
                      child: LayoutBuilder(
                        builder:
                            (
                              BuildContext context,
                              BoxConstraints constraints,
                            ) => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: _kLinesGap,
                              children: <Widget>[
                                _shape(
                                  context,
                                  width: _kAuthorLineWidth,
                                  height: _kLineHeight,
                                ),
                                for (final double fraction
                                    in _kLineFractions[index])
                                  _shape(
                                    context,
                                    width: constraints.maxWidth * fraction,
                                    height: _kLineHeight,
                                  ),
                              ],
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _shape(
    BuildContext context, {
    required double width,
    required double height,
    bool circle = false,
  }) {
    return Opacity(
      opacity: _kOpacity,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: context.colors.backgroundModifierAccent,
          shape: circle ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: circle ? null : BorderRadius.circular(height / 2),
        ),
      ),
    );
  }
}
